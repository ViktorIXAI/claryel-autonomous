# Issue #25 bounded audit run 329 — current-tip CI and metadata reconciliation

- **Review time (UTC):** 2026-12-05T15:04:34Z
- **Issue:** #25 remains open.
- **Audited tip before this append-only record:** f90ebf1f680d76d953a362c932fd1e7a54ceb4fd
- **Repository:** public; default branch `main`; connector-reported owner permission remains administrative.

## Evidence inspected

- Issue #25 status and latest comments; issue is open.
- Latest commit metadata and diff for the previous audit append.
- Current `README.md`, `versions/VERSIONS.md`, and `docs/EVIDENCE-PRESERVATION.md`.
- Exact-tip push workflow runs, job steps, and failed-job logs for the audited tip.
- Combined-status API; no status entries were returned.

## Exact-tip workflow results

- `secret-scan`, run 1163: **failure**. Scanner self-test passed. Current-checkout scan failed; the workflow withheld raw findings and explicitly requires a maintainer-local private inspection.
- `contour self-tests`, run 1185: **failure** in Python 3.13 at link integrity. It checked 189 links across 700 Markdown files and reported `README.md` → LinkedIn HTTP 429. Reproduce passed; Python 3.11 link integrity passed, but the later link-checker contract was cancelled.
- `devsecops`, run 1146: **failure** in `static-qa`; dependency-policy and JSON-schema validation passed.
- `hard-v6 scoring contracts`, run 992: **failure** at link integrity for the same LinkedIn HTTP 429. Substantive contour contracts, frozen-pin checks, independent re-score, and corrected plain-D reproducibility passed; later checks were skipped.
- Combined-status API returned `statuses=[]`; recorded as an evidence gap, not as passing CI.

## Preservation and scope

No historical audit file, benchmark/result data, frozen prompt bank, security policy, scanner allowlist, workflow semantics, production setting, or Git history was rewritten. No source-level correction was made: the available public evidence does not establish a safe owner-approved remediation for the secret-scan, HTTP 429, or static-QA findings.

## Remaining acceptance gaps

1. Maintainer-local disposition for secret-scan findings.
2. Owner-approved diagnosis/remediation for the LinkedIn HTTP 429/link-integrity failure.
3. Owner-approved diagnosis/remediation for the static-QA failure.
4. Exhaustive repository-wide inventory/coverage boundary.
5. Contradiction matrix and owner-question closure.
6. Revision-by-revision provenance/disposition.
7. Clean exact-tip verification package after any approved correction.

**Decision:** keep issue #25 open; do not send completion email; do not disable the automation.
