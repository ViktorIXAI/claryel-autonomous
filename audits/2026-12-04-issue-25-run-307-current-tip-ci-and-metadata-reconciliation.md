# Issue #25 bounded audit — run 307

- Observation date: 2026-12-04
- Audited tip: `3adce1cac4ceb412a7793e6bdeec6ef1d65e4a1a`
- Issue state: open
- Scope: current issue status, latest commits, current-facing documentation/version records, repository metadata context, prior audit trail, exact-tip push CI and available job logs.
- Preservation: no historical material, benchmark rows, frozen bank/scorer, security policy, workflow semantics, or production settings changed.

## Exact-tip CI evidence

- `contour self-tests`, run `47369159536`: failed in both Python 3.13 and 3.11 at the external-link step only. Each run checked 189 links across 677 Markdown files and reported one result: `README.md` LinkedIn URL returned HTTP 429. Prior fixer, contract, bank sanity, and privacy-boundary steps passed; reproduce job passed.
- `hard-v6 scoring contracts`, run `47369159619`: substantive contract, bank-shape, duplicate-audit, frozen-bank/scorer, independent re-score, and corrected plain-D reproducibility steps passed; link-integrity failed on the same HTTP 429 and the dependent link-checker contract was skipped.
- `devsecops`, run `47369159409`: success.
- `secret-scan`, run `47369158841`: failed current-checkout scan with 11 findings, all `absolute_local_path|metadata`, `credential_like: 0`, and 18 pinned vendored-metadata exceptions. The workflow intentionally withholds raw findings and requires maintainer-local inspection.

## Disposition

No source-level correction is justified by this run. Replacing the LinkedIn URL, changing HTTP-429 semantics, or altering secret-scan allowlisting without owner/maintainer-approved evidence could hide a real issue or change CI/security semantics. The current evidence package is therefore incomplete, not green.

## Remaining acceptance gaps

- maintainer-local disposition for the 11 path-bearing findings;
- owner-approved handling for the HTTP 429 transport result;
- clean exact-tip verification package;
- exhaustive repository-wide content audit and contradiction/owner-question closure;
- revision-by-revision provenance/disposition mapping.

This file is append-only and records observation, uncertainty, and rationale without rewriting prior history.
