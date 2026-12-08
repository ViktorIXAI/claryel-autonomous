# Issue #25 bounded audit — run 396

- Observation date: 2026-12-08
- Audited pre-write tip: `efe13abf71baf24d77e2a9184eb35041a6333f3c`
- Issue: #25 remains open.
- Scope: re-read issue status/comments, latest commits, current README and documentation-policy/evidence-preservation/version-ledger files, repository metadata/permissions, audit continuity, exact-tip CI, and legacy combined status.
- Preservation: append-only audit record; no historical file, benchmark result, raw finding, or prior audit record was deleted or rewritten.

## Exact-tip CI evidence

For the audited tip, matching push workflow runs were all completed with failure conclusions:

- `secret-scan` #1236 / run `48021178474` — failure
- `contour self-tests` #1257 / run `48021178461` — failure
- `devsecops` #1218 / run `48021178673` — failure
- `hard-v6 scoring contracts` #1064 / run `48021178666` — failure

Matching `pull_request` runs: none returned.
Matching `schedule` runs: none returned.
Legacy combined status: `statuses=[]`; recorded as an evidence gap, not as a pass.

Raw secret-scan findings were not copied into the audit.

## Disposition

Acceptance remains incomplete. The failing exact-tip checks lack an approved maintainer disposition in the evidence reviewed here. Repository-wide content coverage, contradiction/owner-question closure, revision-by-revision provenance/disposition, and a clean all-trigger verification package are still not independently demonstrated. Therefore issue #25 stays open; no completion email or automation disablement is justified.