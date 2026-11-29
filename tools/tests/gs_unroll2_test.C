#include "GAMGKernels.H"
#include "../gs_unroll2.H"
#include "../gs_scatter_s4c.H"
#include "../gs_minimal_opt.H"
#include <cstring>
#include <iostream>
#include <stdexcept>
#include <vector>
#include <sys/mman.h>
#include <unistd.h>

template<class T>
struct GuardedTail {
    void* mapping=nullptr;
    std::size_t mappingSize=0;
    T* data=nullptr;

    explicit GuardedTail(std::size_t count)
    {
        const long pageSize=sysconf(_SC_PAGESIZE);
        if (pageSize<=0 || count*sizeof(T)>static_cast<std::size_t>(pageSize))
            throw std::runtime_error("guard-page test allocation is too large");
        mappingSize=2*static_cast<std::size_t>(pageSize);
        mapping=mmap(nullptr,mappingSize,PROT_READ|PROT_WRITE,
                     MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        if (mapping==MAP_FAILED) throw std::runtime_error("mmap failed");
        auto* bytes=static_cast<unsigned char*>(mapping);
        if (mprotect(bytes+pageSize,static_cast<std::size_t>(pageSize),PROT_NONE))
            throw std::runtime_error("mprotect failed");
        data=reinterpret_cast<T*>(bytes+pageSize-count*sizeof(T));
    }
    GuardedTail(const GuardedTail&)=delete;
    GuardedTail& operator=(const GuardedTail&)=delete;
    ~GuardedTail() { if (mapping && mapping!=MAP_FAILED) munmap(mapping,mappingSize); }
};

__attribute__((target("avx2,no-fma")))
static void testAssemblyScatterGuardPages()
{
    for (int width : {2,4}) {
        for (int degree=0;degree<=21;++degree) {
            GuardedTail<double> guardedCoefficients(degree);
            GuardedTail<int> guardedIndices(degree);
            for (int i=0;i<degree;++i) {
                guardedCoefficients.data[i]=0.03125*(i+1);
                // All duplicate destinations exercise strict RMW sequencing.
                guardedIndices.data[i]=0;
            }
            double actual[2]={1.75,2.0}, expected[2]={1.75,2.0};
            constexpr double value=0.625;
            int face=0;
            if (width==2)
                gsExperiment::scatterRowM64dUnrolledAssembly<2>(
                    actual,guardedIndices.data,guardedCoefficients.data,
                    face,degree,value);
            else
                gsExperiment::scatterRowM64dUnrolledAssembly<4>(
                    actual,guardedIndices.data,guardedCoefficients.data,
                    face,degree,value);
            for (int f=0;f<degree;++f)
                expected[0]-=guardedCoefficients.data[f]*value;
            if (std::memcmp(actual,expected,sizeof(actual)))
                throw std::runtime_error("assembly scatter guard-page mismatch at degree " +
                    std::to_string(degree) + " width " + std::to_string(width));
        }
    }
    std::cout << "M6.4d-SU2A/SU4A: exact-end guard-page degrees 0-21 passed\n";
}

int main()
{
    constexpr int n=97;
    Foam::labelField owners,neighbours;
    Foam::scalarField coefficients;
    for (int owner=0; owner<n; ++owner) {
        const int degree=(owner*7+3)%33;
        for (int k=1; k<=degree && owner+k<n; ++k) {
            owners.push_back(owner);
            neighbours.push_back(owner+k);
            coefficients.push_back((k%4==0)?0.0:((k%2)?-0.03125:0.0625));
            if (k==1 && owner%11==0) {
                owners.push_back(owner);
                neighbours.push_back(owner+k);
                coefficients.push_back(0.015625);
            }
        }
    }
    smootherTest::gamg::GAMGMatrix matrix(
        n,owners,neighbours,Foam::scalarField(n,3.5),coefficients);
    Foam::scalarField rhs(n),reference(n,0.0),candidate(n,0.0);
    for (int i=0;i<n;++i) rhs[i]=1.0+0.00390625*i;

    smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,1);
    gsExperiment::MinimalOptData data(matrix);
    gsExperiment::U2PairData pairData(matrix);
    gsExperiment::SU2PairData su2PairData(matrix,data.terminalRow);
    gsExperiment::originalGaussSeidelU2(candidate,matrix,rhs,1,data,pairData);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("Original-U2 one-sweep mismatch");
    candidate=0.0;
    gsExperiment::minimal4M64dU2(candidate,matrix,rhs,1,data,pairData);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("M6.4d-U2 one-sweep mismatch");

    smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,191);
    gsExperiment::originalGaussSeidelU2(candidate,matrix,rhs,191,data,pairData);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("Original-U2 192-sweep mismatch");
    candidate=0.0;
    gsExperiment::minimal4M64dU2(candidate,matrix,rhs,191,data,pairData);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("M6.4d-U2 192-sweep mismatch");

    for (int width : {2,4}) {
        candidate=0.0; reference=0.0;
        if (width==2)
            gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(
                candidate,matrix,rhs,1,data);
        else
            gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(
                candidate,matrix,rhs,1,data);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,1);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("scatter-unrolled one-sweep mismatch");
        candidate=0.0; reference=0.0;
        if (width==2)
            gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(
                candidate,matrix,rhs,1,data);
        else
            gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(
                candidate,matrix,rhs,1,data);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,1);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("assembly scatter-unrolled one-sweep mismatch");
        candidate=0.0; reference=0.0;
        if (width==2)
            gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(
                candidate,matrix,rhs,192,data);
        else
            gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(
                candidate,matrix,rhs,192,data);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,192);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("scatter-unrolled 192-sweep mismatch");
        candidate=0.0; reference=0.0;
        if (width==2)
            gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(
                candidate,matrix,rhs,192,data);
        else
            gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(
                candidate,matrix,rhs,192,data);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,192);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("assembly scatter-unrolled 192-sweep mismatch");
    }
    std::cout << "M6.4d-SU2L/SU4L: bitwise 1/192 synthetic validation passed\n";

    // Row 0 has nine identical destinations, exercising duplicates inside
    // both unrolled bodies and across the full-body/remainder boundary. The
    // later row keeps row 0 out of the safe terminal suffix; face storage ends
    // exactly at the last real coefficient/index.
    {
        Foam::labelField repeatedOwner(9,0), repeatedNeighbour(9,1);
        Foam::scalarField repeatedCoefficients(9,0.03125);
        for (int j=0;j<5;++j) {
            repeatedOwner.push_back(2);
            repeatedNeighbour.push_back(3+j);
            repeatedCoefficients.push_back((j%2)?-0.0625:0.09375);
        }
        smootherTest::gamg::GAMGMatrix repeatedMatrix(
            12,repeatedOwner,repeatedNeighbour,Foam::scalarField(12,2.75),
            repeatedCoefficients);
        Foam::scalarField repeatedRhs(12,1.375), repeatedExpected(12,0.0),
                           repeatedActual(12,0.0);
        gsExperiment::MinimalOptData repeatedData(repeatedMatrix);
        for (int width : {2,4}) {
            smootherTest::gamg::gaussSeidelSmooth(
                repeatedExpected,repeatedMatrix,repeatedRhs,1);
            if (width==2)
                gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(
                    repeatedActual,repeatedMatrix,repeatedRhs,1,repeatedData);
            else
                gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(
                    repeatedActual,repeatedMatrix,repeatedRhs,1,repeatedData);
            if (std::memcmp(repeatedExpected.data(),repeatedActual.data(),
                            12*sizeof(double)))
                throw std::runtime_error("repeated-destination scatter mismatch");
            repeatedExpected=0.0; repeatedActual=0.0;
        }
        for (int width : {2,4}) {
            repeatedExpected=0.0; repeatedActual=0.0;
            smootherTest::gamg::gaussSeidelSmooth(
                repeatedExpected,repeatedMatrix,repeatedRhs,192);
            if (width==2)
                gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(
                    repeatedActual,repeatedMatrix,repeatedRhs,192,repeatedData);
            else
                gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(
                    repeatedActual,repeatedMatrix,repeatedRhs,192,repeatedData);
            if (std::memcmp(repeatedExpected.data(),repeatedActual.data(),
                            12*sizeof(double)))
                throw std::runtime_error(
                    "192-sweep repeated-destination scatter mismatch");
        }
    }

    std::cout << "Original-U2 and M6.4d-U2: bitwise 1/192 synthetic validation passed\n";
    testAssemblyScatterGuardPages();
    candidate=0.0; reference=0.0;
    gsExperiment::minimal4M64dSU2(candidate,matrix,rhs,1,data,su2PairData);
    smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,1);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("M6.4d-SU2 one-sweep synthetic mismatch");
    candidate=0.0; reference=0.0;
    gsExperiment::minimal4M64dSU2(candidate,matrix,rhs,192,data,su2PairData);
    smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,192);
    if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
        throw std::runtime_error("M6.4d-SU2 192-sweep synthetic mismatch");
    std::cout << "M6.4d-SU2: bitwise 1/192 synthetic validation passed\n";

    if (__builtin_cpu_supports("avx512f") &&
        __builtin_cpu_supports("avx512vl") &&
        __builtin_cpu_supports("avx512cd")) {
        candidate=0.0; reference=0.0;
        gsExperiment::S4CStats stats;
        gsExperiment::minimal4M64dS4C<true>(candidate,matrix,rhs,1,data,&stats);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,1);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("M6.4d-S4C one-sweep synthetic mismatch");
        candidate=0.0; reference=0.0;
        gsExperiment::minimal4M64dS4C<false>(candidate,matrix,rhs,192,data,nullptr);
        smootherTest::gamg::gaussSeidelSmooth(reference,matrix,rhs,192);
        if (std::memcmp(reference.data(),candidate.data(),n*sizeof(double)))
            throw std::runtime_error("M6.4d-S4C 192-sweep synthetic mismatch");
        if (!stats.conflictChunks || !stats.hardwareChunks ||
            !stats.chunksByActiveLanes[1] || !stats.chunksByActiveLanes[2] ||
            !stats.chunksByActiveLanes[3] || !stats.chunksByActiveLanes[4])
            throw std::runtime_error("S4C synthetic did not exercise all masks and paths");

        auto checkScatterRow=[](const std::vector<int>& ix) {
            std::vector<double> coefficients(ix.size());
            for (std::size_t i=0;i<coefficients.size();++i)
                coefficients[i]=0.125+0.03125*static_cast<double>(i);
            std::vector<double> actual(8), expected(8);
            for (std::size_t i=0;i<actual.size();++i)
                actual[i]=expected[i]=1.0+0.25*static_cast<double>(i);
            constexpr double value=0.75;
            gsExperiment::S4CStats path;
            gsExperiment::scatterRowS4C<true>(actual.data(),ix.data(),
                coefficients.data(),0,static_cast<int>(ix.size()),value,&path);
            for (std::size_t f=0;f<ix.size();++f)
                expected[static_cast<std::size_t>(ix[f])]-=coefficients[f]*value;
            if (std::memcmp(actual.data(),expected.data(),actual.size()*sizeof(double)))
                throw std::runtime_error("S4C scatter row differs from scalar order");
            std::uint64_t total=0;
            for (int lanes=1;lanes<=4;++lanes) total+=path.chunksByActiveLanes[lanes];
            if (total != (ix.size()+3)/4)
                throw std::runtime_error("S4C active chunk count mismatch");
        };
        checkScatterRow({});
        for (int len=1;len<=9;++len) {
            std::vector<int> ix(static_cast<std::size_t>(len));
            for (int i=0;i<len;++i) ix[static_cast<std::size_t>(i)]=i%7;
            checkScatterRow(ix);
        }
        checkScatterRow({0,0});
        checkScatterRow({0,0,0});
        checkScatterRow({0,0,0,0});
        checkScatterRow({1,1,2,2});
        checkScatterRow({0,1,2,3,0}); // repeated destination across chunks
        checkScatterRow({0}); // active index zero with three inactive lanes
        std::cout << "M6.4d-S4C: bitwise 1/192 and scatter chunk edge cases passed\n";
    }

    // Explicit dependency guards: row 0 scattering into bPrime[1] and row 1
    // gathering psi[0] both require the original serial order. Shared writes
    // to a third destination do not prohibit pairing when scatter order stays
    // serialized.
    auto checkPairSafety=[](int n, const Foam::labelField& owner,
                            const Foam::labelField& neighbour,
                            bool expected, const char* message) {
        smootherTest::gamg::GAMGMatrix m(
            n,owner,neighbour,Foam::scalarField(n,2.0),
            Foam::scalarField(owner.size(),0.125));
        gsExperiment::U2PairData p(m);
        if (bool(p.canOverlap[0])!=expected)
            throw std::runtime_error(message);
    };
    checkPairSafety(4,Foam::labelField{0},Foam::labelField{1},false,
                    "bPrime producer/consumer dependency was missed");
    checkPairSafety(4,Foam::labelField{0,1},Foam::labelField{2,2},true,
                    "shared scatter destination incorrectly blocked pairing");

    auto checkSu2Pair=[&](int cells, const Foam::labelField& owner,
                          const Foam::labelField& neighbour,
                          bool expectedEligible, std::size_t expectedShared,
                          std::size_t expectedBPrime) {
        smootherTest::gamg::GAMGMatrix m(cells,owner,neighbour,
            Foam::scalarField(cells,2.0),Foam::scalarField(owner.size(),0.125));
        gsExperiment::MinimalOptData d(m);
        gsExperiment::SU2PairData p(m,d.terminalRow);
        if (bool(p.eligible[0])!=expectedEligible ||
            p.sharedScatterRejects!=expectedShared ||
            p.directBPrimeRejects!=expectedBPrime)
            throw std::runtime_error("SU2 pair eligibility/rejection reason mismatch: got " +
                std::to_string(int(p.eligible[0])) + "," +
                std::to_string(p.sharedScatterRejects) + "," +
                std::to_string(p.directBPrimeRejects) + " expected " +
                std::to_string(int(expectedEligible)) + "," +
                std::to_string(expectedShared) + "," +
                std::to_string(expectedBPrime));
    };
    // At least ten faces keep the tested pair outside the terminal suffix.
    checkSu2Pair(8,
        Foam::labelField{0,0,1,1,2,2,3,3,4,4},
        Foam::labelField{2,3,3,4,5,6,6,7,6,7},
        false,1,0);
    checkSu2Pair(8,
        Foam::labelField{0,0,1,1,2,2,3,3,4,4},
        Foam::labelField{1,3,3,4,5,6,6,7,6,7},
        false,1,1);
    checkSu2Pair(8,
        Foam::labelField{0,0,1,1,2,2,3,3,4,4},
        Foam::labelField{2,3,4,5,5,6,6,7,6,7},
        true,0,0);

    // Exercise the psi producer/consumer guard directly. Such a descending
    // address is not emitted by the current upper-triangular LDU builder, but
    // the predicate must remain correct if the addressing convention changes.
    {
        const int starts[]={0,0,1,1,1};
        const int indices[]={0};
        std::vector<int> marks(4,-1);
        const auto r=gsExperiment::SU2PairData::inspectPair(
            0,4,starts,indices,marks,0);
        if (!r.psi || r.bPrime || r.shared || r.terminal)
            throw std::runtime_error("SU2 psi dependency guard was missed");
        const auto t=gsExperiment::SU2PairData::inspectPair(
            2,3,starts,indices,marks,1);
        if (!t.terminal)
            throw std::runtime_error("SU2 terminal pair guard was missed");
    }
}
