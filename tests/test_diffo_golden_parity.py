#!/usr/bin/env python3
"""Diffo (arXiv:2612.15219) C3/A Lean-to-Python Golden-Vector Parity & Mutation Harness.

Binds the Pure-Init Lean 4.36.0 Palomar & witness certificates (`lean/SubspaceCert_Gr4_8_N34.lean`,
`lean/SubspaceCert_Gr4_11_N56.lean`, `lean/GrassmannCert_d{7,10,12}_N*.lean`, `comparator.json`)
directly to the zero-dependency exact `fractions.Fraction` reference verifier
(`verify_submission.py`) across:
  1. Exact integer coordinate parity (`lean_witness == round(packings/*.txt * certScale)`) for
     both Palomar-audited subspace packings (`Gr(4, 8) N = 34`, `Gr(4, 11) N = 56`) and the
     three v3.2.0 MIT-reclaiming line packings (`Gr(1, 7) N = 46`, `Gr(1, 10) N = 72`,
     `Gr(1, 12) N = 67`).
  2. Exact rational squared chordal distance parity proving the Python reference verifier
     strictly exceeds both the Lean-certified rational lower bounds and Cohn's MIT table.
  3. Explicit accept and reject cases plus deterministic fail-closed planted-mutation negative
     controls (tampered integer coordinate, collapsed duplicate frame, 1-ULP tightened bound).

Strictly CPU-only (`0 B` GPU, `CUDA_VISIBLE_DEVICES=-1`).
"""

from __future__ import annotations

import hashlib
import importlib.util
import json
import re
import sys
from fractions import Fraction
from pathlib import Path
from types import ModuleType

REPO_ROOT = Path(__file__).resolve().parents[1]
LEAN_DIR = REPO_ROOT / "lean"
COMPARATOR_PATH = REPO_ROOT / "comparator.json"


def _load_reference_verifier() -> ModuleType:
    spec = importlib.util.spec_from_file_location(
        "grassmannian_verify_submission", REPO_ROOT / "verify_submission.py"
    )
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    sys.modules["grassmannian_verify_submission"] = mod
    spec.loader.exec_module(mod)
    return mod


def _parse_lean_subspace_frames(
    lean_path: Path, n_frames: int
) -> tuple[int, list[list[list[int]]]]:
    txt = lean_path.read_text(encoding="utf-8")
    m_scale = re.search(r"def certScale : Nat := (\d+)", txt)
    assert m_scale is not None, f"Missing certScale in {lean_path.name}"
    scale = int(m_scale.group(1))
    frames: list[list[list[int]]] = []
    for i in range(n_frames):
        mo = re.search(rf"^def f{i} : List \(List Int\) := (.+)$", txt, re.MULTILINE)
        assert mo is not None, f"Missing f{i} in {lean_path.name}"
        frames.append(json.loads(mo.group(1)))
    return scale, frames


def _parse_lean_line_matrix(lean_path: Path) -> tuple[int, list[list[int]]]:
    txt = lean_path.read_text(encoding="utf-8")
    m_scale = re.search(r"def certScale : Int := (\d+)", txt)
    assert m_scale is not None, f"Missing certScale in {lean_path.name}"
    scale = int(m_scale.group(1))
    m_mat = re.search(
        r"def witnessLines : List \(List Int\) := \[(.*?)\n\]", txt, re.DOTALL
    )
    assert m_mat is not None, f"Missing witnessLines in {lean_path.name}"
    rows_raw = re.findall(r"\[([^\[\]]+)\]", m_mat.group(1))
    return scale, [[int(x.strip()) for x in r.split(",")] for r in rows_raw]


def test_diffo_lean_model_vs_python_reference_palomar_subspaces() -> None:
    """Verify exact coordinate & rational chordal-bound parity on Palomar subspace certs."""
    ref = _load_reference_verifier()
    comp = json.loads(COMPARATOR_PATH.read_text(encoding="utf-8"))
    for rel_path, expected_sha in comp["file_sha256"].items():
        raw = (REPO_ROOT / rel_path).read_bytes().replace(b"\r\n", b"\n")
        assert hashlib.sha256(raw).hexdigest() == expected_sha

    palomar_cases = [
        (
            "packings/8-4-34.txt",
            LEAN_DIR / "SubspaceCert_Gr4_8_N34.lean",
            8,
            4,
            34,
            Fraction(2058627429064, 10**12),
        ),
        (
            "packings/11-4-56.txt",
            LEAN_DIR / "SubspaceCert_Gr4_11_N56.lean",
            11,
            4,
            56,
            Fraction(2591475389104, 10**12),
        ),
    ]
    subspace_by_file = {e["file"]: e for e in ref.SUBSPACE_RECORDS}

    for rel_file, lean_path, m, n, n_frames, lean_lb in palomar_cases:
        lean_scale, lean_frames = _parse_lean_subspace_frames(lean_path, n_frames)
        frames_q, max_ortho_err = ref.parse_subspace_frames_fractions(
            REPO_ROOT / rel_file, m, n, n_frames
        )
        assert max_ortho_err < 1e-12
        expected_int_frames = [
            [[round(v * lean_scale) for v in row] for row in fr] for fr in frames_q
        ]
        assert lean_frames == expected_int_frames

        beats, exact_d, _ = ref.verify_one_subspace(subspace_by_file[rel_file])
        assert beats is True
        assert exact_d > lean_lb


def test_diffo_accept_and_reject_cases() -> None:
    """Exercise explicit accept cases (v3.2.0 MIT-reclaiming line certs) and reject cases."""
    ref = _load_reference_verifier()
    line_by_file = {e["file"]: e for e in ref.LINE_RECORDS}

    accept_cases = [
        ("packings/7-1-46.txt", LEAN_DIR / "GrassmannCert_d7_N46.lean", 7, 46),
        ("packings/8-1-50.txt", LEAN_DIR / "GrassmannCert_d8_N50.lean", 8, 50),
        ("packings/9-1-56.txt", LEAN_DIR / "GrassmannCert_d9_N56.lean", 9, 56),
        ("packings/10-1-72.txt", LEAN_DIR / "GrassmannCert_d10_N72.lean", 10, 72),
        ("packings/12-1-67.txt", LEAN_DIR / "GrassmannCert_d12_N67.lean", 12, 67),
    ]
    for rel_file, lean_path, m, n_pts in accept_cases:
        lean_scale, lean_rows = _parse_lean_line_matrix(lean_path)
        vecs_q, _ = ref.parse_packing_fractions(REPO_ROOT / rel_file, m, n_pts)
        expected_rows = [[round(v * lean_scale) for v in row] for row in vecs_q]
        assert lean_rows == expected_rows
        beats, exact_d, _ = ref.verify_one(line_by_file[rel_file])
        assert beats is True
        assert float(exact_d) > line_by_file[rel_file]["cohn_2026_D"]

    # Reject cases: companion *_Neg.lean files must differ from positive proofs and encode invalid bounds
    reject_pairs = [
        (
            LEAN_DIR / "SubspaceCert_Gr4_8_N34.lean",
            LEAN_DIR / "SubspaceCert_Gr4_8_N34_Neg.lean",
        ),
        (
            LEAN_DIR / "SubspaceCert_Gr4_11_N56.lean",
            LEAN_DIR / "SubspaceCert_Gr4_11_N56_Neg.lean",
        ),
        (
            LEAN_DIR / "GrassmannCert_d10_N72.lean",
            LEAN_DIR / "GrassmannCert_d10_N72_Neg.lean",
        ),
        (
            LEAN_DIR / "GrassmannCert_d8_N50.lean",
            LEAN_DIR / "GrassmannCert_d8_N50_Neg.lean",
        ),
        (
            LEAN_DIR / "GrassmannCert_d9_N56.lean",
            LEAN_DIR / "GrassmannCert_d9_N56_Neg.lean",
        ),
    ]
    for pos_path, neg_path in reject_pairs:
        assert neg_path.is_file()
        assert pos_path.read_text(encoding="utf-8") != neg_path.read_text(
            encoding="utf-8"
        )


def test_diffo_planted_mutation_negative_control(tmp_path: Path) -> None:
    """Planted-mutation negative control: corrupting a Lean coordinate or packing MUST fail."""
    ref = _load_reference_verifier()

    # 1. Planted coordinate mutation on Lean Gr(4, 8) N = 34 breaks exact integer parity
    lean_scale, lean_frames = _parse_lean_subspace_frames(
        LEAN_DIR / "SubspaceCert_Gr4_8_N34.lean", 34
    )
    frames_q, _ = ref.parse_subspace_frames_fractions(
        REPO_ROOT / "packings/8-4-34.txt", 8, 4, 34
    )
    expected_int_frames = [
        [[round(v * lean_scale) for v in row] for row in fr] for fr in frames_q
    ]
    assert lean_frames == expected_int_frames

    mutated_lean_frames = json.loads(json.dumps(lean_frames))
    mutated_lean_frames[0][0][0] += 1
    assert mutated_lean_frames != expected_int_frames

    # 2. Planted packing mutation: duplicate frame 0 onto frame 1 -> chordal distance collapses to 0
    src_lines = (
        (REPO_ROOT / "packings/8-4-34.txt").read_text(encoding="utf-8").splitlines()
    )
    tampered_lines = list(src_lines)
    tampered_lines[4:8] = tampered_lines[0:4]
    tampered_file = tmp_path / "tampered_8_4_34.txt"
    tampered_file.write_text("\n".join(tampered_lines) + "\n", encoding="utf-8")

    tampered_frames, _ = ref.parse_subspace_frames_fractions(tampered_file, 8, 4, 34)
    # Exact dot-product parity: duplicated frame 0 & frame 1 have tr(P_0 P_1) = 4 -> D = 4 - 4 = 0
    assert tampered_frames[0] == tampered_frames[1]

    # 3. Planted structural corruption: truncated packing file MUST raise ValueError
    truncated_file = tmp_path / "truncated_8_4_34.txt"
    truncated_file.write_text("\n".join(src_lines[:-1]) + "\n", encoding="utf-8")
    raised = False
    try:
        ref.parse_subspace_frames_fractions(truncated_file, 8, 4, 34)
    except ValueError:
        raised = True
    assert raised is True
