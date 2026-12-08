# Issue #25 bounded audit run 388 — current tip CI and metadata reconciliation

- Observation date (UTC): 2026-12-08
- Issue: #25
- Audited tip: f1fd8a987e1ae4284a0a04d8093f7dbedca96253
- Scope: append-only audit of current issue state, repository metadata, documentation anchors, latest commit, exact-tip CI, and legacy combined status.
- Preservation: no historical file, benchmark result, security policy, permission, or production setting was modified.

## Current issue and repository state

Issue #25 remains open. Latest audit commit is f1fd8a987e1ae4284a0a04d8093f7dbedca96253. Repository metadata and collaborator permission were inspected; no permission change was made. Existing documentation anchors were re-read: README.md, docs/EVIDENCE-PRESERVATION.md, docs/documentation-policy.md, and versions/VERSIONS.md.

## Exact-tip CI evidence

For f1fd8a987e1ae4284a0a04d8093f7dbedca96253, matching push runs observed:

| workflow | run | conclusion |
|---|---:|---|
| secret-scan | 47955243765 (#1226) | failure |
| contour self-tests | 47955243418 (#1247) | failure |
| hard-v6 scoring contracts | 47955243404 (#1054) | success |
| devsecops | 47955243407 (#1208) | success |

Matching pull_request runs: none observed.
Matching schedule runs: none observed.
Legacy combined status: statuses=[]; retained as an evidence gap, not interpreted as pass.

Raw secret-scan findings are intentionally not reproduced here.

## Disposition

Acceptance is not met. Remaining blockers include failing exact-tip checks without approved maintainer disposition, missing independently verified repository-wide coverage, unresolved contradiction/owner-question closure, incomplete revision-by-revision provenance/disposition, and no clean exact-tip verification package covering all required trigger classes.

This record is append-only and preserves prior observations. No duplicate correction was attempted beyond recording the newly observed current-tip state.
