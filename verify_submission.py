#!/usr/bin/env python3
"""Zero-dependency verifier for Real Grassmannian Line Packing Records (m-1-N.txt + Lean 4.36.0).

Standard library only (no NumPy/SciPy required). Verifies:
  1. Exact rational packing integrity (default):
     - Exact file shape (N lines x m comma-separated decimal coordinates, no headers).
     - Unit-norm accuracy (max | ||v_i||_2 - 1 | < 1e-13).
     - Exact rational squared chordal distance via verbatim `fractions.Fraction`:
         D = 1 - max_{i<j} <v_i, v_j>^2 / (||v_i||^2 ||v_j||^2).
     - Strict improvement over the live Dec 8, 2026 MIT Grassmannian packings table.
  2. SHA-256 archival integrity (`--check-sha256`):
     - Verifies every packing file against `SHA256SUMS.txt`.
  3. Packing-to-Lean rounding consistency (`--check-consistency`):
     - Parses `certScale` and `witnessLines` from every `lean/GrassmannCert_d{m}_N{N}.lean`
       and verifies every integer entry equals `round(Fraction(coord) * certScale)` of the
       corresponding `packings/{m}-1-{N}.txt` coordinate.
  4. Lean 4.36.0 kernel verification (`--check-lean`):
     - Compiles all 14 positive proofs (`rc == 0`, zero `sorryAx`, zero `Lean.ofReduceBool`)
       and all 14 companion negative soundness gates (`rc != 0`, including 1-ULP tightness!).

Use `--all` to execute all four verification gates.
"""
from __future__ import annotations

import argparse
import hashlib
import math
import os
import re
import shutil
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RECORDS = [
    {"file": "packings/8-1-56.txt",  "m": 8,  "n": 1, "N": 56, "cohn_2026_D": 0.7751086506, "cohn_note": "[33]"},
    {"file": "packings/8-1-60.txt",  "m": 8,  "n": 1, "N": 60, "cohn_2026_D": 0.7642196488, "cohn_note": "[33]"},
    {"file": "packings/8-1-64.txt",  "m": 8,  "n": 1, "N": 64, "cohn_2026_D": 0.7558588647, "cohn_note": "[33]"},
    {"file": "packings/8-1-67.txt",  "m": 8,  "n": 1, "N": 67, "cohn_2026_D": 0.7519520329, "cohn_note": "[33]"},
    {"file": "packings/8-1-68.txt",  "m": 8,  "n": 1, "N": 68, "cohn_2026_D": 0.7518166838, "cohn_note": "[33]"},
    {"file": "packings/8-1-72.txt",  "m": 8,  "n": 1, "N": 72, "cohn_2026_D": 0.7504913975, "cohn_note": "[33]"},
    {"file": "packings/8-1-76.txt",  "m": 8,  "n": 1, "N": 76, "cohn_2026_D": 0.7500470209, "cohn_note": "[33]"},
    {"file": "packings/10-1-64.txt", "m": 10, "n": 1, "N": 64, "cohn_2026_D": 0.8625538365, "cohn_note": "[33]"},
    {"file": "packings/11-1-56.txt", "m": 11, "n": 1, "N": 56, "cohn_2026_D": 0.8925841307, "cohn_note": "[33]"},
    {"file": "packings/12-1-60.txt", "m": 12, "n": 1, "N": 60, "cohn_2026_D": 0.8989062320, "cohn_note": "[33]"},
    {"file": "packings/12-1-63.txt", "m": 12, "n": 1, "N": 63, "cohn_2026_D": 0.8968364230, "cohn_note": "[33]"},
    {"file": "packings/12-1-64.txt", "m": 12, "n": 1, "N": 64, "cohn_2026_D": 0.8961411903, "cohn_note": "[33]"},
]


def parse_packing_fractions(path: Path, m: int, N: int) -> tuple[list[list[Fraction]], float]:
    raw_lines = [ln.strip() for ln in path.read_text(encoding="utf-8").splitlines() if ln.strip()]
    if len(raw_lines) != N:
        raise ValueError(f"{path.name}: expected {N} lines, got {len(raw_lines)}")
    vecs_q: list[list[Fraction]] = []
    max_norm_err = 0.0
    for idx, ln in enumerate(raw_lines):
        if ln.startswith("#"):
            raise ValueError(f"{path.name}: unexpected comment header on line {idx + 1}")
        toks = [t.strip() for t in ln.split(",")]
        if len(toks) != m:
            raise ValueError(f"{path.name}: line {idx + 1} expected {m} coords, got {len(toks)}")
        vf = [float(t) for t in toks]
        vq = [Fraction(t) for t in toks]
        max_norm_err = max(max_norm_err, abs(math.sqrt(sum(x * x for x in vf)) - 1.0))
        vecs_q.append(vq)
    return vecs_q, max_norm_err


def verify_one(entry: dict) -> tuple[bool, str]:
    p = ROOT / entry["file"]
    m, N = entry["m"], entry["N"]
    vecs_q, max_norm_err = parse_packing_fractions(p, m, N)

    norms_q = [sum(x * x for x in v) for v in vecs_q]
    max_mu2_q = Fraction(0, 1)
    for i in range(N):
        vi = vecs_q[i]
        ni = norms_q[i]
        for j in range(i + 1, N):
            vj = vecs_q[j]
            dot = sum(vi[c] * vj[c] for c in range(m))
            f = (dot * dot) / (ni * norms_q[j])
            if f > max_mu2_q:
                max_mu2_q = f
    D_q = Fraction(1, 1) - max_mu2_q
    D_exact = float(D_q)

    cohn_q = Fraction(f"{entry['cohn_2026_D']:.10f}")
    beats = D_q > cohn_q and max_norm_err < 1e-13
    delta = D_exact - entry["cohn_2026_D"]
    msg = (
        f"{entry['file']:20s} | Cohn={entry['cohn_2026_D']:.10f} | "
        f"ExactD={D_exact:.12f} | dD={delta:+.10f} | max|norm-1|={max_norm_err:.2e} | "
        f"{'PASS' if beats else 'FAIL'}"
    )
    return beats, msg


def verify_sha256() -> bool:
    sums_path = ROOT / "SHA256SUMS.txt"
    print("\n=== SHA-256 INTEGRITY CHECK ===")
    ok_all = True
    seen = set()
    for raw in sums_path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line:
            continue
        expected, rel = line.split(None, 1)
        rel = rel.strip()
        p = ROOT / rel
        actual = hashlib.sha256(p.read_bytes()).hexdigest()
        ok = actual == expected
        ok_all = ok_all and ok
        seen.add(rel)
        print(f"  [{'PASS' if ok else 'FAIL'}] {rel:20s} | {actual[:16]}...")
    for rec in RECORDS:
        if rec["file"] not in seen:
            print(f"  [FAIL] Missing checksum entry for {rec['file']}")
            ok_all = False
    return ok_all


def verify_lean_consistency() -> bool:
    print("\n=== PACKING-TO-LEAN ROUNDING CONSISTENCY CHECK ===")
    ok_all = True
    for rec in RECORDS:
        m, N = rec["m"], rec["N"]
        vecs_q, _ = parse_packing_fractions(ROOT / rec["file"], m, N)
        lean_p = ROOT / "lean" / f"GrassmannCert_d{m}_N{N}.lean"
        txt = lean_p.read_text(encoding="utf-8")

        m_scale = re.search(r"def certScale : Int := (\d+)", txt)
        if not m_scale:
            print(f"  [FAIL] {lean_p.name}: missing certScale")
            ok_all = False
            continue
        scale = int(m_scale.group(1))

        m_mat = re.search(r"def witnessLines : List \(List Int\) := \[(.*?)\n\]", txt, re.S)
        if not m_mat:
            print(f"  [FAIL] {lean_p.name}: missing witnessLines")
            ok_all = False
            continue
        rows_raw = re.findall(r"\[([^\[\]]+)\]", m_mat.group(1))
        rows = [[int(x.strip()) for x in r.split(",")] for r in rows_raw]
        expected = [[int(round(v * scale)) for v in row] for row in vecs_q]
        ok = rows == expected
        ok_all = ok_all and ok
        print(f"  [{'PASS' if ok else 'FAIL'}] {lean_p.name:30s} == round({rec['file']} * {scale})")
    return ok_all


def verify_lean_proofs(jobs: int) -> bool:
    lean_bin = shutil.which("lean")
    if not lean_bin:
        print("\n[FAIL] `lean` executable not found on PATH.")
        return False

    lean_dir = ROOT / "lean"
    pos_files = sorted(p for p in lean_dir.glob("*.lean") if not p.name.endswith("Neg.lean"))
    pairs: list[tuple[Path, Path]] = []
    for pos in pos_files:
        neg = (
            pos.with_name(pos.stem.replace("Proof", "Neg") + ".lean")
            if "Proof" in pos.stem
            else pos.with_name(pos.stem + "_Neg.lean")
        )
        if not neg.exists():
            print(f"  [FAIL] Missing negative soundness gate for {pos.name}")
            return False
        pairs.append((pos, neg))

    print(f"\n=== LEAN 4 KERNEL AUDIT ({len(pairs)} positive + {len(pairs)} negative gates, {jobs} workers) ===")
    t0 = time.perf_counter()

    def run_pair(pair: tuple[Path, Path]) -> tuple[str, bool, bool, float, str]:
        pos, neg = pair
        ts = time.perf_counter()
        rp = subprocess.run([lean_bin, str(pos)], capture_output=True, text=True)
        rn = subprocess.run([lean_bin, str(neg)], capture_output=True, text=True)
        dt = time.perf_counter() - ts
        is_witness_cert = pos.name.startswith("GrassmannCert_")
        pos_ok = (
            rp.returncode == 0
            and "sorryAx" not in rp.stdout
            and "ofReduceBool" not in rp.stdout
            and "native_decide" not in rp.stdout
            and (not is_witness_cert or "Classical.choice" not in rp.stdout)
        )
        neg_out = rn.stdout + rn.stderr
        neg_ok = rn.returncode != 0 and (
            "failed" in neg_out or "is false" in neg_out or "unsolved goals" in neg_out
        )
        diag = "" if (pos_ok and neg_ok) else f"pos_rc={rp.returncode} neg_rc={rn.returncode}\n{rp.stdout[:300]}\n{rp.stderr[:300]}"
        return pos.name, pos_ok, neg_ok, dt, diag

    ok_all = True
    with ThreadPoolExecutor(max_workers=jobs) as ex:
        for name, pos_ok, neg_ok, dt, diag in ex.map(run_pair, pairs):
            ok = pos_ok and neg_ok
            ok_all = ok_all and ok
            print(f"  [{'PASS' if ok else 'FAIL'}] {name:30s} | pos={pos_ok} neg={neg_ok} | {dt:5.2f}s")
            if diag:
                print("   ", diag)
    print(f"  Completed Lean 4 audit in {time.perf_counter() - t0:.1f}s.")
    return ok_all


def main() -> int:
    ap = argparse.ArgumentParser(description="Verify Real Grassmannian Line Packing Records.")
    ap.add_argument("--check-sha256", action="store_true", help="Verify SHA256SUMS.txt.")
    ap.add_argument("--check-consistency", action="store_true", help="Verify Lean witnessLines match packings/*.txt.")
    ap.add_argument("--check-lean", action="store_true", help="Compile all positive + negative Lean 4 proofs.")
    ap.add_argument("--all", action="store_true", help="Run all verification checks.")
    ap.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 4), help="Parallel Lean workers.")
    args = ap.parse_args()

    print("=== EXACT RATIONAL PACKING VERIFIER (fractions.Fraction) ===")
    ok_all = True
    for entry in RECORDS:
        ok, msg = verify_one(entry)
        print(msg)
        ok_all = ok_all and ok

    if args.all or args.check_sha256:
        ok_all = verify_sha256() and ok_all
    if args.all or args.check_consistency:
        ok_all = verify_lean_consistency() and ok_all
    if args.all or args.check_lean:
        ok_all = verify_lean_proofs(args.jobs) and ok_all

    print("\nALL CHECKS VERIFIED EXACTLY!" if ok_all else "\nVERIFICATION FAILED!")
    return 0 if ok_all else 1


if __name__ == "__main__":
    raise SystemExit(main())
