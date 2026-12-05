# Issue #25 audit run 336 — current-tip CI and metadata reconciliation

- **Run date:** 2026-12-05
- **Audited tip:** 36e845e796e08edcadb4c76cadb176a5f9f6d952
- **Issue:** #25 — repository-wide consistency audit without rewriting historical evidence
- **Method:** read-only inspection of issue state/comments, repository metadata and permissions, latest commits, README.md, versions/VERSIONS.md, docs/EVIDENCE-PRESERVATION.md, exact-tip workflow runs/jobs, and combined-status API. This record is append-only.

## Issue and repository state

- Issue #25 remains **open**.
- Issue title/body and acceptance criteria were inspected without modification.
- Repository default branch: `main`; visibility: public; archived: false.
- Connected GitHub permissions report `admin=true`, `maintain=true`, `push=true`, `triage=true`, `pull=true`.
- Latest audited commit remains `36e845e796e08edcadb4c76cadb176a5f9f6d952` with message `audit(#25): append run 335 current-tip CI and metadata reconciliation`.
- Historical audit files and prior provenance were not rewritten.

## Exact-tip workflow results

For commit `36e845e796e08edcadb4c76cadb176a5f9f6d952`:

- **secret-scan**, run `1170`: **failure**. Gitleaks self-test passed; current-checkout scan failed. The workflow intentionally withholds raw findings and requires maintainer-local private inspection.
- **contour self-tests**, run `1192`: **failure** overall. Python 3.13 tests passed; Python 3.11 tests failed at the `link-checker contract (repo URL kinds classify correctly)` step; `reproduce` passed. The previous run-level summary is not treated as a blanket pass.
- **devsecops**, run `1153`: **failure** in `static-qa`; `dependency-policy` and `json-schema-qa` passed; `release-asset-validation` was skipped.
- **hard-v6 scoring contracts**, run `999`: **failure** at `link integrity`; substantive contour gate, frozen-bank/scorer pins, independent re-score, and corrected plain-D reproducibility passed; later steps were skipped.
- **combined-status API** returned `statuses=[]`. This is recorded as an evidence gap, not as a passing result.

## Bounded action taken

No source-level remediation was applied. A new append-only audit record is being added because the observed failures include security-sensitive private findings and workflow/link-contract failures for which owner-approved remediation is not established by public evidence.

This preserves historical benchmark/result bytes, frozen prompt banks, security policy, scanner allowlisting, workflow semantics, production settings, repository metadata, and Git history.

## Remaining acceptance gaps

1. Maintainer-local disposition for the private `secret-scan` report.
2. Owner-approved diagnosis/remediation or documented acceptance of the `contour self-tests` Python 3.11 link-checker failure.
3. Owner-approved diagnosis/remediation or documented acceptance of `devsecops/static-qa` failure.
4. Owner-approved handling of the `hard-v6` link-integrity failure.
5. Exhaustive repository-wide inventory/coverage boundary.
6. Contradiction matrix and owner-question closure.
7. Revision-by-revision provenance/disposition.
8. Clean exact-tip verification package after any approved correction.

**Disposition:** Issue #25 stays open. No completion email is authorized or sent. Automation remains enabled because acceptance is not independently verified.
