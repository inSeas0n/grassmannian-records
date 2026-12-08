# Real Grassmannian Line Packing Records (`n = 1`, 12 New Records)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24975415.svg)](https://doi.org/10.5281/zenodo.24975415)
[![Verify Packings & Lean 4.36.0 Proofs](https://github.com/inSeas0n/grassmannian-records/actions/workflows/verify.yml/badge.svg)](https://github.com/inSeas0n/grassmannian-records/actions/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

**Author:** Jordan D. Endres (Independent Researcher — [jordanendres.com](https://jordanendres.com), [@inSeas0n](https://github.com/inSeas0n), `jdendres93@gmail.com`)  
**Release:** `v1.0.0` (December 8, 2026) · **Zenodo DOI:** [`10.5281/zenodo.24975415`](https://doi.org/10.5281/zenodo.24975415) (Concept DOI: [`10.5281/zenodo.24975413`](https://doi.org/10.5281/zenodo.24975413))

---

## Overview

This archival repository provides **12 improved real Grassmannian line packings** ($n = 1$ subspaces in $\mathbb{R}^m$, equivalently antipodal spherical codes of size $2N$ on $S^{m-1}$) that strictly improve upon the live December 8, 2026 entries of Henry Cohn's MIT Grassmannian packings table ([cohn.mit.edu/grassmannian/](https://cohn.mit.edu/grassmannian/)).

Every packing is accompanied by:
1. **Exact DSpace@MIT archive format (`packings/m-1-N.txt`)** — identical to [hdl.handle.net/1721.1/147005](https://hdl.handle.net/1721.1/147005): one unit vector per line, `m` comma-separated IEEE-754 float64 coordinates (`%.17g`), zero header lines, `max |‖vᵢ‖₂ - 1| ≤ 2.22e-16`, byte-for-byte pinned via [`SHA256SUMS.txt`](SHA256SUMS.txt).
2. **Zero-dependency exact rational verifier (`verify_submission.py`)** — standard-library Python 3 only (`fractions.Fraction`), checking exact squared chordal distance $d^2 = 1 - \max_{i < j} \langle v_i, v_j \rangle^2 / (\|v_i\|^2 \|v_j\|^2)$, SHA-256 sums, Lean witness rounding consistency, and Lean 4 kernel compilation.
3. **Standalone `Init`-only Lean 4.36.0 kernel proofs (`lean/`)** — zero Mathlib, zero `sorryAx`, zero `native_decide` (`Lean.ofReduceBool`), and zero `Classical.choice` on all 12 witness certificates:
   - **12 positive witness certificates (`GrassmannCert_d{m}_N{N}.lean`)** certifying exact witness cardinality (`witness_count`), row dimension soundness (`witness_dim` and indexed `witness_all_dim`, closing `dotList` truncation), strict norm positivity (`witness_all_nonzero`), all $\binom{N}{2}$ pairwise coherence bounds at scale $10^9$ (`witness_beats_cohn_2026`), and formal comparison against the 10-digit MIT table decimal (`bound_beats_cohn_table`).
   - **12 companion 1-ULP tight negative soundness gates (`GrassmannCert_d{m}_N{N}_Neg.lean`)** that tighten `certP` by `-1` ($10^{-12}$) and are **rejected by Lean's kernel**, proving every certified rational bound is sharp to the very last $10^{-12}$ digit of the integer witness.
   - **Universal & concrete Delsarte–Levenshtein upper bounds (`DelsarteLPProof.lean` + `DelsarteLPNeg.lean`)** certifying the universal arbitrary-dimension 2nd-level bound $d^2 \le \frac{(m-1)N}{(m+2)(N-m)}$ for all $m \ge 2, N > m$, sharpening every listed orthoplex bound and filling blank Bound cells for all 8D and 10D records (plus $E_8$ optimality at $(8, 1, 120)$ and $NR_{16}$ optimality at $(16, 1, 144)$).
   - **Core spherical coding theory (`SphericalTheoryProof.lean` + `SphericalTheoryNeg.lean`)** certifying arbitrary-dimension Cauchy–Schwarz, exact polar-facet covering bounds, exact homogenized Welch bounds, and antipodal Delsarte LP reduction.

---

## Summary of 12 New Records

| `(m, n, N)` | File | Prior MIT Table `d²` (Dec 8, 2026) | New `d²` (Exact Rational) | Gain `Δd²` | Lean 4 Certified Lower Bound (1-ULP tight) | Lean 4 Delsarte–Levenshtein Upper Bound |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `(8, 1, 56)` | [`8-1-56.txt`](packings/8-1-56.txt) | `0.7751086506` ([33]) | `0.775184302530` | `+0.0000756519` | `> 0.775184301605` | `≤ 49/60 = 0.8166666667` *(prior: 0.875)* |
| `(8, 1, 60)` | [`8-1-60.txt`](packings/8-1-60.txt) | `0.7642196488` ([33]) | `0.764475788254` | `+0.0002561395` | `> 0.764475787297` | `≤ 21/26 = 0.8076923077` *(prior: 0.875)* |
| `(8, 1, 64)` | [`8-1-64.txt`](packings/8-1-64.txt) | `0.7558588647` ([33]) | `0.756644438987` | `+0.0007855743` | `> 0.756644438108` | `≤ 4/5 = 0.8000000000` *(prior: 0.875)* |
| `(8, 1, 67)` | [`8-1-67.txt`](packings/8-1-67.txt) | `0.7519520329` ([33]) | `0.752466533070` | `+0.0005145002` | `> 0.752466532114` | `≤ 469/590 = 0.7949152542` *(prior: 0.875)* |
| `(8, 1, 68)` | [`8-1-68.txt`](packings/8-1-68.txt) | `0.7518166838` ([33]) | `0.752233947501` | `+0.0004172637` | `> 0.752233946509` | `≤ 119/150 = 0.7933333333` *(prior: 0.875)* |
| `(8, 1, 72)` | [`8-1-72.txt`](packings/8-1-72.txt) | `0.7504913975` ([33]) | `0.750592597300` | `+0.0001011998` | `> 0.750592596955` | `≤ 63/80 = 0.7875000000` *(blank)* |
| `(8, 1, 76)` | [`8-1-76.txt`](packings/8-1-76.txt) | `0.7500470209` ([33]) | `0.750093842311` | `+0.0000468214` | `> 0.750093841259` | `≤ 133/170 = 0.7823529412` *(blank)* |
| `(10, 1, 64)` | [`10-1-64.txt`](packings/10-1-64.txt) | `0.8625538365` ([33]) | `0.862555942220` | `+0.0000021057` | `> 0.862555941399` | `≤ 8/9 = 0.8888888889` *(prior: 0.900)* |
| `(11, 1, 56)` | [`11-1-56.txt`](packings/11-1-56.txt) | `0.8925841307` ([33]) | `0.892771483074` | `+0.0001873524` | `> 0.892771482931` | Welch: `0.9256198348` |
| `(12, 1, 60)` | [`12-1-60.txt`](packings/12-1-60.txt) | `0.8989062320` ([33]) | `0.899043710121` | `+0.0001374781` | `> 0.899043709430` | Welch: `0.9322033899` |
| `(12, 1, 63)` | [`12-1-63.txt`](packings/12-1-63.txt) | `0.8968364230` ([33]) | `0.897141723072` | `+0.0003053001` | `> 0.897141722640` | Welch: `0.9314516130` |
| `(12, 1, 64)` | [`12-1-64.txt`](packings/12-1-64.txt) | `0.8961411903` ([33]) | `0.896861711365` | `+0.0007205211` | `> 0.896861710565` | Welch: `0.9312169313` |

---

## Independent Verification

### 1. Exact Rational Check (Python 3 stdlib only, ~1 s)
```bash
python3 verify_submission.py --check-sha256 --check-consistency
```

### 2. Full Audit Including All 28 Lean 4.36.0 Kernel Proofs (~30 s)
Requires Lean 4.36.0 (`elan toolchain install leanprover/lean4:v4.36.0`):
```bash
python3 verify_submission.py --all
```

Or check any single Lean proof standalone:
```bash
lean lean/GrassmannCert_d8_N64.lean
lean lean/DelsarteLPProof.lean
lean lean/SphericalTheoryProof.lean
```

---

## Methodology & Attribution

Packings were discovered via multi-replica CUDA Riemannian L-BFGS with antipodal $\cosh$-LogSumExp annealing and basin-hopping on an NVIDIA RTX 4070 Ti SUPER, followed by Curvature-Corrected Sequential Linear Programming (CC-SLP) Maxwell jamming in float64 (SciPy HiGHS) and subset-inheritance cascading.

Optimization tooling and Lean 4 formalization scripts were developed with AI assistance (**Gemini 4 Neon xHigh**); all coordinates, exact rational checks, and Lean 4.36.0 kernel proofs are independently machine-verified and human-reviewed.

## Citation

See [`CITATION.cff`](CITATION.cff) for machine-readable citation metadata.
