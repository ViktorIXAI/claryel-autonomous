# Issue #25 bounded audit — run 397

- Observation date: 2026-12-08 (UTC date; connector response did not expose a more precise audit timestamp).
- Issue: #25 — open.
- Audited pre-write tip: `b7bc2f49d63ac1f72d3ae446e8b5d6977c6679b5`.
- Repository: public, default branch `main`; authenticated owner permission: `admin`.
- Latest known prior audit commit: `b7bc2f49d63ac1f72d3ae446e8b5d6977c6679b5` (run 396).

## Current exact-tip CI evidence

For commit `b7bc2f49d63ac1f72d3ae446e8b5d6977c6679b5`:

| Workflow | Run | Conclusion |
|---|---:|---|
| contour self-tests | 1258 / 48022976163 | failure |
| secret-scan | 1237 / 48022976221 | failure |
| hard-v6 scoring contracts | 1065 / 48022976184 | success |
| devsecops | 1219 / 48022976023 | success |

Matching `pull_request` workflow runs: none returned.
Matching `schedule` workflow runs: none returned.
Legacy combined status: `statuses=[]` (preserved as an evidence gap, not treated as pass).

Raw secret-scan findings were not copied into this audit.

## Repository/documentation metadata checked

Checked issue state/comments, latest commit search, README, `docs/EVIDENCE-PRESERVATION.md`, `docs/documentation-policy.md`, `versions/VERSIONS.md`, repository metadata and permissions, and the append-only audit continuity. Existing historical material was not deleted or silently rewritten.

## Disposition

Issue #25 remains open. Acceptance is not met because exact-tip failing checks remain without an approved maintainer disposition, matching `pull_request` and `schedule` evidence is absent, repository-wide coverage and contradiction/owner-question closure are not independently verified, and a clean all-trigger verification package is not present.

This file is an append-only observation record. It does not alter historical benchmark results, frozen artifacts, security policy, or production settings.
