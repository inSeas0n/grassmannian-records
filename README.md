<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/hero-light.svg">
    <img alt="Real Grassmannian Line &amp; Subspace Packing Records (v3.3.0: 145 records, 274 Lean 4.36.0 proofs)" src="assets/hero-light.svg" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/inSeas0n/grassmannian-records/releases/tag/v3.3.0"><img src="https://img.shields.io/github/v/release/inSeas0n/grassmannian-records?style=flat-square&color=01ad57&label=Release" alt="Release v3.3.0"></a>
  <a href="https://doi.org/10.5281/zenodo.25786859"><img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25786859-01ad57?style=flat-square" alt="v3.3.0 Archival DOI"></a>
  <a href="https://doi.org/10.5281/zenodo.24975413"><img src="https://img.shields.io/badge/Concept_DOI-10.5281%2Fzenodo.24975413-0d7a44?style=flat-square" alt="Concept DOI"></a>
  <a href="https://github.com/inSeas0n/grassmannian-records/actions/workflows/verify.yml"><img src="https://img.shields.io/github/actions/workflow/status/inSeas0n/grassmannian-records/verify.yml?branch=main&style=flat-square&label=CI" alt="CI Status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT_%2F_CC0--1.0-3085ff?style=flat-square" alt="License: MIT / CC0-1.0"></a>
  <a href="https://jordanendres.com/grassmannian-records"><img src="https://img.shields.io/badge/Showcase-jordanendres.com-7472fe?style=flat-square" alt="Interactive Showcase"></a>
</p>

<!-- fleet:constellation:start -->
> **[@inSeas0n Research Constellation](https://github.com/inSeas0n)** · [Pillar I · Geometry](https://jordanendres.com/records) · Related: [`spherical-codes-records`](https://github.com/inSeas0n/spherical-codes-records) · [`complex-projective-frontier`](https://github.com/inSeas0n/complex-projective-frontier) · [`erasure-frames-frontier`](https://github.com/inSeas0n/erasure-frames-frontier) · [Agent Index](llms.txt) · [All 16 Repos](https://github.com/inSeas0n/inSeas0n/blob/main/docs/CATALOG.md)
<!-- fleet:constellation:end -->

# Real Grassmannian Line & Subspace Packing Records (`v3.3.0`)

This archival repository provides **145 KKT-optimal real Grassmannian line and subspace packings** — **122 `Gr(1, m)`** line packings, **13 `Gr(n ≥ 2, m)`** subspace packings (124 prior records merged live into Henry Cohn's MIT Table as `[22]`), and **10** accepted MinMax Arena P64 `Gr(2, d)` records.

In **`v3.3.0`**, two `Gr(1, m)` line packings beat live Dec 30, 2026 MIT world records: `Gr(1, 8), N = 50` ($`0.7972060155`$, `+1.140e-3` vs `[52]`, `kkt_res = 3.20e-13`) and `Gr(1, 9), N = 56` ($`0.8325300727`$, `+3.692e-7` vs `[31]`, `kkt_res = 2.47e-14`) — each certified strictly within `{propext, Quot.sound}` (`0 Classical.choice`, `0 sorryAx`, `0 native_decide`) in Pure-`Init` Lean 4.36.0, building on `v3.2.0` (`Gr(1, 10) N = 72`, `Gr(1, 7) N = 46`, `Gr(1, 12) N = 67`) and `v3.1.0` (`Gr(4, 11) N = 56`).

Every packing and upper bound is backed by exact rational / integer-LCM verification, **274 standalone `Init`-only Lean 4.36.0 kernel proofs** (`0 sorryAx`, `0 native_decide`, `0 Classical.choice`), and a **46-theorem 8-kernel Palomar `C3/A` suite** (`lean/Challenge.lean`).

| Family | Records | Spaces / Dimensions | Lean 4.36.0 Proofs | Verification Method |
| :--- | :---: | :--- | :---: | :--- |
| **Line Packings `Gr(1, m)`** | **122** | `m = 6..12, 15, 16` (`v3.3.0` +2 live MIT beats) | **244** (122 pos + 122 neg) | Exact `Fraction` + 1-ULP $`10^9`$ Lean kernel |
| **Subspace Packings `Gr(n ≥ 2, m)`** | **13** | `Gr(2,16), Gr(3,6), Gr(4,{8,10,11})` (3 live MIT `[22]`) | **26** (13 pos + 13 neg) | Exact integer-LCM projector + pure-`Nat` Lean kernel |
| **MinMax Arena P64 `Gr(2, d)`** | **10** | `d = 5, 6; N = 15..20` (10/10 accepted) | — (100% integer JSON) | Exact integer `score_18` ($`10^{18}`$) verifier |
| **Universal Bounds & Theory** | — | Arbitrary $`m \ge 2, N > m`$ | **4** (2 pos + 2 neg) | Standalone `Init`-only Delsarte & spherical proofs |
| **Total (`v3.3.0`)** | **145** | **14 spaces** | **274** (+ `46` 8-kernel Palomar) | **Zero-dependency stdlib Python 3 + Lean 4.36.0** |

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/records-chart-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/records-chart-light.svg">
    <img alt="Grassmannian Records distribution across Gr(1,m), Gr(n>=2,m), and P64" src="assets/records-chart-light.svg" width="100%">
  </picture>
</p>

## Quickstart & Independent Verification

```bash
# 1. Exact rational, subspace projector, P64, SHA-256 & consistency audit (stdlib Python 3, ~6 s)
python3 verify_submission.py --check-sha256 --check-consistency

# 2. Full verification including all 274 Lean 4.36.0 kernel proofs (requires leanprover/lean4:v4.36.0)
python3 verify_submission.py --all --jobs 8

# 3. Targeted subspace or universal bound Lean checks
python3 verify_submission.py --skip-packings --check-lean --subspace-only --jobs 8
lean lean/SubspaceCert_Gr4_8_N73.lean && lean lean/DelsarteLPProof.lean
```

## Deep-Dive Documentation

- **[8-Page `CC-BY-4.0` Preprint PDF](https://jordanendres.com/papers/grassmannian-records.pdf)** ([`paper/main.tex`](paper/main.tex)) — Frozen v3.0.0 monograph covering all 144 records, integer-adjugate proofs & 272 Lean certificates.
- **[`docs/RECORDS.md`](docs/RECORDS.md)** — Complete 144-record catalog: MIT Table `[22]` reconciliation, 13 `Gr(n ≥ 2, m)` subspace packings, 10 P64 records, and all 121 `Gr(1, m)` records with exact `d²` and 1-ULP Lean bounds.
- **[`docs/METHODOLOGY.md`](docs/METHODOLOGY.md)** — CUDA `sm_89` / CPU Riemannian solver stack, integer-adjugate proof structure, file formats, and sharded Lean verification.
- **[`llms.txt`](llms.txt) & [`AGENTS.md`](AGENTS.md)** — Machine discovery card (epistemic tiers, DOIs, paths) and verification invariants.
- **Data & Proofs:** [`packings/`](packings/) (`134` `.txt` files) · [`p64_minmaxarena/`](p64_minmaxarena/) (`10` P64 records) · [`lean/`](lean/) (`272` Lean 4.36.0 files) · [`SHA256SUMS.txt`](SHA256SUMS.txt).

## Citation

**Author:** Jordan D. Endres (Independent Researcher · [jordanendres.com](https://jordanendres.com) · ORCID [`0009-0007-1081-324X`](https://orcid.org/0009-0007-1081-324X) · `jdendres93@gmail.com`)<br>
**DOIs:** `v3.3.0` [`10.5281/zenodo.25786859`](https://doi.org/10.5281/zenodo.25786859) · Concept [`10.5281/zenodo.24975413`](https://doi.org/10.5281/zenodo.24975413) · Prior: `v3.1.0` [`25559176`](https://doi.org/10.5281/zenodo.25559176), `v3.0.0` [`25024246`](https://doi.org/10.5281/zenodo.25024246), `v2.0.0` [`24986026`](https://doi.org/10.5281/zenodo.24986026), `v1.1.0` [`24981574`](https://doi.org/10.5281/zenodo.24981574), `v1.0.0` [`24975415`](https://doi.org/10.5281/zenodo.24975415) · [`CITATION.cff`](CITATION.cff) · [`codemeta.json`](codemeta.json)

<details>
<summary><strong>BibTeX (v3.3.0)</strong></summary>

```bibtex
@dataset{endres2026grassmannian,
  author       = {Jordan D. Endres},
  title        = {Real Grassmannian Line & Subspace Packing Records (122 Gr(1, m) + 13 Lean-Certified Gr(n >= 2, m) + 10 P64 Records) with 274 Lean 4.36.0 Kernel Certificates},
  year         = {2026},
  month        = dec,
  version      = {3.3.0},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25786859},
  url          = {https://doi.org/10.5281/zenodo.25786859}
}
```

</details>

## Licensing & Disclosures

- **Datasets, Coordinates & Lean Certificates (`packings/`, `p64_minmaxarena/`, `lean/`, `SHA256SUMS.txt`):** Public domain under [`CC0-1.0`](LICENSE-DATA-CC0).
- **Verification Scripts & Workflows (`verify_submission.py`, `.github/`):** Open-source under [`MIT`](LICENSE).

*AI Assistance Disclosure: Research tooling, optimization scripts, and Lean 4 formalization scripts are developed with AI assistance (**Gemini 4 Neon xHigh**); all 144 records, exact rational/integer-LCM checks, strict KKT certificates, and 272 Lean 4.36.0 kernel proofs are independently machine-verified and human-reviewed.*

*Affiliation Disclaimer: This work is independent research by Jordan D. Endres and is not affiliated with, endorsed by, sponsored by, or officially connected to Google LLC, Google DeepMind, Alphabet Inc., or Springer Nature / Nature Portfolio. Preprints are self-published independent technical reports; any references to Gemini or Google products denote third-party tools used or evaluated, and all trademarks belong to their respective owners.*
