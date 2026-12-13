#!/usr/bin/env python3
"""Run numbering-specific correctness checks and GS sweeps on a host."""
from __future__ import annotations

import argparse
import csv
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import random
import statistics
import subprocess
import sys
import tempfile
import time

ROOT = Path(os.environ.get("DRIVAER_RENUM_ROOT", Path.home() / "drivaer-renumbering-m6-20261213"))
PROBE = Path.home() / "m62d-gs-kernel-20261211/bin/gs_probe"
SOURCE = Path.home() / "drivaer-m6-kernels-20261212/source-meshes/DrivAer_Fastback_S/polyMesh"
NUMBERINGS = ("RCM", "BFS-C", "BFS-D", "ODC")
KERNELS = {
    "OriginalGS": None,
    "M6.2d": "M6.2d",
    "M6.4d": "OptimizedMinimalReload4SingleIndexGprIsolatedTerminal",
}
SWEEPS, REPS, WARMUPS, CPU = 64, 7, 8, "0"


def sha(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def read_csv(path: Path) -> list[dict]:
    if not path.exists():
        return []
    with path.open(newline="") as f:
        return list(csv.DictReader(f))


def write_csv(path: Path, rows: list[dict]) -> None:
    if not rows:
        return
    temp = path.with_suffix(path.suffix + ".tmp")
    with temp.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]), extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)
        f.flush()
        os.fsync(f.fileno())
    temp.replace(path)


def env_for(kernel: str, validate_only: bool = False) -> dict[str, str]:
    env = os.environ.copy()
    env.update({"OMP_NUM_THREADS": "1", "OMP_DYNAMIC": "FALSE",
                "OMP_PROC_BIND": "close", "OMP_PLACES": "cores"})
    for key in ("MESH_GS_VALIDATE_ONLY", "MESH_GS_VARIANT", "MESH_PMU_CONTROL",
                "MESH_PMU_ACK", "MESH_PMU_KERNEL"):
        env.pop(key, None)
    selector = KERNELS[kernel]
    if selector:
        env["MESH_GS_VARIANT"] = selector
    if validate_only and selector:
        env["MESH_GS_VALIDATE_ONLY"] = "1"
    return env


def command(case: Path, sweeps: int, repetitions: int) -> list[str]:
    return ["taskset", "-c", CPU, str(PROBE), str(SOURCE), str(case / "polyMesh"),
            str(case / "cells.bin"), str(case / "faces.bin"), "1",
            str(sweeps), str(repetitions), "1024"]


def run_probe(cmd: list[str], env: dict[str, str], log: Path,
              timeout: int, original_only: bool = False) -> None:
    if not original_only:
        with log.open("w") as stream:
            subprocess.run(cmd, env=env, stdout=stream, stderr=subprocess.STDOUT,
                           timeout=timeout, check=True)
        return
    # OriginalGS falls through to the probe's opt-in control path. This no-op
    # responder acknowledges handshakes only; it starts no counter process.
    with tempfile.TemporaryDirectory(prefix="drivaer-renum-control-") as temp_dir:
        control, ack = Path(temp_dir) / "control", Path(temp_dir) / "ack"
        os.mkfifo(control)
        os.mkfifo(ack)
        responder = (
            "import sys\n"
            "with open(sys.argv[1], 'r') as source, open(sys.argv[2], 'w') as sink:\n"
            "    for message in source:\n"
            "        if message.strip() in ('enable', 'disable'):\n"
            "            sink.write('ack\\n'); sink.flush()\n"
        )
        server = subprocess.Popen([sys.executable, "-u", "-c", responder,
                                  str(control), str(ack)], stdout=subprocess.DEVNULL,
                                 stderr=subprocess.PIPE, text=True)
        active = env.copy()
        active["MESH_PMU_CONTROL"] = str(control)
        active["MESH_PMU_ACK"] = str(ack)
        try:
            with log.open("w") as stream:
                subprocess.run(cmd, env=active, stdout=stream, stderr=subprocess.STDOUT,
                               timeout=timeout, check=True)
            server.wait(timeout=10)
            if server.returncode:
                raise RuntimeError(f"no-op acknowledgement handler failed: {server.stderr.read()}")
        except Exception:
            server.kill()
            server.wait(timeout=5)
            raise


def timing_lines(log: Path, kernel: str) -> list[tuple[int, float, float]]:
    expected = KERNELS[kernel] or "OriginalGS"
    rows = []
    for line in log.read_text(errors="replace").splitlines():
        fields = line.split(",")
        if len(fields) >= 6 and fields[0] == "sample" and fields[1] == expected and fields[2] == "1":
            rows.append((int(fields[3]), float(fields[4]), float(fields[5])))
    return rows


def validation(host: str, numbering: str, kernel: str) -> dict:
    case = ROOT / "inputs/DrivAer_Fastback_S" / numbering
    raw = ROOT / "timing" / host / "raw" / numbering
    raw.mkdir(parents=True, exist_ok=True)
    log = raw / f"{kernel}.validation.log"
    if kernel == "OriginalGS":
        cmd = command(case, 1, 1)
        run_probe(cmd, env_for(kernel), log, 3600, original_only=True)
        if "validation," not in log.read_text(errors="replace"):
            raise RuntimeError(f"common solver correctness/cross-numbering validation missing: {log}")
        method = "OriginalGS common-solution, one/192 sweeps, residual, and mapped cross-numbering equivalence"
    else:
        cmd = command(case, 64, 7)
        run_probe(cmd, env_for(kernel, validate_only=True), log, 3600)
        text = log.read_text(errors="replace")
        marker = ("M6.2d_validation,bitwise_one_and_192_passed,degrees_0_to_4_and_large_odd_even_passed"
                  if kernel == "M6.2d" else
                  "single_index_gpr_isolated_terminal_validation,bitwise_one_and_192_passed")
        if marker not in text:
            raise RuntimeError(f"kernel correctness marker missing: {log}")
        if "validation," not in text:
            raise RuntimeError(f"mapped solution/residual validation missing: {log}")
        method = ("bitwise one/192 sweeps vs OriginalGS in same numbering; owner degrees 0-4 and large odd/even; "
                  "mapped cross-numbering equivalence" if kernel == "M6.2d" else
                  "bitwise one/192 sweeps vs OriginalGS in same numbering; isolated terminal path; "
                  "mapped cross-numbering equivalence")
    return {"host": host, "mesh": "DrivAer_Fastback_S", "numbering": numbering,
            "kernel": kernel, "result": "passed", "method": method, "raw_log": str(log)}


def run(host: str, phase: str) -> None:
    if not PROBE.is_file():
        raise FileNotFoundError(PROBE)
    manifest = json.loads((ROOT / "input_manifest.json").read_text())
    if manifest["source_topology_sha256"] != "2fcfbdb2e1b2858f94ea36c4cdbff4069e5d75ebaa01407bffdc7d767ae72269":
        raise RuntimeError("wrong DrivAer source topology")
    out = ROOT / "timing" / host
    raw = out / "raw"
    out.mkdir(parents=True, exist_ok=True)
    raw.mkdir(parents=True, exist_ok=True)
    validation_path, timing_path = out / "validation.csv", out / "timing_samples.csv"
    validations, samples = read_csv(validation_path), read_csv(timing_path)
    vdone = {(r["numbering"], r["kernel"]) for r in validations if r["result"] == "passed"}
    # Save the host and exact reused build identity before measurements.
    probe_sources = Path.home() / "m62d-gs-kernel-20261211/source/tools"
    cpuinfo = subprocess.check_output(["lscpu"], text=True)
    governor = Path("/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor")
    metadata = {
        "host": host, "cpu": CPU, "threads": 1,
        "source_mesh_used_by_probe": str(SOURCE),
        "source_mesh_content_sha256": {name: sha(SOURCE / name) for name in
                                       ("owner", "neighbour", "faces", "points", "boundary")},
        "compiler": subprocess.check_output(["c++", "--version"], text=True).splitlines()[0],
        "probe": str(PROBE), "probe_sha256": sha(PROBE),
        "probe_source_sha256": sha(probe_sources / "gs_probe.C"),
        "m62d_source_sha256": sha(probe_sources / "gs_m62d.H"),
        "m64d_source_sha256": sha(probe_sources / "gs_minimal_opt.H"),
        "build_flags": "reused validated GCC 15.2 probe; -O3 -std=c++17 -fopenmp; kernel target(avx2,no-fma)",
        "warmup_sweeps": WARMUPS, "measured_sweeps": SWEEPS, "repetitions": REPS,
        "measurement": "taskset CPU 0; 8 warmups then 7 samples of 64 sweeps; input/setup excluded; psi reset outside timed repetitions",
        "bprime_workspace": "allocated once per probe/numbering/kernel and reused across warmups and repetitions",
        "OriginalGS_path": "existing clean no-counter control path with no-op FIFO acknowledgements; no perf process",
        "governor": governor.read_text().strip() if governor.exists() else "unavailable",
        "lscpu": cpuinfo, "timing_only": True,
    }
    (out / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")
    jobs = [(num, kernel) for num in NUMBERINGS for kernel in KERNELS]
    if phase == "validate":
        for numbering, kernel in jobs:
            if (numbering, kernel) in vdone:
                continue
            row = validation(host, numbering, kernel)
            validations.append(row)
            write_csv(validation_path, validations)
            vdone.add((numbering, kernel))
            print(f"VALIDATED {host} {numbering}/{kernel}: passed", flush=True)
        return
    if any((num, kernel) not in vdone for num, kernel in jobs):
        raise RuntimeError("timing refused until all numbering/kernel validations pass")
    random.Random(0xD12C3 if host == "amdR16" else 0xD12C4).shuffle(jobs)
    execution = []
    for sequence, (numbering, kernel) in enumerate(jobs):
        case = ROOT / "inputs/DrivAer_Fastback_S" / numbering
        for path in (case / "cells.bin", case / "faces.bin", case / "polyMesh/owner",
                     case / "polyMesh/neighbour", case / "polyMesh/faces"):
            if not path.is_file():
                raise FileNotFoundError(path)
        log = raw / numbering / f"{kernel}.timing.log"
        log.parent.mkdir(parents=True, exist_ok=True)
        started = datetime.now(timezone.utc).isoformat()
        t0 = time.monotonic()
        run_probe(command(case, SWEEPS, REPS), env_for(kernel), log, 7200,
                  original_only=(kernel == "OriginalGS"))
        rows = timing_lines(log, kernel)
        if len(rows) != REPS:
            raise RuntimeError(f"expected {REPS} timing repetitions, received {len(rows)} for {numbering}/{kernel}; see {log}")
        elapsed = time.monotonic() - t0
        execution.append({"host": host, "sequence": sequence, "numbering": numbering,
                          "kernel": kernel, "started_utc": started,
                          "completed_utc": datetime.now(timezone.utc).isoformat()})
        write_csv(out / "execution_order.csv", execution)
        samples = [r for r in samples if not (r.get("numbering") == numbering and r["kernel"] == kernel)]
        for sample, ms, setup_ms in rows:
            samples.append({"host": host, "mesh": "DrivAer_Fastback_S", "numbering": numbering,
                            "kernel": kernel, "sample": sample, "ms_per_sweep": ms,
                            "setup_ms": setup_ms, "sweeps": SWEEPS, "warmups": WARMUPS,
                            "cpu": CPU, "validation": "passed", "wall_seconds": elapsed,
                            "raw_log": str(log)})
        write_csv(timing_path, samples)
        median = statistics.median(x[1] for x in rows)
        print(f"TIMED {host} {numbering}/{kernel}: median={median:.6f} ms/sweep; samples=" +
              ",".join(f"{x[1]:.6f}" for x in rows), flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("host", choices=("amdR16", "intelM2"))
    parser.add_argument("phase", choices=("validate", "time"))
    args = parser.parse_args()
    run(args.host, args.phase)


if __name__ == "__main__":
    main()
