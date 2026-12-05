# Issue #25 bounded audit — run 327

- Review timestamp: 2026-12-05T13:09:45+01:00 (Europe/Rome); UTC equivalent 2026-12-05T12:09:45Z.
- Audited repository tip: `7589b09c248846c5be5c571a69bbd7e0cd75ea08`.
- Issue #25 state at review: **open**.
- Scope checked: issue status/comments, latest commits, README.md, versions/VERSIONS.md, docs/EVIDENCE-PRESERVATION.md, exact-tip push workflows, job steps, and combined-status API.
- Latest audited commit before this append-only record: `7589b09c248846c5be5c571a69bbd7e0cd75ea08`.

## Exact-tip CI evidence

- `contour self-tests`, run `1183`: **failure** in `tests (3.13)` at `link integrity (all markdown references resolve)`; `reproduce` passed, `tests (3.11)` was cancelled after the same gate, and the link-checker contract was skipped.
- `hard-v6 scoring contracts`, run `990`: **failure** at `link integrity`; the substantive contour contracts, bank/dedup guard, frozen pins, independent re-score, and corrected plain-D reproducibility steps passed; the link-checker contract and later adopted-line map were skipped.
- `devsecops`, run `1144`: **failure** in `static-qa`; `dependency-policy` and `json-schema-qa` passed; release-asset validation was skipped.
- `secret-scan`, run `1161`: **failure** at `Scan current checkout`; scanner self-test passed, report-all-branches was skipped, and the sanitized-summary step also failed. Raw findings are intentionally not published by the workflow and therefore require maintainer-local inspection.
- Combined-status API returned `statuses=[]`; recorded as an evidence gap, not as a passing result.

## Evidence-preserving disposition

No source-level correction was safe to apply from the public evidence available in this run. No historical audit file, benchmark/result material, security policy, scanner allowlist, workflow semantics, or production setting was changed. This record is append-only and exists to preserve the exact tip, workflow run identifiers, job-step boundaries, and unresolved uncertainty without rewriting earlier audit records.

## Acceptance state

Issue #25 remains open. Independent completion is not established because the exact-tip verification package still contains failed CI, the secret-scan disposition is not maintainer-local verified, the repository-wide inventory/coverage boundary and contradiction matrix are not independently closed, owner questions remain unresolved, and revision-by-revision provenance/disposition is not complete.

Completion email and automation disablement are not triggered.
