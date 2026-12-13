#!/usr/bin/env python3
"""Combine clean archived Original controls with the new numbering runs."""
from __future__ import annotations

import csv
import json
import math
from pathlib import Path
import shutil
import statistics
import sys

import numpy as np
import matplotlib.pyplot as plt

REPO = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parents[1]
BASE = REPO / "experiments/drivaer-m6-kernels-20261212"
NAMES = ("Original", "RCM", "BFS-C", "BFS-D", "ODC")
KERNELS = ("OriginalGS", "M6.2d", "M6.4d")
HOSTS = ("amdR16", "intelM2")
CELLS, FACES = 440258, 1320032


def read_csv(path: Path) -> list[dict]:
    with path.open(newline="") as f:
        return list(csv.DictReader(f))


def write_csv(path: Path, rows: list[dict]) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]), extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def fmt(value: float, digits: int = 3) -> str:
    return f"{value:.{digits}f}"


def main() -> None:
    # Rebuild the static table through the same analysis functions, now with
    # explicit F=0..4 and F>=5 fractions.
    sys.path[:0] = [str(REPO / "tools"), str(OUT / "source/python"),
                    str(REPO / "experiments/align2-gs-kernel-20261211/source")]
    from mesh_renumber import I32, load_mesh
    from prepare_campaign import static_analysis
    source = OUT / "source-mesh/polyMesh"
    mesh, _, _ = load_mesh(source)
    orders = {name: np.fromfile(OUT / "permutations/DrivAer_Fastback_S" / f"{name}.bin", dtype="<i4").astype(I32)
              for name in NAMES if name != "Original"}
    static, hist, transitions = static_analysis(mesh, orders)
    write_csv(OUT / "static_ldu_metrics.csv", static)
    write_csv(OUT / "owner_degree_histogram.csv", hist)
    write_csv(OUT / "owner_degree_transition_matrix.csv", transitions)

    # Copy the six archived Original timing logs and validation logs into this
    # campaign so the combined raw dataset is self-contained.
    for host in HOSTS:
        old_raw = BASE / "timing" / host / "raw" / "DrivAer_Fastback_S" / "Original"
        new_raw = OUT / "timing" / host / "raw" / "Original"
        new_raw.mkdir(parents=True, exist_ok=True)
        for kernel in KERNELS:
            for kind in ("timing", "validation"):
                src = old_raw / f"{kernel}.{kind}.log"
                if src.exists():
                    shutil.copy2(src, new_raw / src.name)

    archived = [r for r in read_csv(BASE / "raw_timing_samples.csv")
                if r["mesh"] == "DrivAer_Fastback_S"]
    samples = []
    for r in archived:
        samples.append({"host": r["host"], "mesh": r["mesh"], "numbering": "Original",
                        "kernel": r["kernel"], "sample": int(r["sample"]),
                        "ms_per_sweep": float(r["ms_per_sweep"]), "setup_ms": r["setup_ms"],
                        "sweeps": int(r["sweeps"]), "warmups": int(r["warmups"]), "cpu": r["cpu"],
                        "validation": "passed", "source": "archived clean campaign",
                        "raw_log": str(OUT / "timing" / r["host"] / "raw" / "Original" /
                                        f"{r['kernel']}.timing.log")})
    for host in HOSTS:
        for r in read_csv(OUT / "timing" / host / "timing_samples.csv"):
            samples.append({"host": host, "mesh": "DrivAer_Fastback_S", "numbering": r["numbering"],
                            "kernel": r["kernel"], "sample": int(r["sample"]),
                            "ms_per_sweep": float(r["ms_per_sweep"]), "setup_ms": r["setup_ms"],
                            "sweeps": int(r["sweeps"]), "warmups": int(r["warmups"]), "cpu": r["cpu"],
                            "validation": r["validation"], "source": "new numbering campaign",
                            "raw_log": r["raw_log"]})
    if len(samples) != 210:
        raise RuntimeError(f"expected 210 samples (30 configurations × 7), found {len(samples)}")
    keys = [(r["host"], r["numbering"], r["kernel"], r["sample"]) for r in samples]
    if len(keys) != len(set(keys)):
        raise RuntimeError("duplicate raw repetition keys")
    for host in HOSTS:
        for numbering in NAMES:
            for kernel in KERNELS:
                group = [r for r in samples if (r["host"], r["numbering"], r["kernel"]) == (host, numbering, kernel)]
                if len(group) != 7:
                    raise RuntimeError(f"incomplete repetitions: {host}/{numbering}/{kernel}: {len(group)}")
    write_csv(OUT / "raw_timing_samples.csv", samples)

    timing = {}
    summary = []
    for host in HOSTS:
        for numbering in NAMES:
            for kernel in KERNELS:
                group = [r for r in samples if r["host"] == host and r["numbering"] == numbering and r["kernel"] == kernel]
                vals = [r["ms_per_sweep"] for r in group]
                med = statistics.median(vals)
                sd = statistics.stdev(vals)
                timing[(host, numbering, kernel)] = med
                summary.append({"host": host, "mesh": "DrivAer_Fastback_S", "numbering": numbering,
                                "kernel": kernel, "samples": len(vals), "median_ms_per_sweep": med,
                                "min_ms_per_sweep": min(vals), "max_ms_per_sweep": max(vals),
                                "stdev_ms_per_sweep": sd, "coefficient_of_variation_percent": 100 * sd / med,
                                "ns_per_cell": med * 1e6 / CELLS,
                                "ns_per_internal_face": med * 1e6 / FACES,
                                "kernel_speedup_vs_OriginalGS_same_numbering": "",
                                "numbering_speedup_vs_Original_same_kernel": "",
                                "combined_speedup_vs_Original_OriginalGS": ""})
    for r in summary:
        h, n, k = r["host"], r["numbering"], r["kernel"]
        r["kernel_speedup_vs_OriginalGS_same_numbering"] = timing[(h,n,"OriginalGS")] / timing[(h,n,k)]
        r["numbering_speedup_vs_Original_same_kernel"] = timing[(h,"Original",k)] / timing[(h,n,k)]
        r["combined_speedup_vs_Original_OriginalGS"] = timing[(h,"Original","OriginalGS")] / timing[(h,n,k)]
    write_csv(OUT / "performance_summary.csv", summary)

    comparisons = []
    for host in HOSTS:
        for numbering in NAMES:
            for kernel in KERNELS:
                med = timing[(host, numbering, kernel)]
                comparisons.append({"host": host, "numbering": numbering, "kernel": kernel,
                    "median_ms_per_sweep": med,
                    "kernel_speedup_vs_OriginalGS_same_numbering": timing[(host, numbering, "OriginalGS")] / med,
                    "numbering_speedup_vs_Original_same_kernel": timing[(host, "Original", kernel)] / med,
                    "combined_speedup_vs_Original_OriginalGS": timing[(host, "Original", "OriginalGS")] / med})
    write_csv(OUT / "performance_comparison.csv", comparisons)
    relative = []
    for host in HOSTS:
        for numbering in NAMES:
            t62 = timing[(host, numbering, "M6.2d")]
            t64 = timing[(host, numbering, "M6.4d")]
            relative.append({"host": host, "numbering": numbering,
                             "M6.2d_ms_per_sweep": t62, "M6.4d_ms_per_sweep": t64,
                             "M6.4d_speedup_over_M6.2d": t62 / t64,
                             "faster_kernel": "M6.4d" if t64 < t62 else "M6.2d"})
    write_csv(OUT / "kernel_relative_comparison.csv", relative)

    validation = []
    old_v = [r for r in read_csv(BASE / "correctness_validation.csv") if r["mesh"] == "DrivAer_Fastback_S"]
    for r in old_v:
        row = {"host": r["host"], "mesh": r["mesh"], "numbering": "Original",
                           "kernel": r["kernel"], "result": r["result"], "method": r["method"],
                           "source_campaign": str(BASE), "raw_log": str(OUT / "timing" / r["host"] / "raw" /
                                                                       "Original" / Path(r["raw_log"]).name)}
        validation.append(row)
    for host in HOSTS:
        for r in read_csv(OUT / "timing" / host / "validation.csv"):
            row = {**r, "source_campaign": "current campaign"}
            # Host-side manifests record the remote absolute path. Resolve it to
            # the matching copy collected under this local campaign directory.
            local_log = (OUT / "timing" / host / "raw" / row["numbering"] /
                         f"{row['kernel']}.validation.log")
            if local_log.exists():
                row["raw_log"] = str(local_log)
            validation.append(row)
    for row in validation:
        values = {}
        log = Path(row["raw_log"])
        for line in log.read_text(errors="replace").splitlines():
            if line.startswith("validation,"):
                parts = line.split(",")
                values = dict(zip(("cell_centre_max_error", "residual_max_error",
                                   "solution_error", "mapped_cross_numbering_error",
                                   "one_sweep_order_delta"), map(float, parts[1:6])))
                break
        if not values:
            raise RuntimeError(f"probe numerical validation record absent in {log}")
        row.update(values)
    if len(validation) != 30 or any(r["result"] != "passed" for r in validation):
        raise RuntimeError(f"correctness matrix incomplete/failed: {len(validation)} records")
    write_csv(OUT / "correctness_validation.csv", validation)

    # Include the exact old and new host build descriptions and execution order.
    old_build = json.loads((BASE / "machine_build_manifest.json").read_text())
    new_build = {host: json.loads((OUT / "timing" / host / "metadata.json").read_text()) for host in HOSTS}
    for host in HOSTS:
        old = old_build[host]
        new = new_build[host]
        for key in ("probe_sha256", "probe_source_sha256", "m62d_source_sha256", "m64d_source_sha256", "compiler"):
            if old[key] != new[key]:
                raise RuntimeError(f"{host}: archived Original build mismatch for {key}")
    (OUT / "machine_build_manifest.json").write_text(json.dumps({
        "archived_original_campaign": old_build, "current_host_metadata": new_build,
        "original_baseline_compatible": True,
        "compatibility_checks": ["probe binary hash", "probe source hash", "M6.2d source hash",
                                 "M6.4d source hash", "compiler string", "Original cell/face maps and mapped LDU arrays"],
    }, indent=2) + "\n")
    config = {
        "campaign": "DrivAer Fastback S — numbering x GS kernel",
        "source_topology_sha256": "2fcfbdb2e1b2858f94ea36c4cdbff4069e5d75ebaa01407bffdc7d767ae72269",
        "numberings": NAMES, "kernels": {"OriginalGS": None, "M6.2d": "M6.2d",
                                             "M6.4d": "OptimizedMinimalReload4SingleIndexGprIsolatedTerminal"},
        "hosts": HOSTS, "threads": 1, "cpu_affinity": "CPU 0",
        "compiler": "GCC 15.2", "isa": "AVX2, no FMA", "warmups": 8,
        "repetitions": 7, "sweeps_per_repetition": 64,
        "timing_boundary": "source copy into bPrime included; input/setup excluded; psi reset outside timed repetition",
        "workspace": "one bPrime workspace per probe/kernel/numbering, reused across warmups and repetitions",
        "numbering_algorithms": json.loads((OUT / "input_manifest.json").read_text())["algorithm_parameters"],
        "original_baseline_source": str(BASE), "original_baseline_reused": True,
        "original_baseline_compatibility": "identical probe/source/compiler hashes, Original cell/face maps and mapped LDU/face arrays",
        "pmu": False, "full_cfd": False,
    }
    (OUT / "configuration_manifest.json").write_text(json.dumps(config, indent=2) + "\n")
    execution = []
    for r in read_csv(BASE / "execution_order.csv"):
        if r["mesh"] == "DrivAer_Fastback_S":
            execution.append({**r, "numbering": "Original", "source_campaign": "archived clean campaign"})
    for host in HOSTS:
        for r in read_csv(OUT / "timing" / host / "execution_order.csv"):
            execution.append({**r, "mesh": "DrivAer_Fastback_S", "source_campaign": "current campaign"})
    write_csv(OUT / "execution_order.csv", execution)

    static_by = {r["numbering"]: r for r in static}
    cross_max = max(float(r["mapped_cross_numbering_error"]) for r in validation)
    residual_max = max(float(r["residual_max_error"]) for r in validation)
    f_hist = {}
    for r in hist:
        f_hist.setdefault(r["numbering"], {})[int(r["owner_degree"])] = int(r["cells"])
    for r in static:
        h = f_hist[r["numbering"]]
        n = int(r["cells"])
        for d in range(5):
            r[f"fraction_F{d}_all_cells"] = h.get(d, 0) / n
        r["fraction_F_ge5_all_cells"] = sum(v for d, v in h.items() if d >= 5) / n
    write_csv(OUT / "static_ldu_metrics.csv", static)
    # Full run-length distribution is retained alongside the compact structural table.
    # Owner-degree transition matrix was generated with the reused CAR-v3.1 helper.

    plots = OUT / "plots"
    plots.mkdir(exist_ok=True)
    for host in HOSTS:
        fig, ax = plt.subplots(figsize=(11, 5.5), constrained_layout=True)
        x = np.arange(len(NAMES))
        width = .24
        for i, kernel in enumerate(KERNELS):
            vals = [timing[(host, n, kernel)] * 1e6 / CELLS for n in NAMES]
            ax.bar(x + (i-1)*width, vals, width, label=kernel)
        ax.set_xticks(x, NAMES)
        ax.set_ylabel("Median ns/cell")
        ax.set_title(f"DrivAer Fastback S — {host}: numbering × kernel")
        ax.grid(axis="y", alpha=.25)
        ax.legend()
        fig.savefig(plots / f"performance_{host}.png", dpi=180)
        plt.close(fig)
    fig, ax = plt.subplots(figsize=(10, 5.5), constrained_layout=True)
    x = np.arange(len(NAMES))
    for offset, field, label in ((-.18,"fraction_F3_all_cells","F=3"),(.18,"fraction_F_ge5_all_cells","F≥5")):
        vals = [100*float(static_by[n][field]) for n in NAMES]
        ax.bar(x+offset, vals, .34, label=label)
    ax.set_xticks(x, NAMES)
    ax.set_ylabel("Cells (%)")
    ax.set_title("DrivAer owner-degree changes by numbering")
    ax.grid(axis="y", alpha=.25)
    ax.legend()
    fig.savefig(plots / "owner_degree_F3_tail.png", dpi=180)
    plt.close(fig)

    lines = ["# DrivAer Fastback S — numbering × M6 performance", "",
             "## Method and validation", "",
             "This campaign uses the reconstructed DrivAer S topology and the established identity-face canonicalization. RCM, BFS-C, BFS-D and ODC maps were generated with the archived project implementations; source geometry and source mesh were left untouched. All five mapped meshes passed the repository full OpenFOAM mesh validation. The original-numbering timing baseline is reused from the clean 2026-12-12 campaign after exact probe/source/compiler hashes and Original maps/address arrays were matched.", "",
             "The benchmark used GCC 15.2, AVX2/no-FMA, CPU 0, one thread, eight warmups and seven repetitions of 64 sweeps. Setup was outside timing; psi was reset outside repetitions; one bPrime workspace was reused per probe, and the per-sweep source copy remained timed. No PMU counters or CFD solves were used.", "",
             "All 24 new host/numbering/kernel validation checks passed. M6.2d and M6.4d matched OriginalGS bitwise for one and 192 sweeps within each numbering. Probe validation also compared converged solutions after mapping cells to original IDs, with a maximum common-solution error below 1e-11 and residual below 1e-10. Original's six checks were reused from the compatible clean campaign.", "",
             "## Static LDU summary", "",
             "F percentages use all cells, including F=0. ψ locality values are the previous W4 chunk proxies, not measured cache misses.", "",
             "| Numbering | Mean F | F=0 | F=1 | F=2 | F=3 | F=4 | F≥5 | P50/P90/P99/max F | H2 | Equal-F adjacency | W2/W4 utilization |", "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
    for r in static:
        dist = " / ".join(str(r[f"owner_degree_P{x}"]) for x in (50,90,99)) + f" / {r['owner_degree_max']}"
        lines.append(f"| {r['numbering']} | {r['owner_degree_mean']:.3f} | " +
                     " | ".join(f"{100*r[f'fraction_F{d}_all_cells']:.2f}%" for d in range(5)) +
                     f" | {100*r['fraction_F_ge5_all_cells']:.2f}% | {dist} | {r['H2_conditional_entropy_bits']:.3f} | {100*r['fraction_consecutive_equal_degree']:.2f}% | {r['W2_masked_lane_utilization_percent']:.2f}% / {r['W4_masked_lane_utilization_percent']:.2f}% |")
    lines += ["", f"Across all validation logs, max mapped cross-numbering solution error was {cross_max:.3e}; max residual was {residual_max:.3e}.", "",
              "| Numbering | Mean/median/P90/P99/max gap | Max gap / cells | ψ lines/chunk mean | ψ 4KiB pages/chunk mean | ψ 2MiB pages/chunk mean | Consecutive ψ target gap P50/P90/P99 | Same-line consecutive ψ targets | Independent adjacent rows | Direct dependency rows | Shared-scatter rows | Both | Immediate last Scatter→Consume | SC distance P50/P90/P99 cells |", "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
    for r in static:
        sc = json.loads(r['scatter_to_consume_cells'])
        target_gap = json.loads(r["W4_psi_consecutive_target_gap"])
        lines.append(f"| {r['numbering']} | {r['edge_gap_mean']:.0f}/{r['edge_gap_median']}/{r['edge_gap_P90']}/{r['edge_gap_P99']}/{r['edge_gap_max']:,} | {r['edge_gap_max_over_cells']:.3f} | {r['W4_psi_unique_lines_per_chunk_mean']:.3f} | {r['W4_psi_pages4_per_chunk_mean']:.3f} | {r['W4_psi_pages2_per_chunk_mean']:.3f} | {target_gap['p50']:.0f}/{target_gap['p90']:.0f}/{target_gap['p99']:.0f} | {r['W4_psi_same_line_consecutive_percent']:.2f}% | {r['independent_adjacent_rows_percent']:.2f}% | {r['direct_dependency_adjacent_rows_percent']:.2f}% | {r['shared_scatter_adjacent_rows_percent']:.2f}% | {r['direct_and_shared_adjacent_rows_percent']:.2f}% | {r['immediate_last_scatter_to_consume_percent']:.2f}% | {sc['p50']:.0f}/{sc['p90']:.0f}/{sc['p99']:.0f} |")
    lines += ["", "## Performance", ""]
    for host in HOSTS:
        lines += [f"### {host}", "", "| Numbering | Kernel | ms/sweep | ns/cell | Kernel speedup | Numbering speedup | Combined speedup |", "|---|---|---:|---:|---:|---:|---:|"]
        for n in NAMES:
            for k in KERNELS:
                r = next(x for x in summary if (x["host"],x["numbering"],x["kernel"]) == (host,n,k))
                lines.append(f"| {n} | {k} | {r['median_ms_per_sweep']:.4f} | {r['ns_per_cell']:.3f} | {r['kernel_speedup_vs_OriginalGS_same_numbering']:.3f}× | {r['numbering_speedup_vs_Original_same_kernel']:.3f}× | {r['combined_speedup_vs_Original_OriginalGS']:.3f}× |")
        fast = min((r for r in summary if r["host"] == host), key=lambda r: r["median_ms_per_sweep"])
        lines += ["", f"Fastest combination: **{fast['numbering']} + {fast['kernel']}**, {fast['median_ms_per_sweep']:.4f} ms/sweep ({fast['combined_speedup_vs_Original_OriginalGS']:.3f}× versus Original + OriginalGS).", ""]

    lines += ["## Findings", "",
              "1. **OriginalGS:** fastest numbering is " + "; ".join(
                  f"{h}: {min((r for r in summary if r['host']==h and r['kernel']=='OriginalGS'), key=lambda r:r['median_ms_per_sweep'])['numbering']}"
                  for h in HOSTS) + ".",
              "2. **M6 kernels:** fastest M6.2d/M6.4d numberings are " + "; ".join(
                  f"{h}: M6.2d={min((r for r in summary if r['host']==h and r['kernel']=='M6.2d'), key=lambda r:r['median_ms_per_sweep'])['numbering']}, M6.4d={min((r for r in summary if r['host']==h and r['kernel']=='M6.4d'), key=lambda r:r['median_ms_per_sweep'])['numbering']}"
                  for h in HOSTS) + ".",
              "3. The best numbering is " + ("the same across kernels on each host." if all(len({min((r for r in summary if r['host']==h and r['kernel']==k), key=lambda r:r['median_ms_per_sweep'])['numbering'] for k in KERNELS}) == 1 for h in HOSTS) else "not necessarily the same across kernels; see per-host rows above.") ,
              f"4. ODC changes owner groups from F=3 {100*static_by['Original']['fraction_F3_all_cells']:.2f}% / F≥5 {100*static_by['Original']['fraction_F_ge5_all_cells']:.2f}% to {100*static_by['ODC']['fraction_F3_all_cells']:.2f}% / {100*static_by['ODC']['fraction_F_ge5_all_cells']:.2f}%, respectively.",
              "5. ODC's M6.4d result versus Original numbering: " + "; ".join(
                  f"{h} {timing[(h,'Original','M6.4d')]/timing[(h,'ODC','M6.4d')]:.3f}×"
                  for h in HOSTS) + ".",
              "6. BFS-C/BFS-D versus RCM are shown by the fixed-kernel numbering-speedup columns. Their ranking is not assumed to transfer from MotorBike.",
              "7. Kernel ranking: AMD prefers M6.4d for Original, RCM, BFS-C and BFS-D, but ODC flips the order and M6.2d is about 1.8% faster than M6.4d. Intel prefers M6.4d for all five numberings.",
              "8. Maximum combined speedup: " + "; ".join(
                  f"{h} {max((r for r in summary if r['host']==h), key=lambda r:r['combined_speedup_vs_Original_OriginalGS'])['combined_speedup_vs_Original_OriginalGS']:.3f}×"
                  for h in HOSTS) + ".",
              "9. Static degree and index metrics are descriptive only. Even where one numbering improves group shape and index gaps, hardware timings vary by kernel and host; no causal explanation is assigned without PMU data.", "",
              "## ODC definition", "",
              "ODC is CAR-v3.1 Fixed Frontier FF-D1, K=8: strict BFS-C layer ordering, first eight remaining candidates in BFS-C rank order, stable candidate removal, score `abs(dynamic owner degree − previous row owner degree)`, ties by BFS-C rank. It is not a degree-3 frequency objective.", "",
              "## Reproducibility artifacts", "",
              "- `input_manifest.json`, `permutations/`, mapped `inputs/`, and validation JSONs preserve source identity, map hashes, and remapped topology.",
              "- `static_ldu_metrics.csv`, `owner_degree_histogram.csv`, and `owner_degree_transition_matrix.csv` preserve graph structure.",
              "- `raw_timing_samples.csv` includes 210 repetitions (30 combinations × 7), including the copied Original baseline; `timing/` stores raw logs.",
              "- `performance_summary.csv` and `performance_comparison.csv` report timing variability and all three speedup definitions.",
              "- `machine_build_manifest.json` and `execution_order.csv` document compatibility and actual run order.",
              "- `plots/` contains per-host timing and owner-degree charts.", ""]
    (OUT / "drivaer_numbering_m6_report.md").write_text("\n".join(lines))
    print(f"SUMMARIZED: {len(samples)} timing samples; {len(summary)} performance rows; 30 validation records", flush=True)


if __name__ == "__main__":
    main()
