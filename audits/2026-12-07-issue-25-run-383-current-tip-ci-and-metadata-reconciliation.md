# Issue #25 bounded audit — run 383

- Observation date (UTC): 2026-12-07
- Issue: #25 — repository-wide consistency audit without rewriting historical evidence
- Issue state before write: open
- Audited tip: `08ccc4f5f080d93db4c22d41db4c07aed35fe132`
- Scope: issue status/comments, latest audited commit, current documentation/preservation policy, repository metadata/permissions, exact-tip CI by event, and legacy combined status.

## Exact-tip CI evidence

For `08ccc4f5f080d93db4c22d41db4c07aed35fe132`:

- `secret-scan` run `47895538001`: failure
- `hard-v6 scoring contracts` run `47895537217`: failure
- `devsecops` run `47895537279`: success
- `contour self-tests` run `47895537257`: success
- matching `pull_request` runs: none returned
- matching `schedule` runs: none returned
- legacy combined status: `statuses=[]`; retained as an evidence gap, not treated as pass.

## Preservation and disposition

This record is append-only. No historical audit file, frozen benchmark/result bytes, security policy, workflow semantics, production setting, or Git history was deleted or silently rewritten. Raw `secret-scan` findings are not reproduced here.

Acceptance remains incomplete. Unresolved items include: approved/maintainer handling for failing checks; independently demonstrated repository-wide content coverage; contradiction matrix and owner-question closure; revision-by-revision provenance/disposition; and a clean exact-tip verification package.

Rationale: preserve the observed state first, distinguish missing/empty CI evidence from success, and keep #25 open until independently verified completion.
