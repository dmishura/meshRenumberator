#pragma once

#include "gs_m74d.H"
#include <chrono>
#include <vector>

namespace gsExperiment {

// Pair safety is derived once during setup and reused across sweeps. Preserve
// both inter-cell dependencies: row i may update bPrime[i+1], and row i+1 may
// gather psi[i] after row i writes it. Other shared scatter destinations are
// safe because their RMW operations remain in original row/face order.
struct U2PairData
{
    std::vector<std::uint8_t> canOverlap;
    double preprocessingMs=0.0;

    explicit U2PairData(const smootherTest::gamg::GAMGMatrix& matrix)
    {
        const auto t0=std::chrono::steady_clock::now();
        const int n=matrix.nCells();
        const int* starts=matrix.ownerStartAddr().data();
        const int* indices=matrix.upperAddr().data();
        canOverlap.resize((n+1)/2,1);
        for (int cell=0; cell+1<n; cell+=2) {
            bool safe=true;
            for (int f=starts[cell]; f<starts[cell+1] && safe; ++f)
                if (indices[f]==cell+1) safe=false;
            for (int f=starts[cell+1]; f<starts[cell+2] && safe; ++f)
                if (indices[f]==cell) safe=false;
            canOverlap[cell/2]=safe;
        }
        preprocessingMs=std::chrono::duration<double,std::milli>(
            std::chrono::steady_clock::now()-t0).count();
    }
};

// Fixed (0,1), (2,3), ... pair eligibility for selective scatter unrolling.
// Unlike U2PairData, sharing any scatter destination rejects a pair because
// SU2 explicitly interleaves the two rows' RMW streams.
struct SU2PairData
{
    std::vector<std::uint8_t> eligible;
    std::size_t directBPrimeRejects=0;
    std::size_t directPsiRejects=0;
    std::size_t sharedScatterRejects=0;
    std::size_t terminalRejects=0;
    std::size_t eligiblePairs=0;
    std::size_t rejectedPairs=0;
    std::size_t interleavedFaces=0;
    std::size_t scalarTailFaces=0;
    std::size_t fallbackFaces=0;
    std::size_t eligibleGatherChunks=0;
    std::size_t eligibleGatherInactiveSlots=0;
    std::size_t eligibleGatherPsiLoads=0;
    std::vector<std::size_t> commonScatterRows;
    std::vector<std::size_t> scatterLengthDifferences;
    std::vector<std::size_t> eligibleCombinedOwnerDegrees;
    double preprocessingMs=0.0;

    struct RejectionReasons { bool terminal=false, bPrime=false, psi=false, shared=false; };

    static RejectionReasons inspectPair(int cell, int terminalRow,
        const int* starts, const int* indices, std::vector<int>& marks, int stamp)
    {
        RejectionReasons result;
        if (cell+1>=terminalRow) {
            result.terminal=true;
            return result;
        }
        for (int f=starts[cell]; f<starts[cell+1]; ++f) {
            const int dst=indices[f];
            if (dst==cell+1) result.bPrime=true;
            marks[static_cast<std::size_t>(dst)]=stamp;
        }
        for (int f=starts[cell+1]; f<starts[cell+2]; ++f) {
            const int dst=indices[f];
            if (dst==cell) result.psi=true;
            if (marks[static_cast<std::size_t>(dst)]==stamp) result.shared=true;
        }
        return result;
    }

    SU2PairData(const smootherTest::gamg::GAMGMatrix& matrix, int terminalRow)
    {
        const auto t0=std::chrono::steady_clock::now();
        const int n=matrix.nCells();
        const int* starts=matrix.ownerStartAddr().data();
        const int* indices=matrix.upperAddr().data();
        const std::size_t pairCount=static_cast<std::size_t>(n/2);
        eligible.assign(pairCount,0);
        // Mark row-0 scatter targets to test row-1 intersections in O(E).
        std::vector<int> marks(static_cast<std::size_t>(n),-1);
        for (int cell=0; cell+1<n; cell+=2) {
            const int pair=cell/2;
            const int begin0=starts[cell], end0=starts[cell+1];
            const int begin1=starts[cell+1], end1=starts[cell+2];
            const int len0=end0-begin0, len1=end1-begin1;
            const auto reasons=inspectPair(cell,terminalRow,starts,indices,marks,pair);
            if (reasons.terminal) ++terminalRejects;
            if (reasons.bPrime) ++directBPrimeRejects;
            if (reasons.psi) ++directPsiRejects;
            if (reasons.shared) ++sharedScatterRejects;
            if (!reasons.terminal && !reasons.bPrime && !reasons.psi && !reasons.shared) {
                eligible[static_cast<std::size_t>(pair)]=1;
                ++eligiblePairs;
                const std::size_t common=static_cast<std::size_t>(std::min(len0,len1));
                scatterLengthDifferences.push_back(static_cast<std::size_t>(std::abs(len0-len1)));
                commonScatterRows.push_back(common);
                eligibleCombinedOwnerDegrees.push_back(static_cast<std::size_t>(len0+len1));
                interleavedFaces+=2*common;
                scalarTailFaces+=static_cast<std::size_t>(std::abs(len0-len1));
                const std::size_t chunks0=static_cast<std::size_t>((len0+3)/4);
                const std::size_t chunks1=static_cast<std::size_t>((len1+3)/4);
                eligibleGatherChunks+=chunks0+chunks1;
                eligibleGatherPsiLoads+=4*(chunks0+chunks1);
                eligibleGatherInactiveSlots+=4*(chunks0+chunks1)-
                    static_cast<std::size_t>(len0+len1);
            }
            if (!eligible[static_cast<std::size_t>(pair)]) {
                ++rejectedPairs;
                fallbackFaces+=static_cast<std::size_t>(len0+len1);
            }
        }
        if (n&1) fallbackFaces+=static_cast<std::size_t>(starts[n]-starts[n-1]);
        preprocessingMs=std::chrono::duration<double,std::milli>(
            std::chrono::steady_clock::now()-t0).count();
    }
};

__attribute__((target("avx2,no-fma"), always_inline))
inline void scalarCell(double* x, double* bPrime, const int* starts,
    const int* indices, const double* coefficients, const double* diag,
    int cell)
{
    double value=bPrime[cell];
    for (int face=starts[cell]; face<starts[cell+1]; ++face)
        value-=coefficients[face]*x[indices[face]];
    value/=diag[cell];
    for (int face=starts[cell]; face<starts[cell+1]; ++face)
        bPrime[indices[face]]-=coefficients[face]*value;
    x[cell]=value;
}

__attribute__((target("avx2,no-fma"), noinline))
inline void originalGaussSeidelU2(Foam::scalarField& psi,
    const smootherTest::gamg::GAMGMatrix& matrix,
    const Foam::scalarField& source, int sweeps, MinimalOptData& data,
    const U2PairData& pairs)
{
    const int n=matrix.nCells();
    const int* starts=matrix.ownerStartAddr().data();
    const int* indices=matrix.upperAddr().data();
    const double* coefficients=matrix.upper().data();
    const double* diag=matrix.diag().data();
    const double* rhs=source.data();
    double* x=psi.data();
    double* bPrime=data.bPrime.data();

    for (int sweep=0; sweep<sweeps; ++sweep) {
        std::copy(rhs,rhs+n,bPrime);
        int cell=0;
        for (; cell+1<n; cell+=2) {
            if (!pairs.canOverlap[cell/2]) {
                scalarCell(x,bPrime,starts,indices,coefficients,diag,cell);
                scalarCell(x,bPrime,starts,indices,coefficients,diag,cell+1);
                continue;
            }

            const int begin0=starts[cell], end0=starts[cell+1];
            const int begin1=starts[cell+1], end1=starts[cell+2];
            double value0=bPrime[cell];
            double value1=bPrime[cell+1];
            const int length0=end0-begin0, length1=end1-begin1;
            const int common=std::min(length0,length1);

            // Interleave independent face streams while retaining each row's
            // original multiply and sequential subtraction order.
            int offset=0;
            for (; offset<common; ++offset) {
                const int face0=begin0+offset;
                const int face1=begin1+offset;
                value0-=coefficients[face0]*x[indices[face0]];
                value1-=coefficients[face1]*x[indices[face1]];
            }
            for (; offset<length0; ++offset) {
                const int face=begin0+offset;
                value0-=coefficients[face]*x[indices[face]];
            }
            for (; offset<length1; ++offset) {
                const int face=begin1+offset;
                value1-=coefficients[face]*x[indices[face]];
            }

            value0/=diag[cell];
            value1/=diag[cell+1];
            for (int face=begin0; face<end0; ++face)
                bPrime[indices[face]]-=coefficients[face]*value0;
            x[cell]=value0;
            for (int face=begin1; face<end1; ++face)
                bPrime[indices[face]]-=coefficients[face]*value1;
            x[cell+1]=value1;
        }
        if (cell<n)
            scalarCell(x,bPrime,starts,indices,coefficients,diag,cell);
    }
}

// One ordinary (non-Terminal) M6.4d chunk. Keep the two packed XMM paths,
// mask-addressing sequence and four ordered subtractions identical to M6.4d.
__attribute__((target("avx2,no-fma"), always_inline))
inline void m64dGatherChunk(double& value, const double* x,
    const int* indices, const double* coefficients, int face, int end,
    const int64_t* maskBase, std::uint32_t zero)
{
    __m128d x01,x23;
    loadPsiPairsSingleIndexGpr(indices,static_cast<std::uint64_t>(face),
                               x,x01,x23);
    const double* co=coefficients+face;
    const __m128d co01=_mm_loadu_pd(co);
    const __m128d co23=_mm_loadu_pd(co+2);
    __m128d p01=_mm_mul_pd(x01,co01);
    __m128d p23=_mm_mul_pd(x23,co23);
    std::uint64_t maskOffset;
    asm volatile(
        "leal 4(%k[face]), %k[offset]\n\t"
        "subl %k[end], %k[offset]\n\t"
        "cmovs %k[zero], %k[offset]\n\t"
        "vandpd (%[base],%[offset],8), %[lo], %[lo]\n\t"
        "vandpd 16(%[base],%[offset],8), %[hi], %[hi]"
        : [offset] "=&r" (maskOffset), [lo] "+x" (p01), [hi] "+x" (p23)
        : [base] "r" (maskBase), [face] "r" (face), [end] "r" (end),
          [zero] "r" (zero)
        : "cc", "memory");
    value-=_mm_cvtsd_f64(p01);
    value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p01,p01));
    value-=_mm_cvtsd_f64(p23);
    value-=_mm_cvtsd_f64(_mm_unpackhi_pd(p23,p23));
}

// Pipeline one chunk from each independent row: collect both rows' indexed
// psi pairs before doing either row's packed arithmetic, then keep each
// accumulator's four subtractions in its original order.
__attribute__((target("avx2,no-fma"), always_inline))
inline void m64dGatherChunkPair(double& value0, double& value1,
    const double* x, const int* indices, const double* coefficients,
    int face0, int end0, int face1, int end1,
    const int64_t* maskBase, std::uint32_t zero)
{
    __m128d x001,x023,x101,x123;
    loadPsiPairsSingleIndexGpr(indices,static_cast<std::uint64_t>(face0),
                               x,x001,x023);
    loadPsiPairsSingleIndexGpr(indices,static_cast<std::uint64_t>(face1),
                               x,x101,x123);
    __m128d p001=_mm_mul_pd(x001,_mm_loadu_pd(coefficients+face0));
    __m128d p023=_mm_mul_pd(x023,_mm_loadu_pd(coefficients+face0+2));
    __m128d p101=_mm_mul_pd(x101,_mm_loadu_pd(coefficients+face1));
    __m128d p123=_mm_mul_pd(x123,_mm_loadu_pd(coefficients+face1+2));
    std::uint64_t offset;
    const std::uint64_t f0=static_cast<std::uint64_t>(face0);
    const std::uint64_t f1=static_cast<std::uint64_t>(face1);
    asm volatile(
        "leal 4(%k[f0]), %k[offset]\n\t"
        "subl %k[end0], %k[offset]\n\t"
        "cmovs %k[zero], %k[offset]\n\t"
        "vandpd (%[base],%[offset],8), %[p001], %[p001]\n\t"
        "vandpd 16(%[base],%[offset],8), %[p023], %[p023]\n\t"
        "leal 4(%k[f1]), %k[offset]\n\t"
        "subl %k[end1], %k[offset]\n\t"
        "cmovs %k[zero], %k[offset]\n\t"
        "vandpd (%[base],%[offset],8), %[p101], %[p101]\n\t"
        "vandpd 16(%[base],%[offset],8), %[p123], %[p123]"
        : [offset] "=&r" (offset), [p001] "+x" (p001),
          [p023] "+x" (p023), [p101] "+x" (p101),
          [p123] "+x" (p123)
        : [base] "r" (maskBase), [f0] "r" (f0), [end0] "r" (end0),
          [f1] "r" (f1), [end1] "r" (end1), [zero] "r" (zero)
        : "cc", "memory");
    value0-=_mm_cvtsd_f64(p001);
    value0-=_mm_cvtsd_f64(_mm_unpackhi_pd(p001,p001));
    value0-=_mm_cvtsd_f64(p023);
    value0-=_mm_cvtsd_f64(_mm_unpackhi_pd(p023,p023));
    value1-=_mm_cvtsd_f64(p101);
    value1-=_mm_cvtsd_f64(_mm_unpackhi_pd(p101,p101));
    value1-=_mm_cvtsd_f64(p123);
    value1-=_mm_cvtsd_f64(_mm_unpackhi_pd(p123,p123));
}

// Gather and solve one ordinary M6.4d row without scattering or publishing
// psi. Used by SU2 so that only scatter is paired; each gather uses the same
// one-row two-XMM chunk path and the same ordered scalar subtractions as M6.4d.
__attribute__((target("avx2,no-fma"), always_inline))
inline double m64dGatherSolveCell(const double* x, const double* bPrime,
    const int* starts, const int* indices, const double* coefficients,
    const double* diag, int cell, const int64_t* maskBase,
    std::uint32_t zero)
{
    const int begin=starts[cell], end=starts[cell+1];
    double value=bPrime[cell];
    for (int face=begin; face<end; face+=4)
        m64dGatherChunk(value,x,indices,coefficients,face,end,maskBase,zero);
    value/=diag[cell];
    return value;
}

__attribute__((target("avx2,no-fma"), always_inline))
inline void m64dScatterInterleaved(double* bPrime, const int* indices,
    const double* coefficients, int begin0, int end0, int begin1, int end1,
    double value0, double value1)
{
    const int length0=end0-begin0, length1=end1-begin1;
    const int common=std::min(length0,length1);
    int offset=0;
    for (; offset<common; ++offset) {
        const int face0=begin0+offset, face1=begin1+offset;
        const int index0=indices[face0], index1=indices[face1];
        const double product0=coefficients[face0]*value0;
        const double product1=coefficients[face1]*value1;
        const double old0=bPrime[index0], old1=bPrime[index1];
        const double updated0=old0-product0, updated1=old1-product1;
        bPrime[index0]=updated0;
        bPrime[index1]=updated1;
    }
    // Keep each row's face order. Set-disjoint eligibility makes tail order
    // relative to the other row immaterial, while preserving each RMW chain.
    for (; offset<length0; ++offset) {
        const int face=begin0+offset;
        bPrime[indices[face]]-=coefficients[face]*value0;
    }
    for (; offset<length1; ++offset) {
        const int face=begin1+offset;
        bPrime[indices[face]]-=coefficients[face]*value1;
    }
}

__attribute__((target("avx2,no-fma"), noinline))
inline void minimal4M64dSU2(Foam::scalarField& psi,
    const smootherTest::gamg::GAMGMatrix& matrix,
    const Foam::scalarField& source, int sweeps, MinimalOptData& data,
    const SU2PairData& pairs)
{
    const int n=matrix.nCells(), faces=matrix.nFaces();
    const int* starts=matrix.ownerStartAddr().data();
    const int* indices=matrix.upperAddr().data();
    const double* coefficients=matrix.upper().data();
    const double* diag=matrix.diag().data();
    const double* rhs=source.data();
    double* x=psi.data();
    double* bPrime=data.bPrime.data();
    const int64_t* const maskBase=overlappingMasks;
    const std::uint32_t zero=0;

    for (int sweep=0; sweep<sweeps; ++sweep) {
        std::copy(rhs,rhs+n,bPrime);
        int cell=0;
        for (; cell+1<n; cell+=2) {
            if (!pairs.eligible[static_cast<std::size_t>(cell/2)]) {
                if (cell<data.terminalRow)
                    optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                        indices,coefficients,diag,cell,cell+1);
                else
                    optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                        coefficients,diag,cell,cell+1,faces);
                if (cell+1<data.terminalRow)
                    optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                        indices,coefficients,diag,cell+1,cell+2);
                else
                    optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                        coefficients,diag,cell+1,cell+2,faces);
                continue;
            }

            // Deliberately sequential M6.4d gathers; only scatter is paired.
            const double value0=m64dGatherSolveCell(x,bPrime,starts,indices,
                coefficients,diag,cell,maskBase,zero);
            const double value1=m64dGatherSolveCell(x,bPrime,starts,indices,
                coefficients,diag,cell+1,maskBase,zero);
            const int begin0=starts[cell], end0=starts[cell+1];
            const int begin1=starts[cell+1], end1=starts[cell+2];
            m64dScatterInterleaved(bPrime,indices,coefficients,
                begin0,end0,begin1,end1,value0,value1);
            x[cell]=value0;
            x[cell+1]=value1;
        }
        if (cell<n) {
            if (cell<data.terminalRow)
                optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                    indices,coefficients,diag,cell,cell+1);
            else
                optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                    coefficients,diag,cell,cell+1,faces);
        }
    }
}

__attribute__((target("avx2,no-fma"), noinline))
inline void minimal4M64dU2(Foam::scalarField& psi,
    const smootherTest::gamg::GAMGMatrix& matrix,
    const Foam::scalarField& source, int sweeps, MinimalOptData& data,
    const U2PairData& pairs)
{
    const int n=matrix.nCells(), faces=matrix.nFaces();
    const int* starts=matrix.ownerStartAddr().data();
    const int* indices=matrix.upperAddr().data();
    const double* coefficients=matrix.upper().data();
    const double* diag=matrix.diag().data();
    const double* rhs=source.data();
    double* x=psi.data();
    double* bPrime=data.bPrime.data();
    const int64_t* const maskBase=overlappingMasks;
    const std::uint32_t zero=0;

    for (int sweep=0; sweep<sweeps; ++sweep) {
        std::copy(rhs,rhs+n,bPrime);
        int cell=0;
        for (; cell+1<n; cell+=2) {
            if (cell+1>=data.terminalRow || !pairs.canOverlap[cell/2]) {
                // Keep all dependency-bearing pairs and the final masked-load
                // suffix exactly serial, using the original M6.4d row paths.
                if (cell<data.terminalRow)
                    optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                        indices,coefficients,diag,cell,cell+1);
                else
                    optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                        coefficients,diag,cell,cell+1,faces);
                if (cell+1<data.terminalRow)
                    optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                        indices,coefficients,diag,cell+1,cell+2);
                else
                    optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                        coefficients,diag,cell+1,cell+2,faces);
                continue;
            }

            const int begin0=starts[cell], end0=starts[cell+1];
            const int begin1=starts[cell+1], end1=starts[cell+2];
            double value0=bPrime[cell];
            double value1=bPrime[cell+1];
            const int chunks0=(end0-begin0+3)/4;
            const int chunks1=(end1-begin1+3)/4;
            const int common=std::min(chunks0,chunks1);
            int chunk=0;
            for (; chunk<common; ++chunk) {
                m64dGatherChunkPair(value0,value1,x,indices,coefficients,
                    begin0+4*chunk,end0,begin1+4*chunk,end1,maskBase,zero);
            }
            for (; chunk<chunks0; ++chunk)
                m64dGatherChunk(value0,x,indices,coefficients,
                    begin0+4*chunk,end0,maskBase,zero);
            for (; chunk<chunks1; ++chunk)
                m64dGatherChunk(value1,x,indices,coefficients,
                    begin1+4*chunk,end1,maskBase,zero);

            value0/=diag[cell];
            value1/=diag[cell+1];
            for (int face=begin0; face<end0; ++face)
                bPrime[indices[face]]-=coefficients[face]*value0;
            x[cell]=value0;
            for (int face=begin1; face<end1; ++face)
                bPrime[indices[face]]-=coefficients[face]*value1;
            x[cell+1]=value1;
        }
        if (cell<n) {
            if (cell<data.terminalRow)
                optimizedRowsSingleIndexGpr<true,false>(x,bPrime,starts,
                    indices,coefficients,diag,cell,cell+1);
            else
                optimizedTerminalRowsIsolated(x,bPrime,starts,indices,
                    coefficients,diag,cell,cell+1,faces);
        }
    }
}

} // namespace gsExperiment
