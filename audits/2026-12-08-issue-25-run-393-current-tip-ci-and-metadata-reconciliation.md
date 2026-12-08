# Issue #25 bounded audit — run 393

- Observation date: 2026-12-08 (UTC timestamp captured by automation runtime; repository evidence is preserved as observed)
- Issue: #25 remains open.
- Audited pre-write tip: `951c66939efb50a913c2e2cb452fd6bc41d4f033`
- Default branch: `main`
- Current repository metadata and permissions were rechecked. The repository remains public with default branch `main`; authenticated permissions include admin/push/maintain.
- Current README, `docs/EVIDENCE-PRESERVATION.md`, `docs/documentation-policy.md`, `versions/VERSIONS.md`, and the issue #25 audit continuity were re-read. No historical text was rewritten.

## Exact-tip Actions evidence

For tip `951c66939efb50a913c2e2cb452fd6bc41d4f033`, matching push-triggered runs were completed:

- contour self-tests #1252 / run 47995870299 — failure
- secret-scan #1231 / run 47995870255 — failure
- devsecops #1213 / run 47995870273 — failure
- hard-v6 scoring contracts #1059 / run 47995870350 — success

No matching `pull_request` runs were found.
No matching `schedule` runs were found.
The legacy combined-status endpoint returned `statuses=[]`; this remains an evidence gap, not a pass.

## Bounded correction and disposition

Added this new append-only audit record rather than modifying prior audit files. Raw secret-scan findings are intentionally not reproduced. No code, frozen benchmark result, security policy, workflow, production setting, or historical record was changed.

Acceptance criteria remain unmet: three exact-tip push checks are failing and lack approved maintainer disposition; repository-wide content/metadata coverage is not independently demonstrated; contradiction and owner-question registers remain open; revision-by-revision provenance/disposition is incomplete; and there is no clean exact-tip verification package covering all required trigger classes.

This run does not close issue #25.
