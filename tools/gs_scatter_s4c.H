#pragma once

#include "gs_unroll2.H"
#include <array>
#include <cstdint>
#include <immintrin.h>

namespace gsExperiment {

struct S4CStats {
    std::uint64_t chunksByActiveLanes[5]{};
    std::uint64_t conflictChunks=0;
    std::uint64_t hardwareChunks=0;
    std::uint64_t hardwareFaces=0;
    std::uint64_t scalarFallbackFaces=0;
};

// Masked terminal gather equivalent to the existing M6.4d terminal row
// gather. Scatter is deliberately separated so S4C can replace it as well.
__attribute__((target("avx2,no-fma"), always_inline))
inline double m64dGatherSolveCellTerminalS4C(const double* x,
    const double* bPrime, const int* starts, const int* indices,
    const double* coefficients, const double* diag, int cell, int faces)
{
    const int begin=starts[cell], end=starts[cell+1];
    double value=bPrime[cell];
    for (int face=begin; face<end; face+=4) {
        const __m128i safe=_mm_cmpgt_epi32(
            _mm_set1_epi32(faces-face),_mm_setr_epi32(0,1,2,3));
        const __m128i loadedIndices=_mm_maskload_epi32(indices+face,safe);
        const __m256d loadedCoefficients=_mm256_maskload_pd(
            coefficients+face,_mm256_cvtepi32_epi64(safe));
        const int i0=_mm_extract_epi32(loadedIndices,0);
        const int i1=_mm_extract_epi32(loadedIndices,1);
        const int i2=_mm_extract_epi32(loadedIndices,2);
        const int i3=_mm_extract_epi32(loadedIndices,3);
        const __m128d x01=_mm_setr_pd(x[i0],x[i1]);
        const __m128d x23=_mm_setr_pd(x[i2],x[i3]);
        const __m128d co01=_mm256_castpd256_pd128(loadedCoefficients);
        const __m128d co23=_mm256_extractf128_pd(loadedCoefficients,1);
        __m128d p01=_mm_mul_pd(x01,co01);
        __m128d p23=_mm_mul_pd(x23,co23);
        std::uint64_t maskOffset;
        const std::uint32_t zero=0;
        asm volatile(
            "leal 4(%k[face]), %k[offset]\n\t"
            "subl %k[end], %k[offset]\n\t"
            "cmovs %k[zero], %k[offset]\n\t"
            "vandpd (%[base],%[offset],8), %[lo], %[lo]\n\t"
            "vandpd 16(%[base],%[offset],8), %[hi], %[hi]"
            : [offset] "=&r" (maskOffset), [lo] "+x" (p01),
              [hi] "+x" (p23)
            : [base] "r" (overlappingMasks), [face] "r" (face),
              [end] "r" (end), [zero] "r" (zero)
            : "cc", "memory");
        value-=_mm_cvtsd_f64(p01);
        value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p01,p01));
        value-=_mm_cvtsd_f64(p23);
        value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p23,p23));
    }
    value/=diag[cell];
    return value;
}

// Ordinary row gather copied from the M6.4d row path, including its fixed
// mask-base and zero GPR assignments. Keeping this loop in the S4C enclosing
// kernel lets AVX-512 scatter allocation coexist without adding a per-chunk
// zero-register initialization to M6.4d's 24-instruction gather body.
__attribute__((target("avx2,no-fma"), always_inline))
inline double m64dGatherSolveCellS4C(const double* x, const double* bPrime,
    const int* starts, const int* indices, const double* coefficients,
    const double* diag, int cell)
{
    register const int64_t* maskBase asm("r15")=overlappingMasks;
    register const std::uint32_t zero asm("r12")=0;
    const int begin=starts[cell], end=starts[cell+1];
    double value=bPrime[cell];
    for (int face=begin; face<end; face+=4) {
        __m128d x01,x23;
        loadPsiPairsSingleIndexGpr(indices,static_cast<std::uint64_t>(face),
                                   x,x01,x23);
        const double* co=coefficients+face;
        __m128d p01=_mm_mul_pd(x01,_mm_loadu_pd(co));
        __m128d p23=_mm_mul_pd(x23,_mm_loadu_pd(co+2));
        std::uint64_t maskOffset;
        const std::uint64_t faceIndex=static_cast<std::uint64_t>(face);
        asm volatile(
            "leal 4(%k[face]), %k[offset]\n\t"
            "subl %k[end], %k[offset]\n\t"
            "cmovs %k[zero], %k[offset]\n\t"
            "vandpd (%[base],%[offset],8), %[lo], %[lo]\n\t"
            "vandpd 16(%[base],%[offset],8), %[hi], %[hi]"
            : [offset] "=&r" (maskOffset), [lo] "+x" (p01),
              [hi] "+x" (p23)
            : [base] "r" (maskBase), [face] "r" (faceIndex),
              [end] "r" (end), [zero] "r" (zero)
            : "cc", "memory");
        value-=_mm_cvtsd_f64(p01);
        value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p01,p01));
        value-=_mm_cvtsd_f64(p23);
        value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p23,p23));
    }
    value/=diag[cell];
    return value;
}

// VPCONFLICTD is applied to each 4-face chunk. Active lanes are always a
// contiguous low-bit mask, so zero-filled inactive lanes cannot precede a
// live destination and create a false active-lane conflict. In the timed
// instantiation, all statistics updates compile away.
template<bool CollectStats>
__attribute__((target("avx512f,avx512vl,avx512cd,no-fma"),
               optimize("fp-contract=off")))
inline void scatterRowS4C(double* bPrime, const int* indices,
    const double* coefficients, int begin, int end, double value,
    S4CStats* stats=nullptr)
{
    for (int face=begin; face<end; face+=4) {
        const int remaining=end-face;
        const int activeCount=remaining<4 ? remaining : 4;
        const __mmask8 active=static_cast<__mmask8>((1u<<activeCount)-1u);
        const __m128i ix=_mm_maskz_loadu_epi32(active,indices+face);
        const __m256d co=_mm256_maskz_loadu_pd(active,coefficients+face);
        const __m256d broadcastValue=_mm256_set1_pd(value);
        // Keep product formation alongside conflict detection, before the
        // branch and before the old-value gather. These operations are
        // independent; this small asm region prevents the compiler from
        // sinking the multiply onto the conflict-free path. The original
        // active mask remains a live input for the later gather/scatter.
        __m256d product;
        __m128i conflicts;
        __mmask8 conflictMask;
        asm volatile(
            "vmulpd %[co], %[broadcast], %[product]\n\t"
            "vpconflictd %[ix], %[conflicts]\n\t"
            "vptestmd %[conflicts], %[conflicts], %[conflict_mask]%{%[active]%}"
            : [product] "=&v" (product),
              [conflicts] "=&x" (conflicts),
              [conflict_mask] "=&k" (conflictMask)
            : [co] "v" (co), [broadcast] "v" (broadcastValue),
              [ix] "x" (ix), [active] "k" (active)
            : "cc");
        if constexpr (CollectStats) {
            ++stats->chunksByActiveLanes[activeCount];
        }
        if (conflictMask) {
            if constexpr (CollectStats) {
                ++stats->conflictChunks;
                stats->scalarFallbackFaces+=static_cast<std::uint64_t>(activeCount);
            }
            // Complete chunk fallback preserves scalar face order for all
            // repeated destinations, including partial chunks.
            for (int lane=0; lane<activeCount; ++lane) {
                const int f=face+lane;
                bPrime[indices[f]]-=coefficients[f]*value;
            }
        } else {
            // The gather instruction consumes its completion mask. The
            // intrinsic/allocator must preserve `active` for VSCATTERDPD.
            const __m256d oldValues=_mm256_mmask_i32gather_pd(
                _mm256_setzero_pd(),active,ix,bPrime,8);
            const __m256d updated=_mm256_sub_pd(oldValues,product);
            _mm256_mask_i32scatter_pd(bPrime,active,ix,updated,8);
            if constexpr (CollectStats) {
                ++stats->hardwareChunks;
                stats->hardwareFaces+=static_cast<std::uint64_t>(activeCount);
            }
        }
    }
}

template<bool CollectStats>
__attribute__((target("avx2,avx512f,avx512vl,avx512cd,no-fma"),
               optimize("fp-contract=off"), noinline))
inline void minimal4M64dS4C(Foam::scalarField& psi,
    const smootherTest::gamg::GAMGMatrix& matrix,
    const Foam::scalarField& source, int sweeps, MinimalOptData& data,
    S4CStats* stats=nullptr)
{
    const int n=matrix.nCells(), faces=matrix.nFaces();
    const int* starts=matrix.ownerStartAddr().data();
    const int* indices=matrix.upperAddr().data();
    const double* coefficients=matrix.upper().data();
    const double* diag=matrix.diag().data();
    const double* rhs=source.data();
    double* x=psi.data();
    double* bPrime=data.bPrime.data();
    const int terminalRow=data.terminalRow;
    for (int sweep=0; sweep<sweeps; ++sweep) {
        std::copy(rhs,rhs+n,bPrime);
        for (int cell=0; cell<terminalRow; ++cell) {
            const double value=m64dGatherSolveCellS4C(x,bPrime,starts,indices,
                coefficients,diag,cell);
            scatterRowS4C<CollectStats>(bPrime,indices,coefficients,
                starts[cell],starts[cell+1],value,stats);
            x[cell]=value;
        }
        for (int cell=terminalRow; cell<n; ++cell) {
            const double value=m64dGatherSolveCellTerminalS4C(x,bPrime,
                starts,indices,coefficients,diag,cell,faces);
            scatterRowS4C<CollectStats>(bPrime,indices,coefficients,
                starts[cell],starts[cell+1],value,stats);
            x[cell]=value;
        }
    }
}

} // namespace gsExperiment
