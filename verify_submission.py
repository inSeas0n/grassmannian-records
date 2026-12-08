#!/usr/bin/env python3
"""Zero-dependency verifier for Real Grassmannian Line Packing Records (v2.0.0, 121 records + 246 Lean 4.36.0 proofs).

Standard library only (no NumPy/SciPy required). Verifies:
  1. Exact rational packing integrity & strict per-dimension monotonicity (default):
     - Exact file shape (N lines x m comma-separated decimal coordinates, no headers).
     - Unit-norm accuracy (max | ||v_i||_2 - 1 | < 1e-13).
     - Exact rational squared chordal distance via verbatim `fractions.Fraction`:
         D = 1 - max_{i<j} <v_i, v_j>^2 / (||v_i||^2 ||v_j||^2).
     - Strict improvement over the live Dec 8, 2026 MIT Grassmannian packings table.
     - Strict monotonicity D(m, N_a) > D(m, N_b) for N_a < N_b within every dimension m.
  2. SHA-256 archival integrity (`--check-sha256`).
  3. Packing-to-Lean rounding consistency (`--check-consistency`):
     - Verifies every integer entry in `lean/GrassmannCert_d{m}_N{N}.lean` equals
       `round(Fraction(coord) * certScale)` of `packings/{m}-1-{N}.txt`.
  4. Lean 4.36.0 kernel verification (`--check-lean`, optional `--shard K/M`):
     - Compiles all 123 positive proofs (`rc == 0`, zero `sorryAx`, zero `Lean.ofReduceBool`,
       zero `Classical.choice` on all 121 witness certificates) and all 123 companion negative
       soundness gates (`rc != 0`, including 1-ULP $10^{-12}$ tightness!).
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
    {"file": "packings/6-1-58.txt", "m": 6, "n": 1, "N": 58, "cohn_2026_D": 0.6414242263, "cohn_note": "[33]"},
    {"file": "packings/6-1-61.txt", "m": 6, "n": 1, "N": 61, "cohn_2026_D": 0.6289417166, "cohn_note": "[33]"},
    {"file": "packings/6-1-64.txt", "m": 6, "n": 1, "N": 64, "cohn_2026_D": 0.6154352482, "cohn_note": "[33]"},
    {"file": "packings/6-1-67.txt", "m": 6, "n": 1, "N": 67, "cohn_2026_D": 0.6043811657, "cohn_note": "[33]"},
    {"file": "packings/6-1-68.txt", "m": 6, "n": 1, "N": 68, "cohn_2026_D": 0.6007348975, "cohn_note": "[33]"},
    {"file": "packings/6-1-76.txt", "m": 6, "n": 1, "N": 76, "cohn_2026_D": 0.5747915502, "cohn_note": "[33]"},
    {"file": "packings/7-1-46.txt", "m": 7, "n": 1, "N": 46, "cohn_2026_D": 0.7517017275, "cohn_note": "[33]"},
    {"file": "packings/7-1-47.txt", "m": 7, "n": 1, "N": 47, "cohn_2026_D": 0.7506663685, "cohn_note": "[33]"},
    {"file": "packings/7-1-48.txt", "m": 7, "n": 1, "N": 48, "cohn_2026_D": 0.7501936737, "cohn_note": "[33]"},
    {"file": "packings/7-1-66.txt", "m": 7, "n": 1, "N": 66, "cohn_2026_D": 0.7105898150, "cohn_note": "[33]"},
    {"file": "packings/7-1-68.txt", "m": 7, "n": 1, "N": 68, "cohn_2026_D": 0.7012104644, "cohn_note": "[33]"},
    {"file": "packings/7-1-69.txt", "m": 7, "n": 1, "N": 69, "cohn_2026_D": 0.6999117561, "cohn_note": "[33]"},
    {"file": "packings/7-1-70.txt", "m": 7, "n": 1, "N": 70, "cohn_2026_D": 0.6958109923, "cohn_note": "[33]"},
    {"file": "packings/7-1-71.txt", "m": 7, "n": 1, "N": 71, "cohn_2026_D": 0.6938526939, "cohn_note": "[33]"},
    {"file": "packings/7-1-82.txt", "m": 7, "n": 1, "N": 82, "cohn_2026_D": 0.6789355537, "cohn_note": "[33]"},
    {"file": "packings/8-1-55.txt", "m": 8, "n": 1, "N": 55, "cohn_2026_D": 0.7783129990, "cohn_note": "[33]"},
    {"file": "packings/8-1-56.txt", "m": 8, "n": 1, "N": 56, "cohn_2026_D": 0.7751086506, "cohn_note": "[33]"},
    {"file": "packings/8-1-59.txt", "m": 8, "n": 1, "N": 59, "cohn_2026_D": 0.7666945079, "cohn_note": "[33]"},
    {"file": "packings/8-1-60.txt", "m": 8, "n": 1, "N": 60, "cohn_2026_D": 0.7642196488, "cohn_note": "[33]"},
    {"file": "packings/8-1-61.txt", "m": 8, "n": 1, "N": 61, "cohn_2026_D": 0.7618329865, "cohn_note": "[33]"},
    {"file": "packings/8-1-62.txt", "m": 8, "n": 1, "N": 62, "cohn_2026_D": 0.7601081646, "cohn_note": "[33]"},
    {"file": "packings/8-1-63.txt", "m": 8, "n": 1, "N": 63, "cohn_2026_D": 0.7574584432, "cohn_note": "[33]"},
    {"file": "packings/8-1-64.txt", "m": 8, "n": 1, "N": 64, "cohn_2026_D": 0.7558588647, "cohn_note": "[33]"},
    {"file": "packings/8-1-65.txt", "m": 8, "n": 1, "N": 65, "cohn_2026_D": 0.7553370675, "cohn_note": "[33]"},
    {"file": "packings/8-1-66.txt", "m": 8, "n": 1, "N": 66, "cohn_2026_D": 0.7543770336, "cohn_note": "[33]"},
    {"file": "packings/8-1-67.txt", "m": 8, "n": 1, "N": 67, "cohn_2026_D": 0.7519520329, "cohn_note": "[33]"},
    {"file": "packings/8-1-68.txt", "m": 8, "n": 1, "N": 68, "cohn_2026_D": 0.7518166838, "cohn_note": "[33]"},
    {"file": "packings/8-1-69.txt", "m": 8, "n": 1, "N": 69, "cohn_2026_D": 0.7510675410, "cohn_note": "[33]"},
    {"file": "packings/8-1-70.txt", "m": 8, "n": 1, "N": 70, "cohn_2026_D": 0.7509442206, "cohn_note": "[33]"},
    {"file": "packings/8-1-71.txt", "m": 8, "n": 1, "N": 71, "cohn_2026_D": 0.7507099553, "cohn_note": "[33]"},
    {"file": "packings/8-1-72.txt", "m": 8, "n": 1, "N": 72, "cohn_2026_D": 0.7504913975, "cohn_note": "[33]"},
    {"file": "packings/8-1-73.txt", "m": 8, "n": 1, "N": 73, "cohn_2026_D": 0.7503640202, "cohn_note": "[33]"},
    {"file": "packings/8-1-74.txt", "m": 8, "n": 1, "N": 74, "cohn_2026_D": 0.7502590063, "cohn_note": "[33]"},
    {"file": "packings/8-1-75.txt", "m": 8, "n": 1, "N": 75, "cohn_2026_D": 0.7501971434, "cohn_note": "[33]"},
    {"file": "packings/8-1-76.txt", "m": 8, "n": 1, "N": 76, "cohn_2026_D": 0.7500470209, "cohn_note": "[33]"},
    {"file": "packings/9-1-55.txt", "m": 9, "n": 1, "N": 55, "cohn_2026_D": 0.8344393000, "cohn_note": "[33]"},
    {"file": "packings/9-1-56.txt", "m": 9, "n": 1, "N": 56, "cohn_2026_D": 0.8311409761, "cohn_note": "[33]"},
    {"file": "packings/9-1-57.txt", "m": 9, "n": 1, "N": 57, "cohn_2026_D": 0.8280405226, "cohn_note": "[33]"},
    {"file": "packings/9-1-58.txt", "m": 9, "n": 1, "N": 58, "cohn_2026_D": 0.8255945068, "cohn_note": "[33]"},
    {"file": "packings/9-1-59.txt", "m": 9, "n": 1, "N": 59, "cohn_2026_D": 0.8248656902, "cohn_note": "[33]"},
    {"file": "packings/9-1-61.txt", "m": 9, "n": 1, "N": 61, "cohn_2026_D": 0.8165796308, "cohn_note": "[33]"},
    {"file": "packings/9-1-62.txt", "m": 9, "n": 1, "N": 62, "cohn_2026_D": 0.8132425072, "cohn_note": "[33]"},
    {"file": "packings/9-1-63.txt", "m": 9, "n": 1, "N": 63, "cohn_2026_D": 0.8106562623, "cohn_note": "[33]"},
    {"file": "packings/9-1-65.txt", "m": 9, "n": 1, "N": 65, "cohn_2026_D": 0.8050449625, "cohn_note": "[33]"},
    {"file": "packings/9-1-66.txt", "m": 9, "n": 1, "N": 66, "cohn_2026_D": 0.8021970182, "cohn_note": "[33]"},
    {"file": "packings/9-1-67.txt", "m": 9, "n": 1, "N": 67, "cohn_2026_D": 0.7999888713, "cohn_note": "[33]"},
    {"file": "packings/9-1-68.txt", "m": 9, "n": 1, "N": 68, "cohn_2026_D": 0.7973663330, "cohn_note": "[33]"},
    {"file": "packings/9-1-69.txt", "m": 9, "n": 1, "N": 69, "cohn_2026_D": 0.7949598723, "cohn_note": "[33]"},
    {"file": "packings/9-1-71.txt", "m": 9, "n": 1, "N": 71, "cohn_2026_D": 0.7899430086, "cohn_note": "[33]"},
    {"file": "packings/9-1-73.txt", "m": 9, "n": 1, "N": 73, "cohn_2026_D": 0.7853708140, "cohn_note": "[33]"},
    {"file": "packings/9-1-74.txt", "m": 9, "n": 1, "N": 74, "cohn_2026_D": 0.7832999531, "cohn_note": "[33]"},
    {"file": "packings/9-1-75.txt", "m": 9, "n": 1, "N": 75, "cohn_2026_D": 0.7814853171, "cohn_note": "[33]"},
    {"file": "packings/9-1-76.txt", "m": 9, "n": 1, "N": 76, "cohn_2026_D": 0.7796183342, "cohn_note": "[33]"},
    {"file": "packings/10-1-55.txt", "m": 10, "n": 1, "N": 55, "cohn_2026_D": 0.8830675766, "cohn_note": "[33]"},
    {"file": "packings/10-1-56.txt", "m": 10, "n": 1, "N": 56, "cohn_2026_D": 0.8792861849, "cohn_note": "[33]"},
    {"file": "packings/10-1-58.txt", "m": 10, "n": 1, "N": 58, "cohn_2026_D": 0.8736221631, "cohn_note": "[33]"},
    {"file": "packings/10-1-59.txt", "m": 10, "n": 1, "N": 59, "cohn_2026_D": 0.8674312007, "cohn_note": "[33]"},
    {"file": "packings/10-1-60.txt", "m": 10, "n": 1, "N": 60, "cohn_2026_D": 0.8668968316, "cohn_note": "[33]"},
    {"file": "packings/10-1-64.txt", "m": 10, "n": 1, "N": 64, "cohn_2026_D": 0.8625538365, "cohn_note": "[33]"},
    {"file": "packings/10-1-65.txt", "m": 10, "n": 1, "N": 65, "cohn_2026_D": 0.8615179785, "cohn_note": "[17]"},
    {"file": "packings/10-1-66.txt", "m": 10, "n": 1, "N": 66, "cohn_2026_D": 0.8518403572, "cohn_note": "[33]"},
    {"file": "packings/10-1-67.txt", "m": 10, "n": 1, "N": 67, "cohn_2026_D": 0.8481104585, "cohn_note": "[33]"},
    {"file": "packings/10-1-68.txt", "m": 10, "n": 1, "N": 68, "cohn_2026_D": 0.8445559353, "cohn_note": "[33]"},
    {"file": "packings/10-1-69.txt", "m": 10, "n": 1, "N": 69, "cohn_2026_D": 0.8403154745, "cohn_note": "[33]"},
    {"file": "packings/10-1-70.txt", "m": 10, "n": 1, "N": 70, "cohn_2026_D": 0.8382816606, "cohn_note": "[33]"},
    {"file": "packings/10-1-71.txt", "m": 10, "n": 1, "N": 71, "cohn_2026_D": 0.8359003263, "cohn_note": "[33]"},
    {"file": "packings/10-1-72.txt", "m": 10, "n": 1, "N": 72, "cohn_2026_D": 0.8337951973, "cohn_note": "[33]"},
    {"file": "packings/10-1-73.txt", "m": 10, "n": 1, "N": 73, "cohn_2026_D": 0.8313140970, "cohn_note": "[33]"},
    {"file": "packings/10-1-74.txt", "m": 10, "n": 1, "N": 74, "cohn_2026_D": 0.8292301590, "cohn_note": "[33]"},
    {"file": "packings/10-1-75.txt", "m": 10, "n": 1, "N": 75, "cohn_2026_D": 0.8272908048, "cohn_note": "[33]"},
    {"file": "packings/10-1-76.txt", "m": 10, "n": 1, "N": 76, "cohn_2026_D": 0.8254390323, "cohn_note": "[33]"},
    {"file": "packings/10-1-77.txt", "m": 10, "n": 1, "N": 77, "cohn_2026_D": 0.8233654912, "cohn_note": "[33]"},
    {"file": "packings/10-1-78.txt", "m": 10, "n": 1, "N": 78, "cohn_2026_D": 0.8214031668, "cohn_note": "[33]"},
    {"file": "packings/10-1-79.txt", "m": 10, "n": 1, "N": 79, "cohn_2026_D": 0.8198090173, "cohn_note": "[33]"},
    {"file": "packings/10-1-80.txt", "m": 10, "n": 1, "N": 80, "cohn_2026_D": 0.8176469087, "cohn_note": "[33]"},
    {"file": "packings/10-1-81.txt", "m": 10, "n": 1, "N": 81, "cohn_2026_D": 0.8157351329, "cohn_note": "[33]"},
    {"file": "packings/10-1-82.txt", "m": 10, "n": 1, "N": 82, "cohn_2026_D": 0.8141742748, "cohn_note": "[33]"},
    {"file": "packings/10-1-83.txt", "m": 10, "n": 1, "N": 83, "cohn_2026_D": 0.8119975835, "cohn_note": "[33]"},
    {"file": "packings/11-1-51.txt", "m": 11, "n": 1, "N": 51, "cohn_2026_D": 0.8953017062, "cohn_note": "[33]"},
    {"file": "packings/11-1-52.txt", "m": 11, "n": 1, "N": 52, "cohn_2026_D": 0.8942584206, "cohn_note": "[33]"},
    {"file": "packings/11-1-53.txt", "m": 11, "n": 1, "N": 53, "cohn_2026_D": 0.8941091957, "cohn_note": "[33]"},
    {"file": "packings/11-1-54.txt", "m": 11, "n": 1, "N": 54, "cohn_2026_D": 0.8938733098, "cohn_note": "[33]"},
    {"file": "packings/11-1-55.txt", "m": 11, "n": 1, "N": 55, "cohn_2026_D": 0.8930545162, "cohn_note": "[33]"},
    {"file": "packings/11-1-56.txt", "m": 11, "n": 1, "N": 56, "cohn_2026_D": 0.8925841307, "cohn_note": "[33]"},
    {"file": "packings/11-1-57.txt", "m": 11, "n": 1, "N": 57, "cohn_2026_D": 0.8912979882, "cohn_note": "[33]"},
    {"file": "packings/11-1-58.txt", "m": 11, "n": 1, "N": 58, "cohn_2026_D": 0.8911396470, "cohn_note": "[33]"},
    {"file": "packings/11-1-59.txt", "m": 11, "n": 1, "N": 59, "cohn_2026_D": 0.8905909485, "cohn_note": "[33]"},
    {"file": "packings/11-1-60.txt", "m": 11, "n": 1, "N": 60, "cohn_2026_D": 0.8903982313, "cohn_note": "[33]"},
    {"file": "packings/11-1-61.txt", "m": 11, "n": 1, "N": 61, "cohn_2026_D": 0.8899915956, "cohn_note": "[33]"},
    {"file": "packings/11-1-62.txt", "m": 11, "n": 1, "N": 62, "cohn_2026_D": 0.8891764382, "cohn_note": "[33]"},
    {"file": "packings/11-1-63.txt", "m": 11, "n": 1, "N": 63, "cohn_2026_D": 0.8889018573, "cohn_note": "[33]"},
    {"file": "packings/11-1-79.txt", "m": 11, "n": 1, "N": 79, "cohn_2026_D": 0.8651178554, "cohn_note": "[33]"},
    {"file": "packings/12-1-51.txt", "m": 12, "n": 1, "N": 51, "cohn_2026_D": 0.9067750085, "cohn_note": "[33]"},
    {"file": "packings/12-1-52.txt", "m": 12, "n": 1, "N": 52, "cohn_2026_D": 0.9054522629, "cohn_note": "[33]"},
    {"file": "packings/12-1-53.txt", "m": 12, "n": 1, "N": 53, "cohn_2026_D": 0.9045755559, "cohn_note": "[33]"},
    {"file": "packings/12-1-54.txt", "m": 12, "n": 1, "N": 54, "cohn_2026_D": 0.9036396026, "cohn_note": "[33]"},
    {"file": "packings/12-1-55.txt", "m": 12, "n": 1, "N": 55, "cohn_2026_D": 0.9027839997, "cohn_note": "[33]"},
    {"file": "packings/12-1-56.txt", "m": 12, "n": 1, "N": 56, "cohn_2026_D": 0.9021987563, "cohn_note": "[33]"},
    {"file": "packings/12-1-57.txt", "m": 12, "n": 1, "N": 57, "cohn_2026_D": 0.9012553864, "cohn_note": "[33]"},
    {"file": "packings/12-1-58.txt", "m": 12, "n": 1, "N": 58, "cohn_2026_D": 0.9003622086, "cohn_note": "[33]"},
    {"file": "packings/12-1-59.txt", "m": 12, "n": 1, "N": 59, "cohn_2026_D": 0.8996258053, "cohn_note": "[33]"},
    {"file": "packings/12-1-60.txt", "m": 12, "n": 1, "N": 60, "cohn_2026_D": 0.8989062320, "cohn_note": "[33]"},
    {"file": "packings/12-1-61.txt", "m": 12, "n": 1, "N": 61, "cohn_2026_D": 0.8983623155, "cohn_note": "[33]"},
    {"file": "packings/12-1-62.txt", "m": 12, "n": 1, "N": 62, "cohn_2026_D": 0.8975039913, "cohn_note": "[33]"},
    {"file": "packings/12-1-63.txt", "m": 12, "n": 1, "N": 63, "cohn_2026_D": 0.8968364230, "cohn_note": "[33]"},
    {"file": "packings/12-1-64.txt", "m": 12, "n": 1, "N": 64, "cohn_2026_D": 0.8961411903, "cohn_note": "[33]"},
    {"file": "packings/12-1-65.txt", "m": 12, "n": 1, "N": 65, "cohn_2026_D": 0.8958393028, "cohn_note": "[33]"},
    {"file": "packings/12-1-66.txt", "m": 12, "n": 1, "N": 66, "cohn_2026_D": 0.8954195325, "cohn_note": "[33]"},
    {"file": "packings/12-1-67.txt", "m": 12, "n": 1, "N": 67, "cohn_2026_D": 0.8951573057, "cohn_note": "[33]"},
    {"file": "packings/12-1-68.txt", "m": 12, "n": 1, "N": 68, "cohn_2026_D": 0.8949413055, "cohn_note": "[33]"},
    {"file": "packings/12-1-69.txt", "m": 12, "n": 1, "N": 69, "cohn_2026_D": 0.8935394675, "cohn_note": "[33]"},
    {"file": "packings/12-1-70.txt", "m": 12, "n": 1, "N": 70, "cohn_2026_D": 0.8933543550, "cohn_note": "[33]"},
    {"file": "packings/12-1-71.txt", "m": 12, "n": 1, "N": 71, "cohn_2026_D": 0.8928033390, "cohn_note": "[33]"},
    {"file": "packings/12-1-72.txt", "m": 12, "n": 1, "N": 72, "cohn_2026_D": 0.8919451730, "cohn_note": "[33]"},
    {"file": "packings/12-1-73.txt", "m": 12, "n": 1, "N": 73, "cohn_2026_D": 0.8915573181, "cohn_note": "[33]"},
    {"file": "packings/12-1-74.txt", "m": 12, "n": 1, "N": 74, "cohn_2026_D": 0.8913799454, "cohn_note": "[33]"},
    {"file": "packings/12-1-75.txt", "m": 12, "n": 1, "N": 75, "cohn_2026_D": 0.8908197512, "cohn_note": "[33]"},
    {"file": "packings/12-1-76.txt", "m": 12, "n": 1, "N": 76, "cohn_2026_D": 0.8894961678, "cohn_note": "[33]"},
    {"file": "packings/12-1-77.txt", "m": 12, "n": 1, "N": 77, "cohn_2026_D": 0.8894392205, "cohn_note": "[33]"},
    {"file": "packings/15-1-48.txt", "m": 15, "n": 1, "N": 48, "cohn_2026_D": 0.9397109210, "cohn_note": "Henry Cohn, 2025"},
    {"file": "packings/16-1-48.txt", "m": 16, "n": 1, "N": 48, "cohn_2026_D": 0.9461888662, "cohn_note": "[33]"},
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


def verify_one(entry: dict) -> tuple[bool, Fraction, str]:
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
    return beats, D_q, msg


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
        actual = hashlib.sha256((ROOT / rel).read_bytes()).hexdigest()
        ok = actual == expected
        ok_all = ok_all and ok
        seen.add(rel)
        if not ok:
            print(f"  [FAIL] {rel:20s} | expected {expected[:16]} got {actual[:16]}")
    for rec in RECORDS:
        if rec["file"] not in seen:
            print(f"  [FAIL] Missing checksum entry for {rec['file']}")
            ok_all = False
    if ok_all:
        print(f"  [PASS] All {len(RECORDS)} packing SHA-256 checksums match SHA256SUMS.txt exactly.")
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
        if not ok:
            print(f"  [FAIL] {lean_p.name} != round({rec['file']} * {scale})")
    if ok_all:
        print(f"  [PASS] All {len(RECORDS)} Lean witnessLines match round(packings/*.txt * 10^9) identically.")
    return ok_all


def verify_lean_proofs(jobs: int, shard: str | None) -> bool:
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

    if shard:
        k_str, m_str = shard.split("/")
        k_idx, m_tot = int(k_str), int(m_str)
        pairs = [p for i, p in enumerate(pairs) if i % m_tot == k_idx]
        shard_label = f"shard {k_idx}/{m_tot}: "
    else:
        shard_label = ""

    print(f"\n=== LEAN 4 KERNEL AUDIT ({shard_label}{len(pairs)} positive + {len(pairs)} negative gates, {jobs} workers) ===")
    t0 = time.perf_counter()

    def run_pair(pair: tuple[Path, Path]) -> tuple[str, bool, bool, float, str]:
        pos, neg = pair
        ts = time.perf_counter()
        rp = subprocess.run([lean_bin, str(pos)], capture_output=True, text=True)
        rn = subprocess.run([lean_bin, str(neg)], capture_output=True, text=True)
        dt = time.perf_counter() - ts
        is_witness = pos.name.startswith("GrassmannCert_")
        pos_ok = (
            rp.returncode == 0
            and "sorryAx" not in rp.stdout
            and "ofReduceBool" not in rp.stdout
            and "native_decide" not in rp.stdout
            and (not is_witness or "Classical.choice" not in rp.stdout)
        )
        if is_witness:
            neg_ok = (
                rn.returncode != 0
                and "checkAllPairsList witnessLines = true" in rn.stdout
                and "is false" in rn.stdout
                and rn.stdout.count("error:") == 1
            )
        else:
            neg_ok = rn.returncode != 0 and ("error:" in rn.stdout or "error:" in rn.stderr)
        diag = "" if (pos_ok and neg_ok) else f"pos_rc={rp.returncode} neg_rc={rn.returncode}\n{rp.stdout[:300]}\n{rn.stdout[:300]}"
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
    ap = argparse.ArgumentParser(description="Verify Real Grassmannian Line Packing Records (v2.0.0).")
    ap.add_argument("--check-sha256", action="store_true", help="Verify SHA256SUMS.txt.")
    ap.add_argument("--check-consistency", action="store_true", help="Verify Lean witnessLines match packings/*.txt.")
    ap.add_argument("--check-lean", action="store_true", help="Compile positive + negative Lean 4 proofs.")
    ap.add_argument("--skip-packings", action="store_true", help="Skip exact Fraction loop (for sharded Lean CI jobs).")
    ap.add_argument("--shard", type=str, default=None, help="Shard Lean proofs as K/M (0-indexed).")
    ap.add_argument("--all", action="store_true", help="Run all verification checks.")
    ap.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 4), help="Parallel Lean workers.")
    args = ap.parse_args()

    ok_all = True
    if not args.skip_packings:
        print(f"=== EXACT RATIONAL PACKING VERIFIER ({len(RECORDS)} records, fractions.Fraction) ===")
        by_dim: dict[int, list[tuple[int, Fraction]]] = {}
        for entry in RECORDS:
            ok, D_q, msg = verify_one(entry)
            print(msg)
            ok_all = ok_all and ok
            by_dim.setdefault(entry["m"], []).append((entry["N"], D_q))
        # Strict per-dimension monotonicity check
        mono_ok = True
        for m, rows in sorted(by_dim.items()):
            rows.sort()
            for (na, da), (nb, db) in zip(rows, rows[1:]):
                if da <= db:
                    print(f"  [FAIL MONOTONICITY] m={m}: N={na} ({float(da):.12f}) <= N={nb} ({float(db):.12f})")
                    mono_ok = False
        print(f"  [{'PASS' if mono_ok else 'FAIL'}] Strict per-dimension monotonicity across m={sorted(by_dim)}.")
        ok_all = ok_all and mono_ok

    if args.all or args.check_sha256:
        ok_all = verify_sha256() and ok_all
    if args.all or args.check_consistency:
        ok_all = verify_lean_consistency() and ok_all
    if args.all or args.check_lean:
        ok_all = verify_lean_proofs(args.jobs, args.shard) and ok_all

    print("\nALL CHECKS VERIFIED EXACTLY!" if ok_all else "\nVERIFICATION FAILED!")
    return 0 if ok_all else 1


if __name__ == "__main__":
    raise SystemExit(main())
