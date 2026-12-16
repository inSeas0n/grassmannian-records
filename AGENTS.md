# grassmannian-records — Agent Build & Verification Invariants
<!-- governance: audience=agent authority=normative lifecycle=current mutation=human-approved -->

- **Primary Verification:** Run `python3 verify_submission.py --check-sha256 --check-consistency` before committing changes.
- **Lean Kernel Gate (`leanprover/lean4:v4.36.0`):** Run `python3 verify_submission.py --all --jobs 8`; forbid `sorry`, `admit`, `native_decide`, and custom axioms.
- **Partial Dataset Checksums:** Keep tracked text files LF-only (`\n`) and preserve `SHA256SUMS.txt` scoped to dataset records (do not run `--write-sha256sums`).
- **Zenodo Archival Safety:** Commit README/docs/SVG polish to `main` only; never mint a new release tag unless shipping a versioned scientific or code release.
- **Machine Index:** See `llms.txt` for epistemic tiers, exact paths, and DOI metadata.
