# Issue #25 bounded audit — run 382

- Observation date (UTC): 2026-12-07
- Issue: #25 — repository-wide consistency audit without rewriting historical evidence
- Issue state before write: open
- Previous known tip: `1c32817d937347a3b3c8047838d86ef0067207dd`
- Scope: current issue metadata/comments, latest commits, README, `docs/EVIDENCE-PRESERVATION.md`, `docs/documentation-policy.md`, `versions/VERSIONS.md`, current repository metadata/permissions as exposed by connected GitHub tools, audit continuity, exact-tip CI, and legacy combined status.

## Exact-tip CI evidence

For `1c32817d937347a3b3c8047838d86ef0067207dd`:

- `contour self-tests` #1241 / run `47888275492`: failure
- `secret-scan` #1220 / run `47888275442`: failure
- `hard-v6 scoring contracts` #1048 / run `47888275373`: failure
- `devsecops` #1202 / run `47888275338`: success
- matching `pull_request` runs: none returned
- matching `schedule` runs: none returned
- legacy combined status: `statuses=[]`; retained as an evidence gap, not treated as pass.

## Preservation and disposition

This record is append-only. No historical audit file, frozen benchmark/result bytes, security policy, workflow semantics, production setting, or Git history was deleted or silently rewritten. Raw `secret-scan` findings are not reproduced here.

Acceptance remains incomplete. Unresolved items include: approved/maintainer handling for failing checks; independently demonstrated repository-wide content coverage; contradiction matrix and owner-question closure; revision-by-revision provenance/disposition; and a clean exact-tip verification package.

Rationale: preserve the observed state first, distinguish missing/empty CI evidence from success, and keep #25 open until independently verified completion.
