# DrivAer Fastback S — numbering × M6 performance

## Method and validation

This campaign uses the reconstructed DrivAer S topology and the established identity-face canonicalization. RCM, BFS-C, BFS-D and ODC maps were generated with the archived project implementations; source geometry and source mesh were left untouched. All five mapped meshes passed the repository full OpenFOAM mesh validation. The original-numbering timing baseline is reused from the clean 2026-12-12 campaign after exact probe/source/compiler hashes and Original maps/address arrays were matched.

The benchmark used GCC 15.2, AVX2/no-FMA, CPU 0, one thread, eight warmups and seven repetitions of 64 sweeps. Setup was outside timing; psi was reset outside repetitions; one bPrime workspace was reused per probe, and the per-sweep source copy remained timed. No PMU counters or CFD solves were used.

All 24 new host/numbering/kernel validation checks passed. M6.2d and M6.4d matched OriginalGS bitwise for one and 192 sweeps within each numbering. Probe validation also compared converged solutions after mapping cells to original IDs, with a maximum common-solution error below 1e-11 and residual below 1e-10. Original's six checks were reused from the compatible clean campaign.

## Static LDU summary

F percentages use all cells, including F=0. ψ locality values are the previous W4 chunk proxies, not measured cache misses.

| Numbering | Mean F | F=0 | F=1 | F=2 | F=3 | F=4 | F≥5 | P50/P90/P99/max F | H2 | Equal-F adjacency | W2/W4 utilization |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Original | 2.998 | 5.56% | 13.07% | 20.37% | 26.13% | 18.07% | 16.81% | 3 / 5 / 8 / 19 | 2.362 | 27.81% | 85.40% / 66.84% |
| RCM | 2.998 | 0.00% | 6.16% | 23.16% | 42.40% | 21.54% | 6.74% | 3 / 4 / 5 / 9 | 1.913 | 35.41% | 84.48% / 70.22% |
| BFS-C | 2.998 | 0.54% | 7.69% | 24.12% | 41.07% | 18.89% | 7.69% | 3 / 4 / 7 / 14 | 2.094 | 34.11% | 84.53% / 69.63% |
| BFS-D | 2.998 | 0.00% | 5.68% | 23.70% | 42.85% | 21.00% | 6.78% | 3 / 4 / 5 / 9 | 1.904 | 36.62% | 84.49% / 70.20% |
| ODC | 2.998 | 0.86% | 8.62% | 14.51% | 52.76% | 18.05% | 5.21% | 3 / 4 / 7 / 14 | 1.000 | 77.95% | 82.30% / 71.60% |

Across all validation logs, max mapped cross-numbering solution error was 1.110e-15; max residual was 1.688e-14.

| Numbering | Mean/median/P90/P99/max gap | Max gap / cells | ψ lines/chunk mean | ψ 4KiB pages/chunk mean | ψ 2MiB pages/chunk mean | Consecutive ψ target gap P50/P90/P99 | Same-line consecutive ψ targets | Independent adjacent rows | Direct dependency rows | Shared-scatter rows | Both | Immediate last Scatter→Consume | SC distance P50/P90/P99 cells |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Original | 10841/28/34887/123056/398,341 | 0.905 | 2.052 | 1.552 | 1.041 | 8/19075/115215 | 37.17% | 47.30% | 20.53% | 32.64% | 0.48% | 79.04% | 6/10458/85469 |
| RCM | 4873/2921/12494/13217/13,442 | 0.031 | 2.278 | 1.739 | 1.018 | 20/11649/13087 | 29.36% | 33.28% | 26.95% | 46.22% | 6.45% | 72.62% | 3/9700/13029 |
| BFS-C | 4907/2903/13185/13601/13,809 | 0.031 | 2.220 | 1.711 | 1.020 | 18/11991/13540 | 31.65% | 37.05% | 26.56% | 37.18% | 0.79% | 78.90% | 4/10928/13510 |
| BFS-D | 4907/2903/13185/13601/13,809 | 0.031 | 2.270 | 1.719 | 1.017 | 18/11916/13542 | 29.77% | 33.71% | 26.56% | 46.30% | 6.57% | 73.04% | 3/9943/13498 |
| ODC | 4906/2899/13176/13599/17,920 | 0.041 | 2.406 | 1.742 | 1.021 | 23/11936/13535 | 24.56% | 50.54% | 24.98% | 25.21% | 0.73% | 86.20% | 6/9759/13486 |

## Performance

### amdR16

| Numbering | Kernel | ms/sweep | ns/cell | Kernel speedup | Numbering speedup | Combined speedup |
|---|---|---:|---:|---:|---:|---:|
| Original | OriginalGS | 1.9659 | 4.465 | 1.000× | 1.000× | 1.000× |
| Original | M6.2d | 1.9240 | 4.370 | 1.022× | 1.000× | 1.022× |
| Original | M6.4d | 1.8639 | 4.234 | 1.055× | 1.000× | 1.055× |
| RCM | OriginalGS | 1.8449 | 4.190 | 1.000× | 1.066× | 1.066× |
| RCM | M6.2d | 1.8167 | 4.126 | 1.016× | 1.059× | 1.082× |
| RCM | M6.4d | 1.6957 | 3.852 | 1.088× | 1.099× | 1.159× |
| BFS-C | OriginalGS | 1.9903 | 4.521 | 1.000× | 0.988× | 0.988× |
| BFS-C | M6.2d | 1.9219 | 4.365 | 1.036× | 1.001× | 1.023× |
| BFS-C | M6.4d | 1.8214 | 4.137 | 1.093× | 1.023× | 1.079× |
| BFS-D | OriginalGS | 1.8731 | 4.255 | 1.000× | 1.050× | 1.050× |
| BFS-D | M6.2d | 1.8287 | 4.154 | 1.024× | 1.052× | 1.075× |
| BFS-D | M6.4d | 1.7288 | 3.927 | 1.083× | 1.078× | 1.137× |
| ODC | OriginalGS | 1.6438 | 3.734 | 1.000× | 1.196× | 1.196× |
| ODC | M6.2d | 1.5709 | 3.568 | 1.046× | 1.225× | 1.251× |
| ODC | M6.4d | 1.5997 | 3.634 | 1.028× | 1.165× | 1.229× |

Fastest combination: **ODC + M6.2d**, 1.5709 ms/sweep (1.251× versus Original + OriginalGS).

### intelM2

| Numbering | Kernel | ms/sweep | ns/cell | Kernel speedup | Numbering speedup | Combined speedup |
|---|---|---:|---:|---:|---:|---:|
| Original | OriginalGS | 2.7018 | 6.137 | 1.000× | 1.000× | 1.000× |
| Original | M6.2d | 2.8208 | 6.407 | 0.958× | 1.000× | 0.958× |
| Original | M6.4d | 2.6650 | 6.053 | 1.014× | 1.000× | 1.014× |
| RCM | OriginalGS | 2.5525 | 5.798 | 1.000× | 1.059× | 1.059× |
| RCM | M6.2d | 2.6765 | 6.079 | 0.954× | 1.054× | 1.009× |
| RCM | M6.4d | 2.4023 | 5.456 | 1.063× | 1.109× | 1.125× |
| BFS-C | OriginalGS | 2.7142 | 6.165 | 1.000× | 0.995× | 0.995× |
| BFS-C | M6.2d | 2.8383 | 6.447 | 0.956× | 0.994× | 0.952× |
| BFS-C | M6.4d | 2.5451 | 5.781 | 1.066× | 1.047× | 1.062× |
| BFS-D | OriginalGS | 2.5480 | 5.788 | 1.000× | 1.060× | 1.060× |
| BFS-D | M6.2d | 2.6785 | 6.084 | 0.951× | 1.053× | 1.009× |
| BFS-D | M6.4d | 2.4004 | 5.452 | 1.061× | 1.110× | 1.126× |
| ODC | OriginalGS | 2.1579 | 4.902 | 1.000× | 1.252× | 1.252× |
| ODC | M6.2d | 2.1407 | 4.862 | 1.008× | 1.318× | 1.262× |
| ODC | M6.4d | 2.0784 | 4.721 | 1.038× | 1.282× | 1.300× |

Fastest combination: **ODC + M6.4d**, 2.0784 ms/sweep (1.300× versus Original + OriginalGS).

## Findings

1. **OriginalGS:** fastest numbering is amdR16: ODC; intelM2: ODC.
2. **M6 kernels:** fastest M6.2d/M6.4d numberings are amdR16: M6.2d=ODC, M6.4d=ODC; intelM2: M6.2d=ODC, M6.4d=ODC.
3. The best numbering is the same across kernels on each host.
4. ODC changes owner groups from F=3 26.13% / F≥5 16.81% to 52.76% / 5.21%, respectively.
5. ODC's M6.4d result versus Original numbering: amdR16 1.165×; intelM2 1.282×.
6. BFS-C/BFS-D versus RCM are shown by the fixed-kernel numbering-speedup columns. Their ranking is not assumed to transfer from MotorBike.
7. Kernel ranking: AMD prefers M6.4d for Original, RCM, BFS-C and BFS-D, but ODC flips the order and M6.2d is about 1.8% faster than M6.4d. Intel prefers M6.4d for all five numberings.
8. Maximum combined speedup: amdR16 1.251×; intelM2 1.300×.
9. Static degree and index metrics are descriptive only. Even where one numbering improves group shape and index gaps, hardware timings vary by kernel and host; no causal explanation is assigned without PMU data.

## ODC definition

ODC is CAR-v3.1 Fixed Frontier FF-D1, K=8: strict BFS-C layer ordering, first eight remaining candidates in BFS-C rank order, stable candidate removal, score `abs(dynamic owner degree − previous row owner degree)`, ties by BFS-C rank. It is not a degree-3 frequency objective.

## Reproducibility artifacts

- `input_manifest.json`, `permutations/`, mapped `inputs/`, and validation JSONs preserve source identity, map hashes, and remapped topology.
- `static_ldu_metrics.csv`, `owner_degree_histogram.csv`, and `owner_degree_transition_matrix.csv` preserve graph structure.
- `raw_timing_samples.csv` includes 210 repetitions (30 combinations × 7), including the copied Original baseline; `timing/` stores raw logs.
- `performance_summary.csv` and `performance_comparison.csv` report timing variability and all three speedup definitions.
- `machine_build_manifest.json` and `execution_order.csv` document compatibility and actual run order.
- `plots/` contains per-host timing and owner-degree charts.
