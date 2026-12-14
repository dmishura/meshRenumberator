# Runtime-selectable GAMG coarse renumbering — OpenFOAM Foundation v13

## Base and patch

- Upstream Foundation 13 base: tag `version-13`, commit `65eda17ad4caa916bfd0606039db92509670f9f7`.
- The installed source is an unpacked tree with local build-file differences. The patch was checked against it with `git apply --check`; no changes were applied.
- Patch: `patches/gamg-runtime-renumber-v13.patch`.
- Diff: 14 files, 340 insertions, 55 deletions.

## Existing implementation and selection

The Foundation v13 pair agglomerator did not apply CM to newly formed coarse-cell maps. It flips the cell traversal direction on alternating levels to influence the next grouping. The ordinary pair path is also distinct from the static processor-agglomeration path. The graph-based `renumberMethod` API requires a `pointField`; CM itself uses `bandCompression`, while other registered methods can depend on geometry.

The registered method names are `manual`, `random`, `CuthillMcKee`, `spring`, and `structured`. There is no separate registered RCM method and no existing `renumber` boolean in this pair agglomerator.

## Change

A graph-only virtual overload is added to `renumberMethod`. The base implementation emits a clear fatal diagnostic for methods without graph-only support. Cuthill–McKee overrides it and invokes `bandCompression(cellCells)`, applying the class's existing `reverse_` setting.

As in v2606, the factory and runtime selection table move into `libOpenFOAM`; the concrete registrations remain in `librenumberMethods`. This avoids a circular library dependency. GAMG builds coarse adjacency from the already grouped coarse faces, selects a method once per hierarchy construction when explicitly requested, applies its `newToOld` permutation to the coarse-cell map, then proceeds to construct coarse addressing. Processor agglomeration calls keep the legacy behavior through the default null method pointer.

## Configuration and compatibility

```foam
p
{
    solver          GAMG;
    smoother        GaussSeidel;
    coarseRenumber  CuthillMcKee;
}
```

Omitting `coarseRenumber` preserves the original pair-agglomeration numbering. Runtime selection runs only when the entry is present. Methods without graph-only support are rejected. There is no separate registered RCM method.

Only pair agglomeration is changed. Other agglomerators and processor agglomeration are unchanged. No operation is added to solver iterations.

## Review and verification

- The selector lives in `src/OpenFOAM/meshes/renumberMethod/renumberMethodSelection.C`. The table and factory are in `libOpenFOAM` and concrete constructors remain in `librenumberMethods`. Symbol checks found no unresolved renumbering symbols or link dependency on the method library in the core. Both libraries rebuilt in isolated trees.
- The factory diagnoses absent and empty registration tables before lookup. A probe linked only to the core loaded CM on demand. With the method library hidden, both a null table and an allocated empty table failed with an OpenFOAM dictionary diagnostic. With the library available, an unknown method listed the registered choices.
- The graph probe collapsed three crossing fine faces into one undirected coarse edge and retained an isolated vertex. It checked the degree sum, symmetry, duplicate and self-edge exclusion, and equality of the resulting edge set with actual coarse LDU addressing. The probe registered a test method through the public constructor table.
- Length and index bounds are checked before calling `invert()`. The existing `invert()` check rejects duplicates in release builds. The probe rejected a wrong length, an out-of-range index and a duplicate index.
- Cache reuse compares explicit runtime selections whenever either request uses the new option. With no runtime selection on either side, the original cache semantics apply, including legacy v2606 boolean settings. A matching request reused the same hierarchy. A different method on the same registry entry failed explicitly. `GAMGSolver::readControls()` performs the same check on dictionary reread. No check is made per sweep. `cacheAgglomeration` controls retention after solver destruction, so it does not make overlapping requests for the same live hierarchy independent. The existing agglomerator coverage is unchanged.

- Existing graph overloads require a point field and cannot safely be called for arbitrary methods with empty or invented coordinates. The new virtual overload is appended to the base interface. CM delegates to its existing connectivity implementation, which ignores the point field. Rebuild all method libraries and external plugins against the patched header. The probe confirmed that a rebuilt registration can implement the graph overload and that the base implementation rejects a registered method without it.
- Row sorting and deduplication reuse OpenFOAM sorting and the standard unique operation. The existing higher-level connectivity utility requires a `polyMesh` and decomposition library, while GAMG works with local LDU arrays.
- The standalone `renumberMesh -help` smoke check passed. The installed v13 `libmeshTools` and `libsampling` still have unresolved geometry symbols in the mixed build with the upstream-tag core. The graph and runtime probes passed. The installed utility also ran with the patched core and method library and wrote a renumbered cavity mesh in a temporary case. This smoke run does not cover the mismatched geometry code paths.

### Backward compatibility regression

An isolated serial probe solved a diagonally dominant system on two 256-cell LDU graphs, a regular grid and a grid with added diagonal edges. The original installed library and patched library produced byte-identical logs for each row below. The comparison includes every coarse cell map, level size, face count, lower/upper addressing, actual restriction/prolongation outputs, residual histories, iteration counts and final solutions. The probe also confirmed registry reuse with the same dictionary. Default runs used a library search path without `librenumberMethods` for the patched build.

| Configuration | Graph | Coarse levels | GAMG iterations | Original vs patched |
|---|---|---:|---:|---|
| default | regular | 5 | 4 | identical |
| default | irregular | 5 | 4 | identical |

Explicit CM completed a solve in both versions. Two-rank MPI smoke solves passed with default settings and with explicit CM. Each rank owned a separate local LDU graph and the solve exercised MPI collectives. Processor interfaces and production CFD cases were outside this verification.

### Final review

- The base constructor rejects explicit `coarseRenumber` for agglomerators outside the pair family. The existing base constructor remains available and delegates with support disabled. Tested with the registered `dummy` agglomerator. Pair subclasses that use the pair hierarchy builder opt in through its constructor.
- A separately built shared library registered a test graph method, loaded through OpenFOAM’s library loader. Selecting it in the GAMG dictionary completed a serial solve.
- Cache probes verified reuse for matching methods, rejection of a different explicit method and rejection of an explicit method against a cached legacy hierarchy.
- Both static `agglomerate` symbols are exported. The original three-argument function invokes the pointer overload with null. A rebuilt external method must implement the new graph-only virtual overload to be usable by GAMG. No second stock graph-only method is registered in the v13 patch. The dynamically loaded plugin covered the alternate algorithm case.

## Modified files

Both patches update the pair agglomerator and its dictionary defaults, the GAMG cache and solver control checks, the core build files, the renumber factory source and the configuration guide. The v13 patch also extends the base method header and CM implementation.
