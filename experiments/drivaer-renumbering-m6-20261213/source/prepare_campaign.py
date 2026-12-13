#!/usr/bin/env python3
"""Prepare DrivAer numberings, mapped inputs, and matched static metrics."""
from __future__ import annotations

import csv
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

import numpy as np

REPO = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parents[1]
BASE_CAMPAIGN = REPO / "experiments/drivaer-m6-kernels-20261212"
SOURCE = Path("/home/dmishura/OpenFOAM/OpenFOAM-13/rundir/Drivaer_1797092198/constant/polyMesh")
EXPECTED = {
    "cells": 440258,
    "internal_faces": 1320032,
    "faces": 1378989,
    "points": 501346,
    "topology_sha256": "2fcfbdb2e1b2858f94ea36c4cdbff4069e5d75ebaa01407bffdc7d767ae72269",
}
NUMBERINGS = ("Original", "RCM", "BFS-C", "BFS-D", "ODC")

sys.path[:0] = [str(REPO / "tools"), str(BASE_CAMPAIGN / "source/python"),
                str(REPO / "experiments/align2-gs-kernel-20261211/source")]
from mesh_renumber import (I32, inverse, load_mesh, read_arrays, remap,
                           remap_faces, rcm, write_arrays, write_numbered_experiment)
from cache_traversal import PROFILES, build_order
import analyze_gs_numberings as gn
import analyze_gs_dependencies as gd
from car_v3_1_owner_degree_analyze import sequence_metrics
from prepare_inputs_host import network_metrics


def sha(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def sha_array(values: np.ndarray) -> str:
    return hashlib.sha256(np.asarray(values, dtype="<i4").tobytes()).hexdigest()


def write_csv(path: Path, rows: list[dict]) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]), extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def quantiles(values: np.ndarray) -> dict:
    return gn.quantiles(np.asarray(values))


def prepare_minimal_source() -> Path:
    target = OUT / "source-mesh/polyMesh"
    target.mkdir(parents=True, exist_ok=True)
    for name in ("owner", "neighbour", "faces", "points", "boundary"):
        shutil.copyfile(SOURCE / name, target / name)
    return target


def graph_file(n: int, owner: np.ndarray, upper: np.ndarray, path: Path) -> None:
    # The CAR generator needs only n, m and an undirected endpoint list.
    with path.open("wb") as f:
        np.asarray((n, owner.size), dtype="<i4").tofile(f)
        np.asarray(owner, dtype="<i4").tofile(f)
        np.asarray(upper, dtype="<i4").tofile(f)


def generate_orders(mesh, owner: np.ndarray, upper: np.ndarray) -> tuple[dict, dict]:
    n, m = mesh.n_cells, mesh.n_internal_faces
    backend = OUT / "bin/cache_traversal_backend"
    odc_bin = OUT / "bin/car_v3_1_order"
    backend.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(["c++", "-O3", "-std=c++17", "-Wall", "-Wextra", "-Wpedantic",
                    str(REPO / "tools/cache_traversal_backend.C"), "-o", str(backend)], check=True)
    subprocess.run(["c++", "-O3", "-march=native", "-std=c++20", "-Wall", "-Wextra", "-Wpedantic",
                    str(REPO / "tools/owner_degree_alignment_order.C"), "-o", str(odc_bin)], check=True)
    base_edges_a = np.minimum(owner, upper).astype(I32, copy=False)
    base_edges_b = np.maximum(owner, upper).astype(I32, copy=False)
    # cache-traversal's existing breadth profile: seed 42, peripheral root,
    # scan=1, recent=128, degree then cell-ID neighbour order, forward/reverse.
    profile = dict(PROFILES["breadth"])
    common = dict(backend=backend, weights=profile["weights"], scan=profile["scan"],
                  recent=128, seed=42, root=profile["root"], audit_every=0,
                  neighbour_order="degree")
    bfs_c, bfs_c_stats = build_order(n, base_edges_a, base_edges_b, reverse=False, **common)
    bfs_d, bfs_d_stats = build_order(n, base_edges_a, base_edges_b, reverse=True, **common)
    graph = OUT / "inputs/DrivAer_Fastback_S.graph.bin"
    graph.parent.mkdir(parents=True, exist_ok=True)
    graph_file(n, base_edges_a, base_edges_b, graph)
    odc_dir = OUT / "permutations/DrivAer_Fastback_S"
    odc_dir.mkdir(parents=True, exist_ok=True)
    off_path = odc_dir / "BFS-C-FF-OFF.bin"
    levels_path = odc_dir / "BFS-C-levels.bin"
    command = [str(odc_bin), str(graph), "VERIFY-K1", "1", "FF", str(off_path), "",
               str(levels_path), "1"]
    subprocess.run(command, check=True, capture_output=True, text=True)
    ff_off = np.fromfile(off_path, dtype="<i4")
    if not np.array_equal(ff_off, bfs_c):
        raise RuntimeError("Fixed Frontier unscored order is not the established BFS-C order")
    odc_path = odc_dir / "ODC-K8.bin"
    odc_result = subprocess.run([str(odc_bin), str(graph), "ODC", "8", "FF",
                                 str(odc_path), "", str(levels_path), "1"],
                                check=True, capture_output=True, text=True)
    odc = np.fromfile(odc_path, dtype="<i4")
    levels = np.fromfile(levels_path, dtype="<i4")
    if np.any(np.diff(levels[bfs_c]) < 0) or np.any(np.diff(levels[odc]) < 0):
        raise RuntimeError("BFS layer order validation failed")
    if not np.array_equal(bfs_d, bfs_c[::-1]):
        raise RuntimeError("BFS-D is not the established reverse BFS-C order")
    meta = {
        "RCM": {"implementation": "mesh_renumber.rcm", "root_policy": "ascending degree, then cell ID",
                "neighbour_order": "ascending degree, then cell ID", "reverse_component_BFS": True},
        "BFS-C": {"implementation": "cache_traversal.build_order", "profile": "breadth",
                  "seed": 42, "root": "peripheral", "scan": 1, "recent_rows": 128,
                  "weights": list(profile["weights"]), "neighbour_order": "degree then cell ID",
                  "reverse": False, "generator_sha256": sha(backend),
                  "generator_stats": bfs_c_stats},
        "BFS-D": {"implementation": "cache_traversal.build_order", "profile": "breadth",
                  "seed": 42, "root": "peripheral", "scan": 1, "recent_rows": 128,
                  "weights": list(profile["weights"]), "neighbour_order": "degree then cell ID",
                  "reverse": True, "generator_sha256": sha(backend),
                  "generator_stats": bfs_d_stats, "exact_reverse_of_BFS_C": True},
        "ODC": {"implementation": "CAR-v3.1 Fixed Frontier FF-D1", "mode": "ODC",
                "candidate_budget": 8, "score": "minimize abs(dynamic owner degree - previous row owner degree)",
                "frontier": "strict BFS-C layer; first eight remaining cells in BFS-C rank order",
                "tie_break": "BFS-C rank", "root_seed": 42, "neighbour_order": "degree then cell ID",
                "generator_source_sha256": sha(REPO / "tools/owner_degree_alignment_order.C"),
                "generator_binary_sha256": sha(odc_bin), "generation_log": odc_result.stderr.strip(),
                "exact_FF_OFF_BFS_C": True},
    }
    return {"RCM": rcm(mesh), "BFS-C": bfs_c, "BFS-D": bfs_d, "ODC": odc}, meta


def make_inputs(source: Path, mesh, offsets: np.ndarray, vertices: np.ndarray,
                orders: dict[str, np.ndarray], metadata: dict) -> dict:
    records = {}
    for label in NUMBERINGS:
        order = np.arange(mesh.n_cells, dtype=I32) if label == "Original" else np.asarray(orders[label], dtype=I32)
        rank = inverse(order, mesh.n_cells)
        if order.shape != (mesh.n_cells,) or np.unique(order).size != mesh.n_cells:
            raise RuntimeError(f"{label}: invalid cell bijection")
        owner, upper, face_order, flipped = remap(mesh, rank, False)
        m = mesh.n_internal_faces
        if (len(face_order) != mesh.n_faces or not np.array_equal(np.sort(face_order), np.arange(mesh.n_faces, dtype=I32))
                or not np.array_equal(face_order[m:], np.arange(m, mesh.n_faces, dtype=I32))
                or np.any(flipped[m:]) or np.any(owner[:m] >= upper)):
            raise RuntimeError(f"{label}: invalid mapped faces or LDU orientation")
        new_dir = OUT / "inputs/DrivAer_Fastback_S" / label
        if new_dir.exists():
            shutil.rmtree(new_dir)
        write_numbered_experiment(source, new_dir, mesh, offsets, vertices,
                                  "original" if label == "Original" else "existing", order, object())
        case = new_dir
        order.astype("<i4", copy=False).tofile(case / "cells.bin")
        np.asarray(face_order[:m], dtype="<i4").tofile(case / "faces.bin")
        # Check that all mapped undirected edges equal the source graph under rank.
        actual = np.column_stack((owner[:m], upper[:m]))
        old_face = face_order[:m]
        expected_pairs = np.sort(np.column_stack((rank[np.asarray(mesh.owner)[old_face]],
                                                   rank[np.asarray(mesh.neighbour)[old_face]])), axis=1)
        if not np.array_equal(expected_pairs, actual):
            raise RuntimeError(f"{label}: mapped connectivity changed")
        full_validation = json.loads((case / "validation.json").read_text())
        if not full_validation.get("valid"):
            raise RuntimeError(f"{label}: full mesh validation failed")
        perm_path = OUT / "permutations/DrivAer_Fastback_S" / f"{label}.bin"
        perm_path.parent.mkdir(parents=True, exist_ok=True)
        order.astype("<i4", copy=False).tofile(perm_path)
        entry = {
            "numbering": label, "algorithm": "identity" if label == "Original" else metadata[label]["implementation"],
            "permutation_sha256": sha_array(order), "permutation_file_sha256": sha(perm_path),
            "cell_map_sha256": sha(case / "cells.bin"), "face_map_sha256": sha(case / "faces.bin"),
            "owner_sha256": sha(case / "polyMesh/owner"), "neighbour_sha256": sha(case / "polyMesh/neighbour"),
            "faces_sha256": sha(case / "polyMesh/faces"), "bijection": True,
            "undirected_connectivity_preserved": True, "full_mesh_validation": full_validation,
            "algorithm_parameters": metadata.get(label, {"cell_map": "identity"}),
        }
        (case / "input_manifest.json").write_text(json.dumps(entry, indent=2) + "\n")
        records[label] = entry
    return records


def static_analysis(mesh, orders: dict[str, np.ndarray]) -> tuple[list[dict], list[dict], list[dict]]:
    n, m = mesh.n_cells, mesh.n_internal_faces
    rows, histrows, transitionrows = [], [], []
    for label in NUMBERINGS:
        order = np.arange(n, dtype=I32) if label == "Original" else np.asarray(orders[label], dtype=I32)
        rank = inverse(order, n)
        owner, upper, _, _ = remap(mesh, rank, False)
        owner = np.asarray(owner[:m], dtype=np.int32)
        upper = np.asarray(upper[:m], dtype=np.int32)
        degree = np.bincount(owner, minlength=n).astype(np.int32)
        if int(degree.sum()) != m or np.any(owner >= upper):
            raise RuntimeError(f"{label}: owner degree/orientation check failed")
        base = network_metrics(owner, upper, n, m)
        runhist, transitions, ac, alternating, sequence = sequence_metrics(degree)
        for d, c in zip(*np.unique(degree, return_counts=True)):
            histrows.append({"numbering": label, "owner_degree": int(d), "cells": int(c), "fraction_all_cells": float(c/n)})
        for (a, b), c in transitions.items():
            transitionrows.append({"numbering": label, "from_degree": a, "to_degree": b, "count": c})
        graph, _ = gn.graph_metrics(n, owner, upper)
        starts = np.empty(n + 1, dtype=np.int64)
        starts[0] = 0
        np.cumsum(degree, dtype=np.int64, out=starts[1:])
        locality = gn.chunk_locality(starts, upper, 4, n)
        lines, p4, p2, maxdist, pairmean, consecutive, chunkhist, same, nextpairs, one, align = locality
        pair = gd._pair_analysis(starts, upper, n, gd.MAX_D)
        cats = pair[-2]
        direct = pair[5]
        shared_count = pair[6]
        short = gd._short_dependencies(starts, upper, n)
        first_cell, last_cell, first_ops, last_ops, first_access, last_access, gap_cells, gap_scatter, gap_access, immediate, nupdated, nnever = short
        gaps = upper.astype(np.int64) - owner.astype(np.int64)
        row = {
            "numbering": label, "cells": n, "internal_faces": m, "faces": mesh.n_faces,
            **base,
            **{f"fraction_F{d}_all_cells": float(np.mean(degree == d)) for d in range(5)},
            "fraction_F_ge5_all_cells": float(np.mean(degree >= 5)),
            "owner_degree_P50": int(np.quantile(degree, .50, method="higher")),
            "owner_degree_P90": int(np.quantile(degree, .90, method="higher")),
            "owner_degree_P99": int(np.quantile(degree, .99, method="higher")),
            "owner_degree_max": int(degree.max(initial=0)),
            "owner_degree_equal_run_mean": sequence["owner_run_mean"],
            "owner_degree_equal_run_P50": sequence["owner_run_p50"],
            "owner_degree_equal_run_P99": sequence["owner_run_p99"],
            "owner_degree_equal_run_max": sequence["owner_run_max"],
            "owner_degree_H2_conditional_bits": sequence["owner_entropy_cond_lag2"],
            "edge_gap_mean": float(gaps.mean()), "edge_gap_median": int(np.quantile(gaps, .5, method="higher")),
            "edge_gap_P90": int(np.quantile(gaps, .90, method="higher")),
            "edge_gap_P99": int(np.quantile(gaps, .99, method="higher")),
            "edge_gap_max": int(gaps.max(initial=0)),
            "edge_gap_max_over_cells": float(gaps.max(initial=0) / n),
            "W4_psi_unique_cache_lines_per_chunk": json.dumps(quantiles(lines), sort_keys=True),
            "W4_psi_4KiB_pages_per_chunk": json.dumps(quantiles(p4), sort_keys=True),
            "W4_psi_2MiB_pages_per_chunk": json.dumps(quantiles(p2), sort_keys=True),
            "W4_psi_consecutive_target_gap": json.dumps(quantiles(consecutive), sort_keys=True),
            "W4_psi_same_line_consecutive_percent": float(100 * same / max(1, len(consecutive))),
            "independent_adjacent_rows_percent": float(100 * cats[0] / max(1, n-1)),
            "direct_dependency_adjacent_rows_percent": float(100 * np.mean(direct)) if direct.size else 0.0,
            "shared_scatter_adjacent_rows_percent": float(100 * np.mean(shared_count > 0)) if shared_count.size else 0.0,
            "direct_and_shared_adjacent_rows_percent": float(100 * cats[3] / max(1, n-1)),
            "immediate_last_scatter_to_consume_percent": float(100 * np.mean(immediate == 0)) if immediate.size else 0.0,
            "scatter_to_consume_cells": json.dumps(gd.qstats(last_cell), sort_keys=True),
            "scatter_to_consume_accesses": json.dumps(gd.qstats(last_access), sort_keys=True),
            "updated_destination_cells": int(nupdated), "never_updated_cells": int(nnever),
            "edge_distance_summary": json.dumps(graph["edge_distance"], sort_keys=True),
            "W4_psi_next_target_gap_pairs": int(len(consecutive)),
            "W4_psi_unique_lines_per_chunk_mean": float(np.mean(lines)) if len(lines) else 0.0,
            "W4_psi_pages4_per_chunk_mean": float(np.mean(p4)) if len(p4) else 0.0,
            "W4_psi_pages2_per_chunk_mean": float(np.mean(p2)) if len(p2) else 0.0,
            "W4_psi_max_target_gap_per_chunk_mean": float(np.mean(maxdist)) if len(maxdist) else 0.0,
        }
        rows.append(row)
    return rows, histrows, transitionrows


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    source = prepare_minimal_source()
    mesh, offsets, vertices = load_mesh(source)
    if (mesh.n_cells, mesh.n_internal_faces, mesh.n_faces, mesh.n_points,
            mesh.topology_checksum()) != (EXPECTED["cells"], EXPECTED["internal_faces"],
                                           EXPECTED["faces"], EXPECTED["points"],
                                           EXPECTED["topology_sha256"]):
        raise RuntimeError("source DrivAer identity mismatch")
    base_case = BASE_CAMPAIGN / "inputs/DrivAer_Fastback_S/Original"
    raw_owner = np.asarray(mesh.internal_owner, dtype=np.int32)
    raw_neigh = np.asarray(mesh.neighbour, dtype=np.int32)
    orders, metadata = generate_orders(mesh, raw_owner, raw_neigh)
    records = make_inputs(source, mesh, offsets, vertices, orders, metadata)
    # The campaign's Original benchmark inputs must be byte-identical to the
    # previous clean identity-canonicalized DrivAer input.
    for rel in ("cells.bin", "faces.bin"):
        if sha(OUT / "inputs/DrivAer_Fastback_S/Original" / rel) != sha(base_case / rel):
            raise RuntimeError(f"Original input differs from archived clean campaign: {rel}")
    for rel, classes, lists in (("owner", {"labelList"}, 1),
                                ("neighbour", {"labelList"}, 1),
                                ("faces", {"faceCompactList"}, 2)):
        old_arrays = read_arrays(base_case / "polyMesh" / rel, classes, lists)[1]
        new_arrays = read_arrays(OUT / "inputs/DrivAer_Fastback_S/Original/polyMesh" / rel,
                                 classes, lists)[1]
        if any(not np.array_equal(a, b) for a, b in zip(old_arrays, new_arrays)):
            raise RuntimeError(f"Original mapped arrays differ from archived campaign: {rel}")
    static, histogram, transitions = static_analysis(mesh, orders)
    write_csv(OUT / "static_ldu_metrics.csv", static)
    write_csv(OUT / "owner_degree_histogram.csv", histogram)
    write_csv(OUT / "owner_degree_transition_matrix.csv", transitions)
    manifest = {
        "campaign": "DrivAer Fastback S — numbering × M6.2d/M6.4d",
        "source_mesh": str(SOURCE), "campaign_mesh_copy": str(source), "source_topology_sha256": mesh.topology_checksum(),
        "cells": mesh.n_cells, "internal_faces": mesh.n_internal_faces, "faces": mesh.n_faces,
        "points": mesh.n_points, "face_procedure": "mesh_renumber.remap(old_to_new, False); face geometry and boundary face order preserved",
        "numberings": records, "algorithm_parameters": metadata,
        "static_metric_definitions": {
            "owner_group_and_dependency_metrics": "reuse analyze_drivaer.py definitions and helpers",
            "psi_locality": "reuse analyze_gs_numberings.chunk_locality W=4; page/cache line divisors from prior report",
            "no_hardware_cache_claim": True,
        },
        "baseline_reuse": "Original timings and correctness reused only after the regenerated Original maps were byte-hash compared with prior clean campaign inputs and exact build compatibility was confirmed",
        "bprime_workspace_per_test": 1,
    }
    (OUT / "input_manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print("PREPARED: 5 numberings; connectivity and full mesh validations passed; static metrics written", flush=True)


if __name__ == "__main__":
    main()
