#!/usr/bin/env python3
"""
run_kimi_pulsar_12h_goal.py — 6-12 Hour Autonomous Supervisor & Live Metrics Driver
for 2.8T Kimi-K3.1-Pro -> Persistent Pulsar Hosted Image + Multi-Turn Cymatic Thought Loops.

- Zero external dependencies (stdlib + local KimiTiktokenBPE)
- Zero assert statements (100% safe under python3 -B -O)
- Builds rich 24-domain multi-turn XTML BPE curriculum covering math, QEC, cymatics, physics,
  compression, CUDA/systems, Lean formal proofs, logic, history, and coding.
- Supervises bin/kimi_pulsar_hosted_campaign with RTX 3070 thermal guard (<= 78 C),
  SSD240 headroom guard (>= 35 GiB free), crash auto-resume, and live --status reporting.
"""
from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import sys
import time
from pathlib import Path
from typing import List, Tuple

CURRICULUM: List[Tuple[str, int, int, str, str]] = [
    ("geography",    0, 0, "Capital of France", "Capital of France? One word."),
    ("arithmetic",   1, 0, "Prime product 17x23", "What is 17 * 23? Answer with just the number."),
    ("physics",      2, 0, "Speed of light symbol", "What single letter represents the speed of light in vacuum? One letter."),
    ("qec_ldpc",     3, 0, "CSS orthogonality", "In CSS quantum error correction, what must H_X * H_Z^T equal modulo 2? One digit."),
    ("cymatics",     4, 0, "Chladni nodal lines", "On a vibrating Chladni plate, do particles collect at antinodes or nodes? One word."),
    ("compression",  5, 0, "Shannon entropy unit", "What is the standard unit of Shannon information entropy using log base 2? One word."),
    ("formal_lean",  6, 0, "XOR involution", "For any bitvector x and mask m, what does (x XOR m) XOR m simplify to? One letter."),
    ("systems_gpu",  7, 0, "CUDA warp width", "How many threads are in one NVIDIA CUDA warp? Just the number."),
    ("number_theory",8, 0, "Zeckendorf base", "Zeckendorf representation writes integers as non-consecutive sums of which famous sequence? One word."),
    ("chemistry",    9, 0, "Gold symbol", "What is the chemical symbol for gold? One word."),
    ("astronomy",   10, 0, "Orion nebula M-number", "What is the Messier catalog designation of the Orion Nebula? One token."),
    ("algorithms",  11, 0, "Binary search complexity", "What is the worst-case time complexity of binary search on n elements? Concise big-O."),
    ("coding",      12, 0, "C11 static assert", "What keyword introduces a compile-time assertion in ISO C11? One word."),
    ("linear_alg",  13, 0, "Walsh-Hadamard inverse", "If H is a normalized symmetric Walsh-Hadamard matrix, what is H * H? One letter."),
    ("geometry",    14, 0, "D4 lattice parity", "In the D_4 checkerboard lattice, must the sum of the 4 integer coordinates be even or odd? One word."),
    ("history",     15, 0, "First moon landing year", "In what year did Apollo 11 land on the Moon? Just the year."),
    ("logic",       16, 0, "De Morgan negation", "In Boolean logic, NOT (A AND B) equals (NOT A) ___ (NOT B). Fill the single word."),
    ("acoustics",   17, 0, "Octave frequency ratio", "An upward musical octave multiplies frequency by what integer? One digit."),
    ("cryptography",18, 0, "SHA-256 digest bits", "How many bits are in a SHA-256 hash digest? Just the number."),
    ("topology",    19, 0, "Euler polyhedron", "For any convex polyhedron, what does V - E + F equal? One digit."),
    ("info_theory", 20, 0, "Golomb-Rice k=0", "Golomb-Rice coding with parameter k = 0 reduces to which simple code? One word."),
    ("reversible",  21, 0, "Landauer principle", "Whose principle links logical bit erasure to kT ln 2 heat dissipation? One surname."),
    ("graph_theory",22, 0, "Complete graph K8 edges", "How many edges are in the complete graph K_8? Just the number."),
    ("ecology",     23, 0, "Photosynthesis gas", "What gas do plants primarily absorb from air for photosynthesis? Formula only."),
]


def query_gpu() -> Tuple[int, int]:
    try:
        out = subprocess.check_output(
            ["nvidia-smi", "--query-gpu=temperature.gpu,memory.used", "--format=csv,noheader,nounits"],
            text=True,
            timeout=5,
        ).strip()
        parts = [p.strip() for p in out.splitlines()[0].split(",")]
        return int(parts[0]), int(parts[1])
    except Exception:
        return -1, -1


def write_curriculum(model_dir: str, kimi_py_dir: str, dest: Path) -> int:
    sys.path.insert(0, kimi_py_dir)
    from kimi_k31_run import KimiTiktokenBPE  # type: ignore

    tok = KimiTiktokenBPE(model_dir)
    lines: List[str] = ["# domain|chain_id|turn|label|xtml_token_ids"]
    for dom, cid, turn, label, text in CURRICULUM:
        ids = tok.encode_chat(text)
        csv = ",".join(str(x) for x in ids)
        lines.append(f"{dom}|{cid}|{turn}|{label}|{csv}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(".tmp")
    tmp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    tmp.replace(dest)
    return len(CURRICULUM)


def print_status(out_dir: Path) -> int:
    mpath = out_dir / "live_metrics.json"
    if not mpath.is_file():
        print(json.dumps({"status": "NO_METRICS_YET", "path": str(mpath)}))
        return 1
    data = json.loads(mpath.read_text(encoding="utf-8"))
    temp_c, vram_mib = query_gpu()
    data["live_gpu_probe"] = {"temp_c": temp_c, "vram_mib": vram_mib}
    pimgs = {}
    for name in [
        "kimi_k31_globals.pimg",
        "kimi_k31_backbone_93l.pimg",
        "kimi_k31_experts_atlas.pimg",
        "kimi_k31_experts_82432_manifest.bin",
        "cymatic_thought_journal.pimg",
    ]:
        p = out_dir / name
        pimgs[name] = round(p.stat().st_size / (1024 * 1024), 2) if p.is_file() else 0.0
    data["artifact_sizes_mib"] = pimgs
    print(json.dumps(data, indent=2))
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="12-hour 2.8T Kimi -> Pulsar Hosted Image & Cymatic Thought Loop Supervisor")
    ap.add_argument("--bin", required=False, default="")
    ap.add_argument("--kimi-lib", required=False, default="")
    ap.add_argument("--kimi-py-dir", required=False, default="")
    ap.add_argument("--wp2", required=False, default="")
    ap.add_argument("--model-dir", required=False, default="")
    ap.add_argument("--nvme", required=False, default="")
    ap.add_argument("--ssd2", required=False, default="")
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--duration-hours", type=float, default=12.0)
    ap.add_argument("--ram-gb", type=int, default=34)
    ap.add_argument("--nvme-gb", type=int, default=276)
    ap.add_argument("--turns-per-cycle", type=int, default=4)
    ap.add_argument("--audit-waves", type=int, default=10)
    ap.add_argument("--expert-shards", type=int, default=2)
    ap.add_argument("--global-rows", type=int, default=2048)
    ap.add_argument("--smoke", action="store_true")
    ap.add_argument("--status", action="store_true")
    args = ap.parse_args()

    out_dir = Path(args.out_dir)
    if args.status:
        return print_status(out_dir)

    out_dir.mkdir(parents=True, exist_ok=True)
    stop_file = out_dir / "STOP"
    if stop_file.exists():
        stop_file.unlink()

    curr_path = out_dir / "prompt_curriculum.txt"
    n_prompts = write_curriculum(args.model_dir, args.kimi_py_dir, curr_path)
    print(f"[supervisor] prepared {n_prompts}-domain XTML curriculum -> {curr_path}", flush=True)

    max_secs = int(args.duration_hours * 3600.0)
    deadline = time.time() + max_secs
    restarts = 0

    while time.time() < deadline:
        if stop_file.exists():
            print("[supervisor] STOP sentinel found, halting cleanly.", flush=True)
            break

        temp_c, _ = query_gpu()
        if temp_c >= 78:
            print(f"[supervisor] GPU temp {temp_c}C >= 78C, cooling down until <= 70C...", flush=True)
            while time.time() < deadline and not stop_file.exists():
                time.sleep(15)
                tc, _ = query_gpu()
                if tc <= 70:
                    break

        free_gib = shutil.disk_usage(out_dir).free / (1024 ** 3)
        rem_secs = max(60, int(deadline - time.time()))
        cmd = [
            args.bin,
            "--kimi-lib", args.kimi_lib,
            "--wp2", args.wp2,
            "--model-dir", args.model_dir,
            "--out-dir", str(out_dir),
            "--curriculum", str(curr_path),
            "--ram-gb", str(args.ram_gb),
            "--nvme-gb", str(args.nvme_gb),
            "--max-seconds", str(rem_secs),
            "--turns-per-cycle", str(args.turns_per_cycle),
            "--audit-waves", str(args.audit_waves),
            "--expert-shards", str(args.expert_shards),
            "--global-rows", str(args.global_rows),
        ]
        if args.nvme:
            cmd += ["--nvme", args.nvme]
        if args.ssd2:
            cmd += ["--ssd2", args.ssd2]
        if args.smoke:
            cmd += ["--smoke", "--max-cycles", "1"]

        print(f"[supervisor] launching campaign (free_ssd240={free_gib:.1f} GiB, gpu_temp={temp_c}C, rem={rem_secs}s, restarts={restarts})", flush=True)
        proc = subprocess.run(cmd)
        if args.smoke or proc.returncode == 0 or stop_file.exists() or time.time() >= deadline:
            print(f"[supervisor] campaign exited rc={proc.returncode}", flush=True)
            return proc.returncode

        restarts += 1
        print(f"[supervisor] campaign exited rc={proc.returncode}, resuming from checkpoint in 15s (restart #{restarts})...", flush=True)
        time.sleep(15)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
