# M6.4d-SU2A / SU4A — amdR16 results

## Summary

The assembly-controlled variants pass bitwise validation and the exact-end guard-page checks. The generated main-row gather remains the same 24-instruction sequence as M6.4d. SU2A reaches the intended 13-instruction two-face body and SU4A the intended 23-instruction four-face body, with no stack accesses in the owner-row gather/scatter loops.

SU2A is the more promising variant. It is effectively tied with M6.4d for the three Original numberings and is 1.3–1.6% faster by median on the three RCM numberings. SU4A is slower in five of six configurations; Cavity3d RCM is the exception at 1.5% faster by median, despite having virtually no four-face full-body coverage. These are timing observations; no PMU counters were collected, so the cause of the differences is unknown.

## Implementation and correctness

The new selectors are `M6.4d-SU2A` and `M6.4d-SU4A`. They reuse the M6.4d main gather and the unchanged isolated Terminal helper, and replace only the main-row scalar scatter. The source is in [gs_minimal_opt.H](/home/dmishura/uGS/meshRenumberator/tools/gs_minimal_opt.H) and selector/validation dispatch is in [gs_probe.C](/home/dmishura/uGS/meshRenumberator/tools/gs_probe.C).

Both variants matched Scalar bitwise after one and 192 sweeps on all 29 existing mesh/numbering configurations: 58/58 checks passed on the final binary. The synthetic ASan/UBSan test passed for degrees 0–21, including repeated destinations. A separate guard-page test put the coefficient and index arrays immediately before a protected page and passed for every degree 0–21 for both widths. This directly checks the inline assembly's exact-end reads, which sanitizers cannot instrument.

The exact validation rows and logs are in [`validation/`](validation/validation_summary_final.csv). Build, validation and timing command templates are in [`commands.txt`](commands.txt); the synthetic ASan/UBSan passing output is [`synthetic_asan_ubsan.log`](synthetic_asan_ubsan.log).

## AMD machine-code review

The final executable was built on amdR16 with GCC 15.2.0, `-O3 -std=c++17 -fopenmp`; the kernels use `target("avx2,no-fma")`. Binary SHA-256 is `b7b294435b6f6b842f84b1748d8ce33e16d10ec7824313d64c9036dc93e0534de`; ELF build ID is `6edb938ad601873aa0bdb629c1a23d45b982ef34`. The remote probe source has the amdR16-specific X-only mesh-centre check; kernel code is otherwise the same as the repository source.

The M6.4d, SU2A and SU4A gather chunks have the same normalized instruction sequence and count (24): four `movsxd` index loads, four scalar indirect `psi` loads, two `vmulpd`, mask-offset calculation, two `vandpd`, four ordered `vsubsd`, two unpack operations, induction update, compare and branch. There are no gather instructions, AVX-512 instructions, or FMA in these paths. The complete functions and focused disassembly are [`full_binary.asm`](disassembly/full_binary.asm) and [`focused_functions.asm`](disassembly/focused_functions.asm).

| Kernel | Gather instructions/chunk | Full scatter faces | Full scatter-body instructions | Instructions/full face | Scatter induction state | Stack traffic in main owner-row loop |
|---|---:|---:|---:|---:|---|---|
| M6.4d | 24 | 1 | 8 | 8.00 | 1 | 0 |
| SU2L | 24 | 2 | 16 | 8.00 | compiler-maintained extra state | row-start save/restore |
| SU4L | 24 | 4 | 27 | 6.75 | 3 induction variables | 0 |
| SU2A | 24 | 2 | **13** | **6.50** | 1 | 0 |
| SU4A | 24 | 4 | **23** | **5.75** | 1 | 0 |

SU2A computes `limit=end-1` once. Its full body is two ordered scalar RMWs followed by one face increment, compare and branch; the possible final face is one straight-line RMW. SU4A uses the requested `limit=end-3`, loops while `face<limit`, then computes the remaining position once and dispatches to an ascending end-relative fall-through tail. The full body has four ordered scalar RMWs and only one induction variable. Its short-row tails still cost more than the scalar loop for degrees 1–3.

The current register map in the main row path uses one temporary integer GPR for indexed loads and the same temporary for the scatter destination. The peak is 14 simultaneously live GPR values across the gather/scatter path: seven array bases, two outer-loop values, row start/end, the M6 zero value, and the current face/limit/index temporaries. The gather has three live XMM values at peak (accumulator and two product pairs); scatter has the cell value, product and old destination value. No compiler spill/reload appears inside the row loop. The functions do have ordinary prologue saves and sweep/Terminal bookkeeping on the stack; these are not per-row spills.

Register liveness for the compiled A variants:

| Phase | Simultaneously live GPR values | Live XMM values | Stack in phase |
|---|---:|---:|---|
| Row entry (bases, outer state, start/end, zero) | 12 | 1 accumulator | None |
| Gather setup (adds face induction) | 13 | 1 accumulator | None |
| Gather chunk (adds reusable index/offset temporary) | **14** | **3** accumulator + two XMM products | None |
| Diagonal division | 12 | 1 cell value | None |
| Scatter setup (adds one computed limit) | 13 | 1 cell value | None |
| Full scatter chunk (adds one destination index) | **14** | **3** cell value + product + old destination | None |
| Scatter tail | **14** | **3** cell value + product + old destination | None |
| Outer-loop/sweep transition | 10 | 0–1 | Sweep/terminal bookkeeping only |

The values counted are simultaneously live registers in the listed hot phases, rather than the union of registers mentioned by the function. The row-entry and gather values are shared with M6's loop; A adds no row-state register before gather. The wrapper reloads its outer loop bound from a stack slot once per sweep; this is existing loop bookkeeping, not a per-row spill.

The noinline Terminal helper call and body are unchanged. Function sizes from the final binary are M6 581 bytes, SU2L 710, SU4L 772, SU2A 608 and SU4A 736.

### Exact short-row scatter paths

Counts below include scatter setup/dispatch and loop control for the main path. The full 0–21-degree table is [`degree_instruction_counts.csv`](static/degree_instruction_counts.csv). SU2L/SU4L values are from the earlier disassembly analysis; M6 and A values are reconstructed from this executable's control flow. Terminal-suffix cells use the original scalar scatter path.

| Owner degree | M6.4d | SU2L | SU4L | SU2A | SU4A |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 4 | 6 |
| 1 | 8 | 10 | 12 | 9 | 13 |
| 2 | 16 | 21 | 20 | 17 | 20 |
| 3 | 24 | 30 | 28 | **22** | **25** |
| 4 | 32 | 37 | 35 | 30 | 29 |
| 5 | 40 | 46 | 44 | 35 | 36 |
| 6 | 48 | 53 | 52 | 43 | 43 |
| 7 | 56 | 62 | 60 | 48 | 48 |
| 8 | 64 | 69 | 62 | 56 | 52 |

Degree three is important: SU2A removes two dynamic instructions versus M6, while SU4A adds one. The SU4A full body saves instructions only when a row reaches four faces; it has almost no full-body coverage on Cavity3d, whose owner rows are overwhelmingly degree three.

## Matched timing campaign

AMD Ryzen 9 9950X, CPU 0, one thread, AVX2, no FMA. All six kernels ran from the same executable. Each process performed 8 warmups, then 7 measurements of 64 sweeps; validation/setup were outside the timed interval. Kernel order was rotated across the six mesh/numbering cases, no runs overlapped, and no PMU counters were collected.

Median ms/sweep ± sample SD:

| Mesh | Numbering | Scalar | M6.4d | SU2L | SU4L | SU2A | SU4A | SU2A / M6 | SU4A / M6 |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| MotorBike | Original | 1.6453 ± 0.0036 | 1.6424 ± 0.0020 | 1.6295 ± 0.0016 | 1.5744 ± 0.0420 | 1.6442 ± 0.0051 | 1.6663 ± 0.0539 | 0.9989 | 0.9857 |
| MotorBike | RCM | 1.5585 ± 0.0027 | 1.3924 ± 0.0009 | 1.4471 ± 0.0005 | 1.4356 ± 0.0029 | 1.3746 ± 0.0034 | 1.4930 ± 0.0024 | **1.0130** | 0.9327 |
| AHBody | Original | 15.2357 ± 0.0653 | 14.4344 ± 0.0095 | 15.1454 ± 0.0182 | 14.8144 ± 0.0279 | 14.4303 ± 0.0187 | 14.9867 ± 0.0135 | 1.0003 | 0.9631 |
| AHBody | RCM | 12.4985 ± 0.0289 | 12.5220 ± 0.0293 | 13.1159 ± 0.0211 | 13.0099 ± 0.0345 | 12.3479 ± 0.0192 | 12.6813 ± 0.0202 | **1.0141** | 0.9874 |
| Cavity3d | Original | 56.4398 ± 0.0407 | 57.6156 ± 0.0103 | 58.1237 ± 0.0097 | 57.7697 ± 0.0093 | 57.5714 ± 0.0173 | 57.7213 ± 0.0148 | 1.0008 | 0.9982 |
| Cavity3d | RCM | 31.1456 ± 0.0523 | 31.0727 ± 0.0188 | 31.6468 ± 0.0153 | 31.0755 ± 0.0104 | 30.5828 ± 0.0146 | 30.6131 ± 0.0129 | **1.0160** | **1.0150** |

The ratios are M6 median divided by the experimental median; a value above one means the experimental kernel is faster. The full 252 raw samples, min/max, CV, MAD, normalized ns/face, run logs and execution order are in [`timing/`](timing/timing_raw.csv). A joined timing/static table is [`timing_static_comparison.csv`](timing/timing_static_comparison.csv).

Median normalized time in ns/internal face:

| Mesh | Numbering | Scalar | M6.4d | SU2A | SU4A |
|---|---|---:|---:|---:|---:|
| MotorBike | Original | 1.561 | 1.558 | 1.560 | 1.581 |
| MotorBike | RCM | 1.479 | 1.321 | 1.304 | 1.417 |
| AHBody | Original | 1.773 | 1.680 | 1.679 | 1.744 |
| AHBody | RCM | 1.455 | 1.457 | 1.437 | 1.476 |
| Cavity3d | Original | 2.363 | 2.413 | 2.411 | 2.417 |
| Cavity3d | RCM | 1.304 | 1.301 | 1.281 | 1.282 |

## Static scatter estimates and interpretation

The generated instruction estimates include each main-row scatter path, row setup, full-loop control and tail dispatch. They are not retired PMU counts. They weight each degree path by the actual owner-degree histogram and use scalar scatter for the isolated Terminal suffix.

For the six measured cases, estimated scatter instructions per real face are:

| Mesh | Numbering | M6.4d | SU2A | SU4A | SU2A full-body face coverage | SU4A full-body face coverage |
|---|---|---:|---:|---:|---:|---:|
| MotorBike | Original | 8.000 | 7.585 | 8.223 | 83.2% | 48.8% |
| MotorBike | RCM | 8.000 | 7.571 | 8.252 | 82.3% | 38.0% |
| AHBody | Original | 8.000 | 7.560 | 8.193 | 82.3% | 48.9% |
| AHBody | RCM | 8.000 | 7.513 | 8.229 | 79.2% | 37.8% |
| Cavity3d | Original | 8.000 | 7.345 | 8.350 | 67.0% | 0.005% |
| Cavity3d | RCM | 8.000 | 7.345 | 8.350 | 67.0% | 0.000% |

SU2A reduces estimated scatter instructions per face by about 5.2–8.2% in these cases, but it does not reduce the estimated number of branch instructions per face below M6.4d: its row dispatch and chunk loop still cost branch instructions. Timing shows modest gains on RCM cases, while the Original cases are ties. This supports retaining SU2A as an experiment, not replacing M6.4d as the default.

SU4A's short-row dispatch dominates when owner degree is usually three. Its estimated scatter instruction count is 2.8–4.4% above M6.4d for these cases. The small Cavity3d RCM timing gain is not explained by fewer estimated scatter instructions, and without PMU or further measurements it should be treated as an isolated observation rather than evidence of a general advantage.

## Answers

1. **Unnecessary induction state:** yes. SU2A/SU4A use one scatter induction variable and one reusable destination-index GPR; no separate index/coefficient pointers are maintained.
2. **SU2A row-start spill:** yes, there is no per-row row-start stack save/restore. No stack accesses occur in either main row loop.
3. **Gather unchanged:** yes. The 24-instruction gather mnemonic sequence matches M6.4d in both new functions.
4. **Full-body instruction targets:** yes: 13 for two faces and 23 for four faces.
5. **Short tails:** SU2A's degree-three path is 22 instructions versus 24 for M6.4d. SU4A's degree-three tail is 25, so the four-wide version penalizes the common short row.
6. **Estimated instructions per face:** SU2A is below M6.4d for the measured degree distributions; SU4A is above it. These are model estimates, not retired instruction counts.
7. **Measured acceleration:** SU2A is faster by median on the three RCM cases and tied on the Original cases. SU4A does not show a consistent improvement.

No PMU data were collected, so this report makes no claims about branch-miss changes or the cause of timing differences. Keep M6.4d as the default; SU2A is the only new variant worth retaining for follow-up review.

## Reproducibility and artifacts

- Experiment settings: [`experiment_config.json`](experiment_config.json)
- AMD build identity: [`binary_identity.json`](binary_identity.json)
- Full disassembly: [`disassembly/full_binary.asm`](disassembly/full_binary.asm)
- Focused M6/L/A functions: [`disassembly/focused_functions.asm`](disassembly/focused_functions.asm)
- Per-degree counts for degrees 0–21: [`static/degree_instruction_counts.csv`](static/degree_instruction_counts.csv)
- Per-mesh dynamic estimates across all 29 numberings: [`static/static_mesh_estimates.csv`](static/static_mesh_estimates.csv)
- Raw timing samples: [`timing/timing_raw.csv`](timing/timing_raw.csv)
- Aggregated timing statistics: [`timing/timing_summary.csv`](timing/timing_summary.csv)
- Timing and static scatter comparison: [`timing/timing_static_comparison.csv`](timing/timing_static_comparison.csv)
- Reproduction command/script: [`run_timing.py`](run_timing.py)
- Build, validation and timing commands: [`commands.txt`](commands.txt)
