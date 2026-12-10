# AMD `MTB_Tutorial` run consistency audit

Проверена новая AMD серия после исправления нумерации: 8 run-папок, 40 логов (5 повторов на папку), от `1796935467` и новее. Старые AMD `odc` измерения из предыдущей серии сюда не включены. В каждой папке все пять логов завершили `Time = 500`; `FOAM FATAL` не найден.

## Повторы и solver trace

В каждом логе найдено 500 шагов и 3000 solver records: ровно по 500 для `Ux`, `Uy`, `Uz`, `p`, `omega`, `k`. Для всех восьми папок совпадают порядок solver events, последовательность `No Iterations` и вся распарсенная история initial/final residual между пятью повторами (1 уникальная трасса из 5).

Поля `Ux`, `Uy`, `Uz`, `k`, `omega` решаются `smoothSolver`; `p` — `GAMG`. Внутри одинаковой сборки разные нумерации имеют разные численные траектории и часто разные counts; это не расхождение повторов. Pairwise сравнение первых повторов одной сборки ниже показывает число несовпавших записей `No Iterations` из 3000.

| Build | Run A | Run B | Different iteration records / 3000 | Residual records changed / 3000 |
|---|---|---|---:|---:|
| OFM-v2026-AVX2 | odc | rcm | 2238 | 3000 |
| OFM-v2026-AVX2-M4.6 | odc | cm | 1476 | 3000 |
| OFM-v2026-AVX512 | odc | cm | 1479 | 3000 |
| OFM-v2026-AVX512 | odc | rcm | 2242 | 3000 |
| OFM-v2026-AVX512 | cm | rcm | 1884 | 3000 |

## ODC trace между сборками

Для ODC, запущенного на трёх профилях `OFM-v2026`, `OFM-v2026-AVX2` и `OFM-v2026-AVX2-M4.6`, последовательности solver events, iteration counts и residual values совпадают точно. ODC на `OFM-v2026-AVX512` отличается от AVX2 ODC в 63 из 3000 записей числа итераций и в 2551 residual event; максимальные абсолютные отличия residual — 0.00204632 initial и 0.000184385 final. Внутри самих пяти AVX512 повторов трасса идентична. Это межсборочное численное отличие, не нестабильность повторов; в причинах по этим логам не делаю вывода.

## Итерации и Gauss-Seidel sweeps

Таблица показывает сумму `No Iterations` за одну полную 500-шаговую реализацию (все пять повторов внутри каждой папки дают те же значения). Конфигурация `fvSolution` одинакова во всех восьми папках: для U/k/omega указан `smoothSolver`, `smoother GaussSeidel`, `nSweeps 1`. Поэтому сумма по Ux/Uy/Uz/k/omega равна числу вызовов GS smoother для `smoothSolver` в одном прогоне. `p_GAMG_cycles` — сумма `No Iterations` GAMG, то есть число GAMG cycles, не внутреннее число GS sweeps на multigrid уровнях. Явных GS sweep counters в solver logs нет; полное число внутренних GAMG sweeps из этих логов не восстанавливается.

| Build | Run | Numbering | Ux | Uy | Uz | k | omega | p GAMG cycles | smoothSolver GS sweeps |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| OFM-v2026 | MTB_Tutorial_1796935467_odc | odc | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 | 12306 |
| OFM-v2026-AVX2 | MTB_Tutorial_1796937527_odc | odc | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 | 12306 |
| OFM-v2026-AVX2 | MTB_Tutorial_1796938506_rcm | rcm | 4346 | 4056 | 3965 | 2006 | 1547 | 1823 | 15920 |
| OFM-v2026-AVX2-M4.6 | MTB_Tutorial_1796940180_odc | odc | 3299 | 3001 | 3003 | 1500 | 1503 | 1995 | 12306 |
| OFM-v2026-AVX2-M4.6 | MTB_Tutorial_1796944774_cm | cm | 3866 | 3518 | 3496 | 1500 | 1509 | 1964 | 13889 |
| OFM-v2026-AVX512 | MTB_Tutorial_1796941356_odc | odc | 3297 | 3001 | 3007 | 1500 | 1503 | 1990 | 12308 |
| OFM-v2026-AVX512 | MTB_Tutorial_1796942599_cm | cm | 3863 | 3522 | 3491 | 1500 | 1509 | 1955 | 13885 |
| OFM-v2026-AVX512 | MTB_Tutorial_1796943798_rcm | rcm | 4343 | 4054 | 3962 | 2006 | 1547 | 1821 | 15912 |

## Residual histories

Для каждого run набора начальные и конечные residuals совпадают между всеми пятью повторами на каждом из 3000 solver events. Полный распарсенный trace с временем шага, solver/field, residuals и iteration counts сохранён в gzip CSV; `consistency_amdR16.csv` содержит SHA-256 истории для каждой папки, а `solver_iterations_amdR16.csv` — min/max/mean итераций на solver call и residual на шагах 1 и 500. Между numbering-вариантами residuals не обязаны совпадать: GS-порядок зависит от нумерации.

## Файлы

- [Обновлённая AMD FOM таблица](summary_amdR16.md) и [CSV](summary_amdR16.csv). FOM — `ExecutionTime` после последнего `Time = 500`.
- [Повторная консистентность и hashes](consistency_amdR16.csv).
- [Счётчики solver iterations и крайние residuals](solver_iterations_amdR16.csv).
- [GS sweep totals для smoothSolver](gs_sweeps_amdR16.csv).
- [Сравнение трасс между numbering вариантами](variant_trace_comparison_amdR16.csv).
- [Сравнение ODC traces между профилями сборки](cross_build_odc_trace_amdR16.csv).
- [Полная история solver events](solver_events_amdR16.csv.gz).
