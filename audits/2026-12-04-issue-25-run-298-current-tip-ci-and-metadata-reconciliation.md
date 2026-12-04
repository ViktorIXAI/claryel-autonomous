# Issue #25 bounded audit — run 298

Observation date: 2026-12-04 (UTC timestamp available from commit metadata; exact tool observation time not independently recorded in this file).

## Scope

Rechecked issue #25 status and recent comments, repository metadata/permissions, latest commits, current-facing documentation, prior append-only audit records, and exact-tip push CI for current `main` tip `d8fa2b36726e1f30855f2972d3e34ce14c0cc199`.

## Current repository state

- Issue #25: open; acceptance not independently verified.
- Repository: public, default branch `main`, connected account has admin/maintain/push/pull/triage permissions.
- Latest audited commit: `d8fa2b36726e1f30855f2972d3e34ce14c0cc199`.
- Current README and policy documents continue to distinguish current-facing clarifications from historical evidence and state that independent replay/validation is not implied.
- `versions/VERSIONS.md` still has a chronology heading ending in `0.0.2.7` while its table includes `0.0.2.8`; this remains an unresolved documentation/version-provenance question, not a basis for a silent rewrite.

## Exact-tip CI

Workflow runs for push-triggered CI on the audited tip:

- `contour self-tests` run 1151: success.
- `secret-scan` run 1129: failure. Job steps show scanner self-test passed; current-checkout scan failed; sanitized-summary step failed as designed. Raw findings are not exposed by the workflow and still require maintainer-local review.
- `hard-v6 scoring contracts` run 958: failure at `link integrity`; preceding contract, duplicate-audit, frozen-bank/scorer, independent re-score, and corrected plain-D reproducibility steps passed. The link-checker contract was skipped after the failure.
- `devsecops` run 1112: `dependency-policy` and `json-schema-qa` passed; `static-qa` failed. Detailed step output is not available through the connected GitHub tool.

No source-level remediation is justified from this evidence alone. In particular, changing the link checker, suppressing secret-scan findings, or weakening static-QA would risk altering security/CI semantics without owner-approved diagnosis. No historical material, benchmark bank, raw result, security policy, or production setting was changed.

## Remaining acceptance gaps

- maintainer-local disposition of secret-scan findings;
- exact diagnosis and owner-approved remediation for link-integrity and static-QA failures;
- exhaustive repository-wide content audit, contradiction matrix closure, and owner-question closure;
- revision-by-revision provenance/disposition;
- independently clean exact-tip CI across all required workflows.

This record is append-only and evidence-preserving. Issue #25 remains open.
