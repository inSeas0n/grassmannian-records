<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/hero-light.svg">
    <img alt="Real Grassmannian Line &amp; Subspace Packing Records (v3.1.0: 144 records, 272 Lean 4.36.0 proofs)" src="assets/hero-light.svg" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/inSeas0n/grassmannian-records/releases/tag/v3.1.0"><img src="https://img.shields.io/github/v/release/inSeas0n/grassmannian-records?style=flat-square&color=01ad57&label=Release" alt="Release v3.1.0"></a>
  <a href="https://doi.org/10.5281/zenodo.24975413"><img src="https://img.shields.io/badge/Concept_DOI-10.5281%2Fzenodo.24975413-01ad57?style=flat-square" alt="Concept DOI"></a>
  <a href="https://github.com/inSeas0n/grassmannian-records/actions/workflows/verify.yml"><img src="https://img.shields.io/github/actions/workflow/status/inSeas0n/grassmannian-records/verify.yml?branch=main&style=flat-square&label=CI" alt="CI Status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT_%2F_CC0--1.0-3085ff?style=flat-square" alt="License: MIT / CC0-1.0"></a>
  <a href="https://jordanendres.com/grassmannian-records"><img src="https://img.shields.io/badge/Showcase-jordanendres.com-7472fe?style=flat-square" alt="Interactive Showcase"></a>
</p>

<!-- fleet:constellation:start -->
> **[@inSeas0n Research Constellation](https://github.com/inSeas0n)** · [Pillar I · Geometry](https://jordanendres.com/records) · Related: [`spherical-codes-records`](https://github.com/inSeas0n/spherical-codes-records) · [`complex-projective-frontier`](https://github.com/inSeas0n/complex-projective-frontier) · [`erasure-frames-frontier`](https://github.com/inSeas0n/erasure-frames-frontier) · [Agent Index](llms.txt) · [All 16 Repos](https://github.com/inSeas0n/inSeas0n/blob/main/docs/CATALOG.md)
<!-- fleet:constellation:end -->

# Real Grassmannian Line & Subspace Packing Records (`v3.1.0`)

This archival repository provides **144 KKT-optimal real Grassmannian line and subspace packings** — including **124 records merged live into Henry Cohn's MIT Table as ref `[22]`** (`121` `Gr(1, m)` + `3` `Gr(4, m)`), `10` archival `Gr(n ≥ 2, m)` witnesses, and `10` accepted MinMax Arena P64 `Gr(2, d)` records. In **`v3.1.0`**, `Gr(4, 11), N = 56` reclaims the world record at exact rational $`d_c^2 = 2.591475391287\ldots`$ (`+2.64e-7` strictly above B. Meadows' live MIT table `2.5914751274`, `1,513/1,513` KKT-stressed contacts, `0` rattlers).

Every packing and universal upper bound is backed by exact rational / integer-LCM verification, **272 standalone `Init`-only Lean 4.36.0 kernel proofs** (`0 sorryAx`, `0 native_decide`, `0 Classical.choice`), and a **46-theorem 5-kernel Palomar Lake suite** (`lean/Challenge.lean`, replayed across Lean 4.36.0, `leanchecker-paranoid`, `nanoda_bin`, `con-leche`, and `con-ron`).

| Family | Records | Spaces / Dimensions | Lean 4.36.0 Proofs | Verification Method |
| :--- | :---: | :--- | :---: | :--- |
| **Line Packings `Gr(1, m)`** | **121** | `m = 6..12, 15, 16` (121/121 MIT `[22]`) | **242** (121 pos + 121 neg) | Exact `Fraction` + 1-ULP $`10^9`$ Lean kernel |
| **Subspace Packings `Gr(n ≥ 2, m)`** | **13** | `Gr(2,16), Gr(3,6), Gr(4,{8,10,11})` (3 live MIT `[22]`) | **26** (13 pos + 13 neg) | Exact integer-LCM projector + pure-`Nat` Lean kernel |
| **MinMax Arena P64 `Gr(2, d)`** | **10** | `d = 5, 6; N = 15..20` (10/10 accepted) | — (100% integer JSON) | Exact integer `score_18` ($`10^{18}`$) verifier |
| **Universal Bounds & Theory** | — | Arbitrary $`m \ge 2, N > m`$ | **4** (2 pos + 2 neg) | Standalone `Init`-only Delsarte & spherical proofs |
| **Total (`v3.1.0`)** | **144** | **14 spaces** | **272** (+ `46` 5-kernel Palomar) | **Zero-dependency stdlib Python 3 + Lean 4.36.0** |

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/records-chart-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/records-chart-light.svg">
    <img alt="Grassmannian Records v3.0.0 distribution across 9 Gr(1,m) dimensions, 13 Gr(n>=2,m) subspaces, and 10 MinMax Arena P64 records" src="assets/records-chart-light.svg" width="100%">
  </picture>
</p>

## Quickstart & Independent Verification

```bash
# 1. Exact rational, subspace projector, P64, SHA-256 & consistency audit (stdlib Python 3, ~6 s)
python3 verify_submission.py --check-sha256 --check-consistency

# 2. Full verification including all 272 Lean 4.36.0 kernel proofs (requires leanprover/lean4:v4.36.0)
python3 verify_submission.py --all --jobs 8

# 3. Targeted subspace or universal bound Lean checks
python3 verify_submission.py --skip-packings --check-lean --subspace-only --jobs 8
lean lean/SubspaceCert_Gr4_8_N73.lean && lean lean/DelsarteLPProof.lean
```

## Deep-Dive Documentation

- **[8-Page `CC-BY-4.0` Preprint PDF](https://jordanendres.com/papers/grassmannian-records.pdf)** ([`paper/main.tex`](paper/main.tex)) — Full v3.0.0 monograph covering all 144 records, integer-adjugate proofs & 272 Lean certificates.
- **[`docs/RECORDS.md`](docs/RECORDS.md)** — Complete 144-record catalog: live MIT Table `[22]` reconciliation, all 13 `Gr(n ≥ 2, m)` subspace packings, all 10 P64 records, dimension summary, and all 121 `Gr(1, m)` records with exact rational `d²` and 1-ULP Lean bounds.
- **[`docs/METHODOLOGY.md`](docs/METHODOLOGY.md)** — CUDA `sm_89` / CPU Riemannian solver stack, exact integer-adjugate projector proof structure, file formats, and sharded Lean verification guide.
- **[`llms.txt`](llms.txt) & [`AGENTS.md`](AGENTS.md)** — Machine discovery card (epistemic tiers, DOIs, key paths) and agent verification invariants.
- **Data & Proofs:** [`packings/`](packings/) (`134` DSpace@MIT `.txt` files) · [`p64_minmaxarena/`](p64_minmaxarena/) (`10` P64 records + summary) · [`lean/`](lean/) (`272` Lean 4.36.0 files) · [`SHA256SUMS.txt`](SHA256SUMS.txt) (dataset-scoped).

## Citation

**Author:** Jordan D. Endres (Independent Researcher · [jordanendres.com](https://jordanendres.com) · ORCID [`0009-0007-1081-324X`](https://orcid.org/0009-0007-1081-324X) · `jdendres93@gmail.com`)<br>
**DOIs:** Concept [`10.5281/zenodo.24975413`](https://doi.org/10.5281/zenodo.24975413) · Prior versions: `v3.0.0` [`25024246`](https://doi.org/10.5281/zenodo.25024246), `v2.0.0` [`24986026`](https://doi.org/10.5281/zenodo.24986026), `v1.1.0` [`24981574`](https://doi.org/10.5281/zenodo.24981574), `v1.0.0` [`24975415`](https://doi.org/10.5281/zenodo.24975415) · Metadata: [`CITATION.cff`](CITATION.cff) · [`codemeta.json`](codemeta.json)

<details>
<summary><strong>BibTeX (v3.1.0)</strong></summary>

```bibtex
@dataset{endres2026grassmannian,
  author       = {Jordan D. Endres},
  title        = {Real Grassmannian Line & Subspace Packing Records (121 Gr(1, m) + 13 Lean-Certified Gr(n >= 2, m) + 10 P64 Records) with 272 Lean 4.36.0 Kernel Certificates},
  year         = {2026},
  month        = dec,
  version      = {3.1.0},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.24975413},
  url          = {https://doi.org/10.5281/zenodo.24975413}
}
```

</details>

## Licensing & Disclosures

- **Datasets, Coordinates & Lean Certificates (`packings/`, `p64_minmaxarena/`, `lean/`, `SHA256SUMS.txt`):** Public domain under [`CC0-1.0`](LICENSE-DATA-CC0).
- **Verification Scripts & Workflows (`verify_submission.py`, `.github/`):** Open-source under [`MIT`](LICENSE).

*AI Assistance Disclosure: Research tooling, optimization scripts, and Lean 4 formalization scripts are developed with AI assistance (**Gemini 4 Neon xHigh**); all 144 records, exact rational/integer-LCM checks, strict KKT certificates, and 272 Lean 4.36.0 kernel proofs are independently machine-verified and human-reviewed.*

*Affiliation Disclaimer: This work is independent research by Jordan D. Endres and is not affiliated with, endorsed by, sponsored by, or officially connected to Google LLC, Google DeepMind, Alphabet Inc., or Springer Nature / Nature Portfolio. Preprints are self-published independent technical reports; any references to Gemini or Google products denote third-party tools used or evaluated, and all trademarks belong to their respective owners.*
