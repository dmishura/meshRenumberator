# Runtime-selectable GAMG coarse renumbering — OpenFOAM v2606

## Base and patch

- OpenCFD source base: `3e174a857ad0b411c695cc4ebc5fb32800bc8a95`.
- Patch: `patches/gamg-runtime-renumber-v2606.patch`.
- Patch application check against `/home/dmishura/OpenFOAM/OFM-v2026/OpenFOAM-v2606`: the clean base passed. The local working tree has GAMG debug edits that overlap the cache hunks in `GAMGAgglomeration.C` and require reconciliation before application.
- Diff: 11 files, 332 insertions, 57 deletions.

## Existing implementation and selection

`pairGAMGAgglomeration::agglomerate` previously controlled coarse renumbering with `renumber` (default `false`) and directly called `meshTools::bandCompression` on the coarse graph. The returned order was inverted and applied to `coarseCellMap` before coarse LDU addressing was built. `renumberMethod` is provided by `librenumberMethods`, which depends on mesh libraries; linking it from `libOpenFOAM` would create a dependency cycle.

The registered method names in this source are `CuthillMcKee`, `RCM`, `manual`, `none`, `random`, `reverseCuthillMcKee`, `spring`, and `structured`. The method interface has a graph-only `renumber(const labelListList&)` overload.

## Change

The runtime selection table and `New()` selector are moved to `libOpenFOAM`, while concrete method registrations remain in `librenumberMethods`. The selector loads `librenumberMethods.so` on demand and then opens configured `libs`; this avoids a link-time dependency from `libOpenFOAM` back to `librenumberMethods`.

When explicitly requested, GAMG creates the selected method once per pair-agglomeration hierarchy build and passes unique coarse adjacency to its graph-only interface. The returned `newToOld` order is inverted and applied to the coarse map before subsequent addressing is constructed. Static processor-agglomeration calls retain the original boolean interface and numbering.

## Configuration and compatibility

```foam
p
{
    solver          GAMG;
    smoother        GaussSeidel;
    coarseRenumber  CuthillMcKee;
}
```

Omitting `coarseRenumber` preserves the legacy path. The default `renumber false` uses the original agglomeration numbering. Legacy `renumber true` still invokes the original raw-offset Cuthill–McKee path. An explicit `coarseRenumber` enables runtime selection. Combining it with an explicit `renumber false` is rejected.

Only the pair agglomerator path is affected. Processor agglomeration and other agglomerator implementations are unchanged. Renumbering runs only while constructing a hierarchy.

## Review and verification

- The selector lives in `src/OpenFOAM/meshes/renumberMethod/renumberMethodSelection.C`. The table and factory are in `libOpenFOAM` and concrete constructors remain in `librenumberMethods`. Symbol checks found no unresolved renumbering symbols or link dependency on the method library in the core. Both libraries rebuilt in isolated trees.
- The factory diagnoses absent and empty registration tables before lookup. A probe linked only to the core loaded CM on demand. With the method library hidden, both a null table and an allocated empty table failed with an OpenFOAM dictionary diagnostic. With the library available, an unknown method listed the registered choices.
- The graph probe collapsed three crossing fine faces into one undirected coarse edge and retained an isolated vertex. It checked the degree sum, symmetry, duplicate and self-edge exclusion, and equality of the resulting edge set with actual coarse LDU addressing. The probe registered a test method through the public constructor table.
- Length and index bounds are checked before calling `invert()`. The existing `invert()` check rejects duplicates in release builds. The probe rejected a wrong length, an out-of-range index and a duplicate index.
- Cache reuse compares explicit runtime selections whenever either request uses the new option. With no runtime selection on either side, the original cache semantics apply, including legacy v2606 boolean settings. A matching request reused the same hierarchy. A different method on the same registry entry failed explicitly. `GAMGSolver::readControls()` performs the same check on dictionary reread. No check is made per sweep. `cacheAgglomeration` controls retention after solver destruction, so it does not make overlapping requests for the same live hierarchy independent. The existing agglomerator coverage is unchanged.

- `autoPtr::get()` passes an optional method without checking or transferring ownership. `renumber false` built a hierarchy and produced the same first mapping as the unmodified installation on the probe. Two consecutive calls to the legacy disabled path matched the unmodified library exactly, including the reversed traversal.
- The legacy connectivity implementation is preserved byte for byte. Unique adjacency is constructed only for the new runtime path.
- A registered test method that reported `needs_mesh()` failed before graph dispatch. Constructors requiring mandatory method settings can still reject the minimal dictionary with their usual diagnostic. The standalone `renumberMesh -list-renumber` check passed. The installed utility also ran with the patched core and method library and wrote a renumbered cavity mesh in a temporary case.

### Backward compatibility regression

An isolated serial probe solved a diagonally dominant system on two 256-cell LDU graphs, a regular grid and a grid with added diagonal edges. The original installed library and patched library produced byte-identical logs for each row below. The comparison includes every coarse cell map, level size, face count, lower/upper addressing, actual restriction/prolongation outputs, residual histories, iteration counts and final solutions. The probe also confirmed registry reuse with the same dictionary. Default runs used a library search path without `librenumberMethods` for the patched build.

| Configuration | Graph | Coarse levels | GAMG iterations | Original vs patched |
|---|---|---:|---:|---|
| default | regular | 5 | 4 | identical |
| default | irregular | 5 | 4 | identical |
| legacyFalse | regular | 5 | 4 | identical |
| legacyFalse | irregular | 5 | 4 | identical |
| legacyTrue | regular | 4 | 4 | identical |
| legacyTrue | irregular | 4 | 4 | identical |

Explicit CM completed a solve in both versions. The conflicting v2606 dictionary exited with the expected diagnostic. Two-rank MPI smoke solves passed with default settings and with explicit CM. Each rank owned a separate local LDU graph and the solve exercised MPI collectives. Processor interfaces and production CFD cases were outside this verification.

### Final review

- The base constructor rejects explicit `coarseRenumber` for agglomerators outside the pair family. The existing base constructor remains available and delegates with support disabled. Tested with the registered `dummy` agglomerator. Pair subclasses that use the pair hierarchy builder opt in through its constructor.
- A separately built shared library registered a test graph method, loaded through OpenFOAM’s library loader. Selecting it in the GAMG dictionary completed a serial solve.
- Cache probes verified reuse for matching methods, rejection of a different explicit method and rejection of an explicit method against a cached legacy hierarchy.
- A cache request changing only the legacy `renumber` switch reused the original legacy hierarchy. The validation tracks only the explicit runtime method.
- Registered `reverseCuthillMcKee` completed a solve. Explicit CM gave five levels on the irregular graph, compared with four for legacy CM. On the first aggregate graph, replacing the legacy adjacency with unique symmetric adjacency changed the permutation while holding the raw-offset CM overload fixed. On the cleaned graph, switching CM overloads and sorting neighbour lists independently did not change it. The two overloads still count degrees differently in source. The observed difference came from graph construction on this input. The original implementation remains intact.

## Modified files

Both patches update the pair agglomerator and its dictionary defaults, the GAMG cache and solver control checks, the core build files, the renumber factory source and the configuration guide.
