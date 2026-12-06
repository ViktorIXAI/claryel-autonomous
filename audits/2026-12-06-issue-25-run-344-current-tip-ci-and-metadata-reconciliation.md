# Issue #25 bounded audit — run 344

- Observation date: 2026-12-06
- Reviewed tip: `757d406e54abe6ffe6929a8f840fdf44418cbcdd`
- Scope: issue status, latest commits, README.md, versions/VERSIONS.md, docs/EVIDENCE-PRESERVATION.md, current GitHub metadata/permissions, append-only audit inventory, exact-tip push workflow runs/jobs/failed-job logs, scheduled-run lookup, and legacy combined-status API.
- Preservation: append-only audit record only. No historical audit, benchmark/result bytes, frozen task banks, security policy, scanner allowlist, workflow semantics, production settings, repository metadata, or Git history was rewritten.

## Repository and metadata

- Issue #25 remains open.
- Latest audited commit before this record is run-343 commit `757d406e54abe6ffe6929a8f840fdf44418cbcdd`.
- README and policy documents continue to state dated/historical scope and do not claim exhaustive fresh verification.
- Legacy combined-status endpoint for the reviewed tip returned `statuses=[]`; this remains an evidence gap, not a passing CI result.
- Scheduled-run lookup for the reviewed tip returned no runs; this is not interpreted as pass or fail.

## Exact-tip push workflow evidence

For `757d406e54abe6ffe6929a8f840fdf44418cbcdd`:

- `secret-scan`, run `47607122478` (#1178): **failure**. Gitleaks self-test passed; current-checkout scan failed. Public logs report sanitized file/path findings only and explicitly require a maintainer to run `scripts/security/secret_scan.py` locally and inspect the private report. No raw secret values were published.
- `contour self-tests`, run `47607122453` (#1200): **failure** in Python 3.13 link-integrity step after 189 links across 715 Markdown files; the failing URL was `README.md -> https://www.linkedin.com/in/viktor-khudiakov-44a5447b` with HTTP 429. Python 3.11 passed link integrity and the full contract; `reproduce` passed.
- `hard-v6 scoring contracts`, run `47607122388` (#1007): **failure** at link integrity for the same HTTP 429; earlier contour, bank, frozen-pin, independent re-score, and corrected plain-D steps passed; later steps were skipped.
- `devsecops`, run `47607122434` (#1161): **failure** in `static-qa`; `dependency-policy` and `json-schema-qa` passed; `release-asset-validation` was skipped. Public log shows the failing command was the aggregate `python3 scripts/qa/docs_policy.py --push`; no destructive change was inferred from this aggregate failure alone.

## Disposition

No source-level remediation was applied. A safe owner-approved disposition is still not established for the private secret-scan findings, the transport-sensitive LinkedIn HTTP 429, or the `static-qa` aggregate failure. Issue #25 remains open.

Remaining acceptance gaps:
1. maintainer-local private disposition for `secret-scan`;
2. owner-approved diagnosis/remediation or documented acceptance for the HTTP 429/link-integrity failure;
3. owner-approved diagnosis/remediation or documented acceptance for `static-qa`;
4. exhaustive repository-wide content/metadata coverage boundary;
5. contradiction matrix and owner-question closure;
6. revision-by-revision provenance/disposition;
7. clean exact-tip verification package after any approved correction.

This record intentionally does not infer completion from partial CI success, does not expose sensitive scan output, and does not alter historical evidence.
