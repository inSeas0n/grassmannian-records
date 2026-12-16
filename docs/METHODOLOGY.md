# Methodology, Solver Architecture & Formal Certification

Extended methodology and formal proof architecture offloaded from [`../README.md`](../README.md).

## Discovery & KKT-Saturation Solver Stack

Line and subspace packings were discovered and KKT-saturated using a custom native CUDA (`sm_89`, NVIDIA RTX 4070 Ti SUPER) + CPU Riemannian solver stack:

- **Global Riemannian Search:** FP32/FP64 Grassmannian geodesic L-BFGS and Flash-LogSumExp annealing over chordal squared distance $`d_c^2(P_i, P_j) = n - \operatorname{tr}(P_i P_j)`$.
- **Minimax Jamming:** Exact-simplicial Augmented Lagrangian minimax jamming to maximize minimum pairwise chordal distance and remove monotonicity inversions across adjacent $`N`$.
- **KKT Polishing:** Stiefel QR-gauge Sequential LP, over-constrained Newton–KKT, and primal-dual interior-point polishing achieving `kkt_res` down to `1.16e-14` (`Gr(n ≥ 2, m)`) and `108/121` full Maxwell rank (`rank == dof`) across `Gr(1, m)` (with the remaining `13/121` strictly KKT-optimal on rigid self-stressed backbones).
- **Diophantine Quantization (P64):** 45-digit arbitrary-precision decimal Newton–KKT plus LLL Diophantine quantization to exact 9-decimal integer 2-plane bases verified at scale $`10^{18}`$.

## Lean 4.36.0 Kernel Proof Architecture (272 Standalone Proofs)

All 272 Lean files in [`../lean/`](../lean/) compile strictly under `leanprover/lean4:v4.36.0` using **pure `Init` only** (`0` Mathlib imports, `0` `sorryAx`, `0` `native_decide`, `0` `Classical.choice`):

- **242 `Gr(1, m)` Line Packing Certificates (`121` pos + `121` neg):** Exact rational coordinate bounds scaled by $`10^9`$ with 1-ULP tight companion negative controls (`GrassmannCert_d{m}_N{N}.lean` / `_Neg.lean`) that must fail compilation.
- **26 `Gr(n ≥ 2, m)` Subspace Certificates (`13` pos + `13` neg):** Pure-`Nat` shifted-projector certificates (`SubspaceCert_Gr{n}_{m}_N{N}.lean` / `_Neg.lean`) proving the exact integer-adjugate projector identity:

```math
P_i = \det(W_i W_i^{\top})^{-1} W_i^{\top} \operatorname{adj}(W_i W_i^{\top}) W_i
```

- **4 Universal Theoretical Bound Proofs (`2` pos + `2` neg):**
  - [`../lean/DelsarteLPProof.lean`](../lean/DelsarteLPProof.lean) & [`../lean/DelsarteLPNeg.lean`](../lean/DelsarteLPNeg.lean): universal arbitrary-dimension 2nd-level Delsarte–Levenshtein upper bound for $`m \\ge 2, N > m`$.
  - [`../lean/SphericalTheoryProof.lean`](../lean/SphericalTheoryProof.lean) & [`../lean/SphericalTheoryNeg.lean`](../lean/SphericalTheoryNeg.lean): core spherical and projective coding bounds.

## File Formats & Sharded Verification

- **DSpace@MIT Coordinate Format (`packings/{m}-{n}-{N}.txt`):** `N * n` lines × `m` comma-separated IEEE-754 float64 entries, zero headers.
- **MinMax Arena P64 Format (`p64_minmaxarena/{instanceId}.json`):** Exact 9-decimal integer 2-plane bases with public receipts in [`../p64_minmaxarena/p64_summary.json`](../p64_minmaxarena/p64_summary.json).
- **Partial-Dataset Checksums (`SHA256SUMS.txt`):** Scoped strictly to the archival dataset records (`145` entries in `packings/` and `p64_minmaxarena/`), audited by `verify_submission.py --check-sha256`.

```bash
# Audit only the 26 Gr(n >= 2, m) subspace Lean proofs
python3 verify_submission.py --skip-packings --check-lean --subspace-only --jobs 8

# Audit any 1/10 CI shard (0/10 .. 9/10)
python3 verify_submission.py --skip-packings --check-lean --shard 0/10 --jobs 4

# Direct single-file Lean 4.36.0 kernel checks
lean lean/SubspaceCert_Gr3_6_N17.lean
lean lean/SubspaceCert_Gr4_8_N73.lean
lean lean/DelsarteLPProof.lean
```
