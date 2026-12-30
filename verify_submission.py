#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Zero-dependency verifier for Real Grassmannian Line & Subspace Packing Records
(v3.3.0: 122 Gr(1, m) line + 13 Gr(n >= 2, m) subspace + 10 P64 Gr(2, d) records,
and 274 standalone Init-only Lean 4.36.0 kernel proofs).

Standard library only (no NumPy/SciPy required). Verifies:
  1. Exact rational & integer-LCM packing integrity + strict per-(m, n) monotonicity (default):
     - All 121 n=1 line packings (`packings/{m}-1-{N}.txt`): exact shape, unit-norm accuracy
       (`max | ||v_i||_2 - 1 | < 1e-13`), verbatim `fractions.Fraction` squared chordal distance,
       strict improvement over the MIT Grassmannian packings table, and strict monotonicity.
     - All 13 Gr(n >= 2, m) subspace packings (`packings/{m}-{n}-{N}.txt`): exact `N*n x m`
       shape, orthonormality diagnostic, exact integer-LCM Gram determinant `d_i > 0`, adjugate
       identity `G_i A_i = d_i I_n`, trace `tr(P_i) = n`, exact rational squared chordal distance
       `D = n - max_{i<j} tr(P_i P_j)`, strict Cohn 10-digit floor (`exact_D > cohn + 10^-10`),
       and strict per-(m, n) monotonicity.
     - All 10 MinMax Arena P64 Gr(2, d) records (`p64_minmaxarena/*.json`): exact 100%-integer
       2-plane projector verification matching `score_18` and strictly beating `previousScoreValue`.
  2. SHA-256 archival integrity (`--check-sha256`):
     - Verifies all 145 data files (121 line + 13 subspace + 10 P64 JSONs + `p64_summary.json`)
       against `SHA256SUMS.txt`.
  3. Packing-to-Lean rounding consistency (`--check-consistency`):
     - Verifies every integer entry in all 121 `lean/GrassmannCert_d{m}_N{N}.lean` (`witnessLines`)
       and all 13 `lean/SubspaceCert_Gr{n}_{m}_N{N}.lean` (`f0..f{N-1}`) equals
       `round(Fraction(coord) * certScale)` of its corresponding `packings/*.txt` file.
  4. Lean 4.36.0 kernel verification (`--check-lean`, optional `--shard K/M`, `--subspace-only`):
     - Compiles all 136 positive proofs (`rc == 0`, zero `sorryAx`, zero `Lean.ofReduceBool`,
       zero `Classical.choice` on all 134 witness certificates) and all 136 companion negative
       soundness gates (`rc != 0`, 1-ULP tight single decision failure).
"""
from __future__ import annotations

import argparse
import hashlib
import itertools
import json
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
P64_SCALE_9 = 1_000_000_000
P64_SCORE_SCALE = 10**18

LINE_RECORDS = [
    {"file": "packings/6-1-58.txt", "m": 6, "n": 1, "N": 58, "cohn_2026_D": 0.6414242263, "cohn_note": "[33]"},
    {"file": "packings/6-1-61.txt", "m": 6, "n": 1, "N": 61, "cohn_2026_D": 0.6289417166, "cohn_note": "[33]"},
    {"file": "packings/6-1-64.txt", "m": 6, "n": 1, "N": 64, "cohn_2026_D": 0.6154352482, "cohn_note": "[33]"},
    {"file": "packings/6-1-67.txt", "m": 6, "n": 1, "N": 67, "cohn_2026_D": 0.6043811657, "cohn_note": "[33]"},
    {"file": "packings/6-1-68.txt", "m": 6, "n": 1, "N": 68, "cohn_2026_D": 0.6007348975, "cohn_note": "[33]"},
    {"file": "packings/6-1-76.txt", "m": 6, "n": 1, "N": 76, "cohn_2026_D": 0.5747915502, "cohn_note": "[33]"},
    {"file": "packings/7-1-46.txt", "m": 7, "n": 1, "N": 46, "cohn_2026_D": 0.7519775599, "cohn_note": "[29], live MIT table Dec 26 2026"},
    {"file": "packings/7-1-47.txt", "m": 7, "n": 1, "N": 47, "cohn_2026_D": 0.7506663685, "cohn_note": "[33]"},
    {"file": "packings/7-1-48.txt", "m": 7, "n": 1, "N": 48, "cohn_2026_D": 0.7501936737, "cohn_note": "[33]"},
    {"file": "packings/7-1-66.txt", "m": 7, "n": 1, "N": 66, "cohn_2026_D": 0.7105898150, "cohn_note": "[33]"},
    {"file": "packings/7-1-68.txt", "m": 7, "n": 1, "N": 68, "cohn_2026_D": 0.7012104644, "cohn_note": "[33]"},
    {"file": "packings/7-1-69.txt", "m": 7, "n": 1, "N": 69, "cohn_2026_D": 0.6999117561, "cohn_note": "[33]"},
    {"file": "packings/7-1-70.txt", "m": 7, "n": 1, "N": 70, "cohn_2026_D": 0.6958109923, "cohn_note": "[33]"},
    {"file": "packings/7-1-71.txt", "m": 7, "n": 1, "N": 71, "cohn_2026_D": 0.6938526939, "cohn_note": "[33]"},
    {"file": "packings/7-1-82.txt", "m": 7, "n": 1, "N": 82, "cohn_2026_D": 0.6789355537, "cohn_note": "[33]"},
    {"file": "packings/8-1-50.txt", "m": 8, "n": 1, "N": 50, "cohn_2026_D": 0.7960657951, "cohn_note": "[52], live MIT table Dec 30 2026"},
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
    {"file": "packings/9-1-56.txt", "m": 9, "n": 1, "N": 56, "cohn_2026_D": 0.8325297035, "cohn_note": "[31], live MIT table Dec 30 2026"},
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
    {"file": "packings/10-1-72.txt", "m": 10, "n": 1, "N": 72, "cohn_2026_D": 0.8339348176, "cohn_note": "[5], live MIT table Dec 26 2026"},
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
    {"file": "packings/12-1-67.txt", "m": 12, "n": 1, "N": 67, "cohn_2026_D": 0.8986152163, "cohn_note": "[5], live MIT table Dec 26 2026"},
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

# Backwards-compatible alias for external scripts importing RECORDS
RECORDS = LINE_RECORDS

SUBSPACE_RECORDS = [
    {"file": "packings/16-2-49.txt", "m": 16, "n": 2, "N": 49, "cohn_D_str": "1.7864578813", "cohn_note": "[33]"},
    {"file": "packings/6-3-17.txt", "m": 6, "n": 3, "N": 17, "cohn_D_str": "1.5937499980", "cohn_note": "unclear whether bound is tight; [33]"},
    {"file": "packings/8-4-31.txt", "m": 8, "n": 4, "N": 31, "cohn_D_str": "2.0666662978", "cohn_note": "[33]"},
    {"file": "packings/8-4-32.txt", "m": 8, "n": 4, "N": 32, "cohn_D_str": "2.0640165509", "cohn_note": "[33]"},
    {"file": "packings/8-4-33.txt", "m": 8, "n": 4, "N": 33, "cohn_D_str": "2.0612666210", "cohn_note": "[33]"},
    {"file": "packings/8-4-34.txt", "m": 8, "n": 4, "N": 34, "cohn_D_str": "2.0585559601", "cohn_note": "[33]"},
    {"file": "packings/8-4-35.txt", "m": 8, "n": 4, "N": 35, "cohn_D_str": "2.0555987956", "cohn_note": "[33]"},
    {"file": "packings/8-4-73.txt", "m": 8, "n": 4, "N": 73, "cohn_D_str": "1.9171480354", "cohn_note": "[33]"},
    {"file": "packings/10-4-51.txt", "m": 10, "n": 4, "N": 51, "cohn_D_str": "2.4455791360", "cohn_note": "[33]"},
    {"file": "packings/11-4-55.txt", "m": 11, "n": 4, "N": 55, "cohn_D_str": "2.5925557084", "cohn_note": "[33]"},
    {"file": "packings/11-4-56.txt", "m": 11, "n": 4, "N": 56, "cohn_D_str": "2.5914751274", "cohn_note": "B. Meadows, live MIT table Dec 2026"},
    {"file": "packings/11-4-57.txt", "m": 11, "n": 4, "N": 57, "cohn_D_str": "2.5901900548", "cohn_note": "[33]"},
    {"file": "packings/11-4-58.txt", "m": 11, "n": 4, "N": 58, "cohn_D_str": "2.5888208377", "cohn_note": "[33]"},
]


# ============================================================================
# Line Packings (n = 1): Exact Rational Verifier
# ============================================================================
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
            max_mu2_q = max(max_mu2_q, f)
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


# ============================================================================
# Subspace Packings (Gr(n >= 2, m)): Exact Integer-LCM Projector Verifier
# ============================================================================
def _mat_mul_int(A: list[list[int]], B: list[list[int]]) -> list[list[int]]:
    r, k, c = len(A), len(B), len(B[0])
    return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(c)] for i in range(r)]


def _mat_transpose_int(A: list[list[int]]) -> list[list[int]]:
    r, c = len(A), len(A[0])
    return [[A[i][j] for i in range(r)] for j in range(c)]


def _det_and_adj_int(G: list[list[int]]) -> tuple[int, list[list[int]]]:
    n = len(G)
    if n == 2:
        a, b = G[0][0], G[0][1]
        c, d = G[1][0], G[1][1]
        return a * d - b * c, [[d, -b], [-c, a]]
    if n == 3:
        g = G
        c00 = g[1][1] * g[2][2] - g[1][2] * g[2][1]
        c01 = -(g[1][0] * g[2][2] - g[1][2] * g[2][0])
        c02 = g[1][0] * g[2][1] - g[1][1] * g[2][0]
        c10 = -(g[0][1] * g[2][2] - g[0][2] * g[2][1])
        c11 = g[0][0] * g[2][2] - g[0][2] * g[2][0]
        c12 = -(g[0][0] * g[2][1] - g[0][1] * g[2][0])
        c20 = g[0][1] * g[1][2] - g[0][2] * g[1][1]
        c21 = -(g[0][0] * g[1][2] - g[0][2] * g[1][0])
        c22 = g[0][0] * g[1][1] - g[0][1] * g[1][0]
        det = g[0][0] * c00 + g[0][1] * c01 + g[0][2] * c02
        return det, [[c00, c10, c20], [c01, c11, c21], [c02, c12, c22]]
    if n == 4:
        def det3(sub: list[list[int]]) -> int:
            return (
                sub[0][0] * (sub[1][1] * sub[2][2] - sub[1][2] * sub[2][1])
                - sub[0][1] * (sub[1][0] * sub[2][2] - sub[1][2] * sub[2][0])
                + sub[0][2] * (sub[1][0] * sub[2][1] - sub[1][1] * sub[2][0])
            )

        cof = [[0] * 4 for _ in range(4)]
        for i in range(4):
            for j in range(4):
                minor = [[G[r][c] for c in range(4) if c != j] for r in range(4) if r != i]
                sgn = 1 if ((i + j) % 2 == 0) else -1
                cof[i][j] = sgn * det3(minor)
        det = sum(G[0][j] * cof[0][j] for j in range(4))
        adj = [[cof[j][i] for j in range(4)] for i in range(4)]
        return det, adj
    raise ValueError(f"Unsupported subspace dimension n={n}")


def parse_subspace_frames_fractions(path: Path, m: int, n: int, N: int) -> tuple[list[list[list[Fraction]]], float]:
    raw_lines = [ln.strip() for ln in path.read_text(encoding="utf-8").splitlines() if ln.strip()]
    if len(raw_lines) != N * n:
        raise ValueError(f"{path.name}: expected {N * n} lines, got {len(raw_lines)}")
    frames_q: list[list[list[Fraction]]] = []
    max_ortho_err = 0.0
    for i in range(N):
        frame_q: list[list[Fraction]] = []
        frame_f: list[list[float]] = []
        for a in range(n):
            ln = raw_lines[i * n + a]
            if ln.startswith("#"):
                raise ValueError(f"{path.name}: unexpected comment header on line {i * n + a + 1}")
            toks = [t.strip() for t in ln.split(",")]
            if len(toks) != m:
                raise ValueError(f"{path.name}: line {i * n + a + 1} expected {m} coords, got {len(toks)}")
            row_f = [float(t) for t in toks]
            if any(not math.isfinite(v) for v in row_f):
                raise ValueError(f"{path.name}: non-finite coordinate at frame {i} row {a}")
            row_q = [Fraction(t) for t in toks]
            frame_q.append(row_q)
            frame_f.append(row_f)
        for a in range(n):
            for b in range(a, n):
                dot = sum(frame_f[a][c] * frame_f[b][c] for c in range(m))
                max_ortho_err = max(max_ortho_err, abs(dot - (1.0 if a == b else 0.0)))
        frames_q.append(frame_q)
    return frames_q, max_ortho_err


def verify_one_subspace(entry: dict) -> tuple[bool, Fraction, str]:
    p = ROOT / entry["file"]
    m, n, N = entry["m"], entry["n"], entry["N"]
    frames_q, max_ortho_err = parse_subspace_frames_fractions(p, m, n, N)

    dets: list[int] = []
    diags: list[list[int]] = []
    offs: list[list[int]] = []

    for i, frame_q in enumerate(frames_q):
        lcm_den = 1
        for row_q in frame_q:
            for qv in row_q:
                lcm_den = math.lcm(lcm_den, qv.denominator)
        Wi = [[qv.numerator * (lcm_den // qv.denominator) for qv in row_q] for row_q in frame_q]
        WiT = _mat_transpose_int(Wi)
        Gi = _mat_mul_int(Wi, WiT)
        di, Ai = _det_and_adj_int(Gi)
        if di <= 0:
            raise ValueError(f"{p.name}: frame {i} rank-deficient (det={di})")
        GA = _mat_mul_int(Gi, Ai)
        for a in range(n):
            for b in range(n):
                if GA[a][b] != (di if a == b else 0):
                    raise ValueError(f"{p.name}: frame {i} adjugate identity failed")
        Pt = _mat_mul_int(_mat_mul_int(WiT, Ai), Wi)
        if sum(Pt[r][r] for r in range(m)) != n * di:
            raise ValueError(f"{p.name}: frame {i} projector trace != n*det")
        dets.append(di)
        diags.append([Pt[r][r] for r in range(m)])
        offs.append([Pt[r][c] for r in range(m) for c in range(r + 1, m)])

    max_num, max_den = -1, 1
    for i in range(N):
        di, dgi, ofi = dets[i], diags[i], offs[i]
        for j in range(i + 1, N):
            dj, dgj, ofj = dets[j], diags[j], offs[j]
            num = sum(a * b for a, b in zip(dgi, dgj, strict=True)) + 2 * sum(
                a * b for a, b in zip(ofi, ofj, strict=True)
            )
            dd = di * dj
            if num * max_den > max_num * dd:
                max_num = num
                max_den = dd

    D_q = Fraction(n, 1) - Fraction(max_num, max_den)
    cohn_q = Fraction(entry["cohn_D_str"])
    cohn_floor = cohn_q + Fraction(1, 10**10)
    beats = D_q > cohn_floor and max_ortho_err < 1e-12
    delta = float(D_q - cohn_q)
    msg = (
        f"{entry['file']:20s} | Cohn={entry['cohn_D_str']:12s} | "
        f"ExactD={float(D_q):.12f} | dD={delta:+.10f} | max|ortho|={max_ortho_err:.2e} | "
        f"{'PASS' if beats else 'FAIL'}"
    )
    return beats, D_q, msg


# ============================================================================
# MinMax Arena P64 Gr(2, d) Records: Exact 100%-Integer Verifier
# ============================================================================
def _parse_decimal9_to_int(s: str) -> int:
    s = s.strip()
    neg = s.startswith("-")
    if neg:
        s = s[1:]
    if "." in s:
        whole_s, frac_s = s.split(".", 1)
        if len(frac_s) > 9:
            raise ValueError(f"Too many decimal places: {s}")
        val = int(whole_s or "0") * P64_SCALE_9 + int(frac_s.ljust(9, "0"))
    else:
        val = int(s) * P64_SCALE_9
    val = -val if neg else val
    if not (-P64_SCALE_9 <= val <= P64_SCALE_9):
        raise ValueError(f"Coordinate out of [-1, 1]: {s}")
    return val


def verify_p64_records() -> tuple[bool, list[str]]:
    p64_dir = ROOT / "p64_minmaxarena"
    summary_p = p64_dir / "p64_summary.json"
    print("\n=== MINMAX ARENA P64 Gr(2, d) EXACT INTEGER VERIFIER ===")
    if not summary_p.exists():
        print("  [FAIL] Missing p64_minmaxarena/p64_summary.json")
        return False, []

    records = json.loads(summary_p.read_text(encoding="utf-8"))
    ok_all = True
    rel_files = ["p64_minmaxarena/p64_summary.json"]
    for rec in records:
        iid = rec["instanceId"]
        d = int(rec["d"])
        n_planes = int(rec["n"])
        expected_score = int(rec["score_18"])
        prev_score = int(rec["submission"]["response"]["previousScoreValue"])
        rel = f"p64_minmaxarena/{iid}.json"
        rel_files.append(rel)
        ans = json.loads((ROOT / rel).read_text(encoding="utf-8"))
        subs = ans["subspaces"]
        if len(subs) != n_planes:
            print(f"  [FAIL] {iid}: expected {n_planes} planes, got {len(subs)}")
            ok_all = False
            continue

        dets: list[int] = []
        diags: list[list[int]] = []
        offs: list[list[int]] = []
        for plane in subs:
            if len(plane) != 2 or len(plane[0]) != d or len(plane[1]) != d:
                raise ValueError(f"{iid}: invalid plane shape")
            u = [_parse_decimal9_to_int(x) for x in plane[0]]
            v = [_parse_decimal9_to_int(x) for x in plane[1]]
            g00 = sum(a * a for a in u)
            g01 = sum(a * b for a, b in zip(u, v, strict=True))
            g11 = sum(b * b for b in v)
            det = g00 * g11 - g01 * g01
            if det <= 0:
                raise ValueError(f"{iid}: rank-deficient 2-plane")
            dets.append(det)
            diags.append([g11 * u[r] * u[r] - 2 * g01 * u[r] * v[r] + g00 * v[r] * v[r] for r in range(d)])
            offs.append(
                [
                    g11 * u[r] * u[c] - g01 * (u[r] * v[c] + v[r] * u[c]) + g00 * v[r] * v[c]
                    for r in range(d)
                    for c in range(r + 1, d)
                ]
            )

        best_num, best_den = -1, 1
        for i in range(n_planes):
            di, dgi, ofi = dets[i], diags[i], offs[i]
            for j in range(i + 1, n_planes):
                num = sum(a * b for a, b in zip(dgi, diags[j], strict=True)) + 2 * sum(
                    a * b for a, b in zip(ofi, offs[j], strict=True)
                )
                den = di * dets[j]
                if num * best_den > best_num * den:
                    best_num, best_den = num, den
        d2_num = 2 * best_den - best_num
        score_18 = (d2_num * P64_SCORE_SCALE) // best_den
        ok = score_18 == expected_score and score_18 > prev_score
        ok_all = ok_all and ok
        print(
            f"  {iid:16s} | Gr(2,{d}) N={n_planes:2d} | score_18={score_18} | "
            f"prev={prev_score} | +{score_18 - prev_score} | {'PASS' if ok else 'FAIL'}"
        )
    return ok_all, rel_files


# ============================================================================
# SHA-256, Packing-to-Lean Consistency, and Lean 4.36.0 Kernel Audit
# ============================================================================
def verify_sha256() -> bool:
    sums_path = ROOT / "SHA256SUMS.txt"
    print("\n=== SHA-256 INTEGRITY CHECK ===")
    ok_all = True
    seen: set[str] = set()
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
            print(f"  [FAIL] {rel:32s} | expected {expected[:16]} got {actual[:16]}")

    required = [r["file"] for r in LINE_RECORDS] + [r["file"] for r in SUBSPACE_RECORDS]
    p64_sum = ROOT / "p64_minmaxarena" / "p64_summary.json"
    if p64_sum.exists():
        required.append("p64_minmaxarena/p64_summary.json")
        for rec in json.loads(p64_sum.read_text(encoding="utf-8")):
            required.append(f"p64_minmaxarena/{rec['instanceId']}.json")

    for rel in required:
        if rel not in seen:
            print(f"  [FAIL] Missing checksum entry for {rel}")
            ok_all = False
    if ok_all:
        print(f"  [PASS] All {len(required)} archival data SHA-256 checksums match SHA256SUMS.txt exactly.")
    return ok_all


def verify_lean_consistency() -> bool:
    print("\n=== PACKING-TO-LEAN ROUNDING CONSISTENCY CHECK ===")
    ok_all = True

    # 121 n=1 line certificates
    for rec in LINE_RECORDS:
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

        m_mat = re.search(r"def witnessLines : List \(List Int\) := \[(.*?)\n\]", txt, re.DOTALL)
        if not m_mat:
            print(f"  [FAIL] {lean_p.name}: missing witnessLines")
            ok_all = False
            continue
        rows_raw = re.findall(r"\[([^\[\]]+)\]", m_mat.group(1))
        rows = [[int(x.strip()) for x in r.split(",")] for r in rows_raw]
        expected = [[round(v * scale) for v in row] for row in vecs_q]
        if rows != expected:
            print(f"  [FAIL] {lean_p.name} != round({rec['file']} * {scale})")
            ok_all = False

    # 13 Gr(n >= 2, m) subspace certificates
    for rec in SUBSPACE_RECORDS:
        m, n, N = rec["m"], rec["n"], rec["N"]
        frames_q, _ = parse_subspace_frames_fractions(ROOT / rec["file"], m, n, N)
        lean_p = ROOT / "lean" / f"SubspaceCert_Gr{n}_{m}_N{N}.lean"
        txt = lean_p.read_text(encoding="utf-8")

        m_scale = re.search(r"def certScale : Nat := (\d+)", txt)
        if not m_scale:
            print(f"  [FAIL] {lean_p.name}: missing certScale")
            ok_all = False
            continue
        scale = int(m_scale.group(1))

        expected_order = "[" + ", ".join(f"f{i}" for i in range(N)) + "]"
        if f"def witnessFrames : List (List (List Int)) := {expected_order}" not in txt:
            print(f"  [FAIL] {lean_p.name}: witnessFrames order mismatch")
            ok_all = False
            continue

        for i in range(N):
            mo = re.search(rf"^def f{i} : List \(List Int\) := (.+)$", txt, re.MULTILINE)
            if not mo:
                print(f"  [FAIL] {lean_p.name}: missing def f{i}")
                ok_all = False
                break
            lean_frame = json.loads(mo.group(1))
            exp_frame = [[round(v * scale) for v in row] for row in frames_q[i]]
            if lean_frame != exp_frame:
                print(f"  [FAIL] {lean_p.name} frame f{i} != round({rec['file']} * {scale})")
                ok_all = False
                break

    if ok_all:
        print(
            f"  [PASS] All {len(LINE_RECORDS)} line certs and all {len(SUBSPACE_RECORDS)} subspace certs "
            "match round(packings/*.txt * certScale) identically."
        )
    return ok_all


def verify_lean_proofs(jobs: int, shard: str | None, subspace_only: bool = False) -> bool:
    lean_bin = shutil.which("lean")
    if not lean_bin:
        print("\n[FAIL] `lean` executable not found on PATH.")
        return False

    lean_dir = ROOT / "lean"
    if subspace_only:
        pos_files = sorted(p for p in lean_dir.glob("SubspaceCert_*.lean") if not p.name.endswith("_Neg.lean"))
    else:
        pos_files = sorted(
            p
            for p in lean_dir.glob("*.lean")
            if not p.name.endswith("Neg.lean") and p.name not in {"Challenge.lean", "GrassmannianRecords.lean", "VerifyAxioms.lean"}
        )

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
        if pos.read_text(encoding="utf-8") == neg.read_text(encoding="utf-8"):
            return pos.name, False, False, 0.0, "Negative gate identical to positive proof"
        rp = subprocess.run([lean_bin, str(pos)], check=False, capture_output=True, text=True)
        rn = subprocess.run([lean_bin, str(neg)], check=False, capture_output=True, text=True)
        dt = time.perf_counter() - ts

        is_line = pos.name.startswith("GrassmannCert_")
        is_subspace = pos.name.startswith("SubspaceCert_")
        is_witness = is_line or is_subspace
        pos_out = rp.stdout + "\n" + rp.stderr
        neg_out = rn.stdout + "\n" + rn.stderr
        has_axioms = ("depends on axioms" in rp.stdout) or ("does not depend on any axioms" in rp.stdout)
        pos_ok = (
            rp.returncode == 0
            and has_axioms
            and "sorryAx" not in pos_out
            and "ofReduceBool" not in pos_out
            and "native_decide" not in pos_out
            and (not is_witness or "Classical.choice" not in pos_out)
        )
        timed_out = ("maximum number of heartbeats" in neg_out) or ("deterministic timeout" in neg_out)
        if is_line:
            neg_ok = (
                rn.returncode != 0
                and not timed_out
                and "checkAllPairsList witnessLines = true" in rn.stdout
                and "is false" in rn.stdout
                and rn.stdout.count("error:") == 1
            )
        elif is_subspace:
            neg_ok = (
                rn.returncode != 0
                and not timed_out
                and "checkAllNatPairs witnessProjs = true" in rn.stdout
                and "is false" in rn.stdout
                and rn.stdout.count("error:") == 1
            )
        else:
            neg_ok = rn.returncode != 0 and not timed_out and ("error:" in rn.stdout or "error:" in rn.stderr)
        diag = "" if (pos_ok and neg_ok) else f"pos_rc={rp.returncode} neg_rc={rn.returncode}\n{rp.stdout[:300]}\n{rn.stdout[:300]}"
        return pos.name, pos_ok, neg_ok, dt, diag

    ok_all = True
    with ThreadPoolExecutor(max_workers=jobs) as ex:
        for name, pos_ok, neg_ok, dt, diag in ex.map(run_pair, pairs):
            ok = pos_ok and neg_ok
            ok_all = ok_all and ok
            print(f"  [{'PASS' if ok else 'FAIL'}] {name:34s} | pos={pos_ok} neg={neg_ok} | {dt:5.2f}s")
            if diag:
                print("   ", diag)
    print(f"  Completed Lean 4 audit in {time.perf_counter() - t0:.1f}s.")
    return ok_all


def main() -> int:
    ap = argparse.ArgumentParser(description="Verify Real Grassmannian Line & Subspace Packing Records (v3.3.0).")
    ap.add_argument("--check-sha256", action="store_true", help="Verify SHA256SUMS.txt.")
    ap.add_argument("--check-consistency", action="store_true", help="Verify Lean witness frames/lines match packings/*.txt.")
    ap.add_argument("--check-lean", action="store_true", help="Compile positive + negative Lean 4 proofs.")
    ap.add_argument("--subspace-only", action="store_true", help="When combined with --check-lean, audit only SubspaceCert_*.lean.")
    ap.add_argument("--skip-packings", action="store_true", help="Skip exact Fraction/projector loops (for sharded Lean CI jobs).")
    ap.add_argument("--shard", type=str, default=None, help="Shard Lean proofs as K/M (0-indexed).")
    ap.add_argument("--all", action="store_true", help="Run all verification checks.")
    ap.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 4), help="Parallel Lean workers.")
    args = ap.parse_args()

    ok_all = True
    if not args.skip_packings:
        print(f"=== EXACT RATIONAL LINE PACKING VERIFIER ({len(LINE_RECORDS)} Gr(1, m) records, fractions.Fraction) ===")
        by_dim: dict[int, list[tuple[int, Fraction]]] = {}
        for entry in LINE_RECORDS:
            ok, D_q, msg = verify_one(entry)
            print(msg)
            ok_all = ok_all and ok
            by_dim.setdefault(entry["m"], []).append((entry["N"], D_q))
        mono_ok = True
        for m, rows in sorted(by_dim.items()):
            rows.sort()
            for (na, da), (nb, db) in itertools.pairwise(rows):
                if da <= db:
                    print(f"  [FAIL MONOTONICITY] Gr(1,{m}): N={na} ({float(da):.12f}) <= N={nb} ({float(db):.12f})")
                    mono_ok = False
        print(f"  [{'PASS' if mono_ok else 'FAIL'}] Strict per-dimension monotonicity across Gr(1, m), m={sorted(by_dim)}.")
        ok_all = ok_all and mono_ok

        print(f"\n=== EXACT INTEGER-LCM SUBSPACE PACKING VERIFIER ({len(SUBSPACE_RECORDS)} Gr(n >= 2, m) records) ===")
        by_mn: dict[tuple[int, int], list[tuple[int, Fraction]]] = {}
        for entry in SUBSPACE_RECORDS:
            ok, D_q, msg = verify_one_subspace(entry)
            print(msg)
            ok_all = ok_all and ok
            by_mn.setdefault((entry["m"], entry["n"]), []).append((entry["N"], D_q))
        sub_mono_ok = True
        for (m, n), rows in sorted(by_mn.items()):
            rows.sort()
            for (na, da), (nb, db) in itertools.pairwise(rows):
                if da <= db:
                    print(f"  [FAIL MONOTONICITY] Gr({n},{m}): N={na} ({float(da):.12f}) <= N={nb} ({float(db):.12f})")
                    sub_mono_ok = False
        print(f"  [{'PASS' if sub_mono_ok else 'FAIL'}] Strict per-(m, n) monotonicity across {sorted(by_mn)}.")
        ok_all = ok_all and sub_mono_ok

        p64_ok, _ = verify_p64_records()
        ok_all = ok_all and p64_ok

    if args.all or args.check_sha256:
        ok_all = verify_sha256() and ok_all
    if args.all or args.check_consistency:
        ok_all = verify_lean_consistency() and ok_all
    if args.all or args.check_lean:
        ok_all = verify_lean_proofs(args.jobs, args.shard, subspace_only=args.subspace_only) and ok_all

    print("\nALL CHECKS VERIFIED EXACTLY!" if ok_all else "\nVERIFICATION FAILED!")
    return 0 if ok_all else 1


if __name__ == "__main__":
    raise SystemExit(main())
