# Issue #25 bounded audit run 400 — exact-tip CI and metadata reconciliation

- Audit date: 2026-12-08
- Audit time: 13:24 UTC / 14:24 Europe/Rome
- Issue: #25
- Pre-write tip: 3ece6096434ce7acbaf329594250d0c526de5ee1
- Scope: issue status/comments, latest commits, current-facing documentation, repository metadata/permissions as available through GitHub connector, audit continuity, exact-tip CI by trigger, and legacy combined status.
- Method: read-only inspection followed by one append-only audit record. No historical file, frozen evidence, benchmark result, secret, policy, or configuration was deleted or silently rewritten.

## Findings

Issue #25 remains open.

Current-facing documents inspected:
- README.md
- docs/EVIDENCE-PRESERVATION.md
- docs/documentation-policy.md
- versions/VERSIONS.md
- prior audit record run 399

Latest commit before this audit was 3ece6096434ce7acbaf329594250d0c526de5ee1.

Exact-tip workflow evidence for the pre-write tip:
- secret-scan #1240 / run 48056313101 — failure
- contour self-tests #1261 / run 48056313188 — success
- devsecops #1222 / run 48056313203 — success
- hard-v6 scoring contracts #1068 / run 48056313117 — failure
- matching pull_request runs — none returned
- matching schedule runs — none returned
- legacy combined status — statuses=[]

The empty combined-status result is recorded as an evidence gap, not as a pass. Raw secret-scan findings are intentionally not copied into this audit.

## Acceptance disposition

Acceptance is not met. The following remain unresolved or independently unverified:
1. Approved maintainer disposition for the failing exact-tip secret-scan.
2. Failing hard-v6 scoring-contract disposition and/or clean rerun evidence.
3. Clean all-trigger verification package covering push, pull_request, and schedule.
4. Independently verified repository-wide inventory/coverage.
5. Closed contradiction matrix and owner-question register.
6. Revision-by-revision provenance/disposition package.
7. Independent verification of a completion-ready evidence package.

## Provenance and rationale

This record is append-only and exists to preserve the observed state at the audited tip and timestamp. It does not reinterpret or replace earlier audit records. A later run must append a new dated record and must not silently revise this one.
