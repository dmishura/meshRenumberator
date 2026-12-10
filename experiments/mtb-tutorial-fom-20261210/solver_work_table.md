# Solver work by numbering

ExecutionTime is the median of five logs at the last `Time = 500`. Iteration columns are sums of logged `No Iterations` over one 500-step run; all five repeats for each run have identical solver histories. GAMG cycles are the sum of `No Iterations` for solver `GAMG`, field `p` (500 GAMG calls). Solver field names are taken from the logs. Rows keep platform/build separate; numbering is not pooled across builds.

| Platform | Build | Numbering | ExecutionTime (s) | Ux iterations | Uy iterations | Uz iterations | k iterations | omega iterations | GAMG cycles |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| amdR16 | OFM-v2026 | odc | 142.59 | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 |
| amdR16 | OFM-v2026-AVX2 | odc | 139.30 | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 |
| amdR16 | OFM-v2026-AVX2 | rcm | 141.82 | 4346 | 4056 | 3965 | 2006 | 1547 | 1823 |
| amdR16 | OFM-v2026-AVX2-M4.6 | cm | 141.70 | 3866 | 3518 | 3496 | 1500 | 1509 | 1964 |
| amdR16 | OFM-v2026-AVX2-M4.6 | odc | 141.10 | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 |
| amdR16 | OFM-v2026-AVX512 | cm | 141.31 | 3863 | 3522 | 3491 | 1500 | 1509 | 1955 |
| amdR16 | OFM-v2026-AVX512 | odc | 139.89 | 3297 | 3001 | 3007 | 1500 | 1503 | 1990 |
| amdR16 | OFM-v2026-AVX512 | rcm | 141.71 | 4343 | 4054 | 3962 | 2006 | 1547 | 1821 |
| intelM2 | OFM-v2026 | odc | 172.67 | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 |
| intelM2 | OFM-v2026-AVX2 | cm | 183.73 | 3866 | 3518 | 3496 | 1500 | 1509 | 1964 |
| intelM2 | OFM-v2026-AVX2 | odc | 173.86 | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 |
| intelM2 | OFM-v2026-AVX2 | rcm | 184.89 | 4346 | 4056 | 3965 | 2006 | 1547 | 1823 |
| intelM2 | OFM-v2026-AVX2-M4.6 | cm | 183.11 | 3866 | 3518 | 3496 | 1500 | 1509 | 1964 |
| intelM2 | OFM-v2026-AVX2-M4.6 | odc | 184.25 | 3622 | 3409 | 3372 | 1505 | 1500 | 1899 |

## GAMG vs smoothSolver work

В сопоставимой AVX2 паре ODC/RCM на обеих платформах ODC уменьшает сумму `smoothSolver` iterations (Ux+Uy+Uz+k+omega) с 15,920 до 12,306 (−3,614), но увеличивает GAMG cycles с 1,823 до 1,995 (+172). По числу итераций дополнительная GAMG работа меньше сокращения smoothSolver sweeps, однако одна GAMG cycle не равна по стоимости одной smoothSolver sweep. Измеренный `ExecutionTime` ниже у ODC: AMD 139.30 vs 141.82 s; Intel 173.86 vs 184.89 s. Это итоговая наблюдаемая разница времени для этих AVX2 запусков, а не модель относительной стоимости двух видов работы.

Пять повторов внутри каждого run имеют одинаковые итерационные/residual traces. Между numbering-вариантами traces отличаются, что ожидаемо для упорядоченных итерационных решателей.
