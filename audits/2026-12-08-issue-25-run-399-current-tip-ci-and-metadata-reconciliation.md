# Issue #25 bounded audit run 399 — exact-tip CI and metadata reconciliation

- Audit date: 2026-12-08
- Audit time: 12:06 UTC / 13:06 Europe/Rome
- Issue: #25
- Pre-write tip: 0eaeffa95f01dac1cbdc89be5ba9e2a3ba35b377
- Scope: issue status/comments, latest commits, current-facing documentation, repository metadata/permissions as available through GitHub connector, audit continuity, exact-tip CI by trigger, and legacy combined status.
- Method: read-only inspection followed by one append-only audit record. No historical file, frozen evidence, benchmark result, secret, policy, or configuration was deleted or silently rewritten.

## Findings

Issue #25 remains open.

Current-facing documents inspected:
- README.md
- docs/EVIDENCE-PRESERVATION.md
- docs/documentation-policy.md
- versions/VERSIONS.md

Latest commit before this audit was 0eaeffa95f01dac1cbdc89be5ba9e2a3ba35b377.

Exact-tip workflow evidence for the pre-write tip:
- devsecops #1221 / run 48042705267 — success
- hard-v6 scoring contracts #1067 / run 48042705260 — success
- contour self-tests #1260 / run 48042705308 — success
- secret-scan #1239 / run 48042705344 — failure
- matching pull_request runs — none returned
- matching schedule runs — none returned
- legacy combined status — statuses=[]

The empty combined-status result is recorded as an evidence gap, not as a pass. Raw secret-scan findings are intentionally not copied into this audit.

## Acceptance disposition

Acceptance is not met. The following remain unresolved or independently unverified:
1. Approved maintainer disposition for the failing exact-tip secret-scan.
2. Clean all-trigger verification package covering push, pull_request, and schedule.
3. Independently verified repository-wide inventory/coverage.
4. Closed contradiction matrix and owner-question register.
5. Revision-by-revision provenance/disposition package.
6. Independent verification of a completion-ready evidence package.

## Provenance and rationale

This record is append-only and exists to preserve the observed state at the audited tip and timestamp. It does not reinterpret or replace earlier audit records. A later run must append a new dated record and must not silently revise this one.
