#!/usr/bin/env python3
"""Run the matched timing-only SU2A/SU4A campaign on amdR16."""
import csv
import pathlib
import statistics
import subprocess
import sys

ROOT = pathlib.Path("/home/dmishura/m6d-amd-avx2-20261126")
BASE = ROOT / "experiments/gs-su-inner-20261129"
OUT = ROOT / "experiments/gs-su-assembly-20261129/timing"
BINARY = BASE / "gs_probe-su-asm-avx2"
CASES = BASE / "timing_cases.tsv"
FACE_COUNTS = {}
with (BASE / "static/static_scatter_estimates.csv").open() as f:
    for r in csv.DictReader(f):
        FACE_COUNTS[(r["mesh"], r["numbering"])] = int(r["internal_faces"])
KERNELS = [
    ("Scalar", None),
    ("M6.4d", "OptimizedMinimalReload4SingleIndexGprIsolatedTerminal"),
    ("SU2L", "M6.4d-SU2L"),
    ("SU4L", "M6.4d-SU4L"),
    ("SU2A", "M6.4d-SU2A"),
    ("SU4A", "M6.4d-SU4A"),
]

OUT.mkdir(parents=True, exist_ok=True)
raw = []
order = []
with CASES.open() as f:
    cases = [line.rstrip("\n").split("\t") for line in f if line.strip()]

for case_index, row in enumerate(cases):
    mesh, numbering, original, numbered, cells, faces = row
    rotated = KERNELS[case_index % len(KERNELS):] + KERNELS[:case_index % len(KERNELS)]
    for rank, (name, selector) in enumerate(rotated):
        env_args = ["env"]
        if selector is None:
            env_args.append("-u")
            env_args.append("MESH_GS_VARIANT")
        else:
            env_args.append(f"MESH_GS_VARIANT={selector}")
        cmd = ["taskset", "-c", "0", *env_args, str(BINARY), original,
               numbered, cells, faces, "1", "64", "7", "1024"]
        log_name = f"{mesh}_{numbering}_{name}.log"
        proc = subprocess.run(cmd, text=True, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT)
        (OUT / log_name).write_text(proc.stdout)
        if proc.returncode:
            print(f"FAILED {mesh}/{numbering}/{name} rc={proc.returncode}",
                  flush=True)
            print(proc.stdout[-4000:], flush=True)
            sys.exit(proc.returncode)
        measure_id = selector or "OriginalGS"
        samples = []
        for line in proc.stdout.splitlines():
            fields = line.split(",")
            if len(fields) >= 6 and fields[0] == "sample" and fields[1] == measure_id:
                samples.append(float(fields[4]))
        if len(samples) != 7:
            raise RuntimeError(f"expected 7 samples for {mesh}/{numbering}/{name}, got {len(samples)}")
        for i, value in enumerate(samples):
            face_count = FACE_COUNTS[(mesh, numbering)]
            raw.append((mesh, numbering, name, i, value, face_count,
                        value * 1.0e6 / face_count))
        order.append((mesh, numbering, name, rank, log_name))
        print(f"{mesh} {numbering} {name}: median={statistics.median(samples):.6f} ms",
              flush=True)

with (OUT / "timing_raw.csv").open("w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["mesh", "numbering", "kernel", "sample", "ms_per_sweep",
                "internal_faces", "ns_per_internal_face"])
    w.writerows(raw)
with (OUT / "timing_order.tsv").open("w", newline="") as f:
    w = csv.writer(f, delimiter="\t")
    w.writerow(["mesh", "numbering", "kernel", "order", "log"])
    w.writerows(order)

groups = {}
for mesh, numbering, kernel, sample, value, face_count, ns_face in raw:
    groups.setdefault((mesh, numbering, kernel), []).append(value)
summary = []
for key, values in groups.items():
    mesh, numbering, kernel = key
    median = statistics.median(values)
    sd = statistics.stdev(values)
    mad = statistics.median(abs(x - median) for x in values)
    summary.append({"mesh": mesh, "numbering": numbering, "kernel": kernel,
                    "n": len(values), "median_ms": median, "sd_ms": sd,
                    "min_ms": min(values), "max_ms": max(values),
                    "cv_percent": 100 * sd / statistics.mean(values),
                    "mad_ms": mad,
                    "internal_faces": FACE_COUNTS[(mesh, numbering)],
                    "median_ns_per_internal_face": median * 1.0e6 / FACE_COUNTS[(mesh, numbering)]})
with (OUT / "timing_summary.csv").open("w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(summary[0]))
    w.writeheader()
    w.writerows(summary)
print(f"complete: {len(cases)} cases x {len(KERNELS)} kernels x 7 samples = {len(raw)} samples")
