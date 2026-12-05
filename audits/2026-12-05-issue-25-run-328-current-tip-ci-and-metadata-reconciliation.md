# Issue #25 bounded audit run 328 — current-tip CI and metadata reconciliation

- **Review time (UTC):** 2026-12-05T12:47:28Z
- **Issue:** #25 remains open.
- **Audited tip before this append-only record:** 10e5532d1f32d9437889c1fabb8c8fcdac3ac8eb
- **Repository:** public, default branch `main`; connector-reported owner permission remains administrative.

## Evidence inspected

- Issue #25 status and latest comments (647 comments; open).
- Latest repository commits; the previous audit commit is `10e5532d1f32d9437889c1fabb8c8fcdac3ac8eb`.
- Current `README.md`, `versions/VERSIONS.md`, and `docs/EVIDENCE-PRESERVATION.md`.
- Current repository metadata and collaborator permission.
- Exact-tip push workflows for `10e5532d1f32d9437889c1fabb8c8fcdac3ac8eb`.

## Exact-tip workflow results

- `devsecops`, run `1145`: **success**.
- `contour self-tests`, run `1184`: **success**.
- `hard-v6 scoring contracts`, run `991`: **failure**.
- `secret-scan`, run `1162`: **failure**.

The failed workflows are not treated as passing evidence. Their underlying job logs were not altered or reinterpreted in this append-only record. The current audit remains blocked on the already documented owner/maintainer dispositions for the hard-v6 failure and secret-scan failure.

## Preservation and scope

No historical audit file, benchmark result, frozen prompt bank, security policy, scanner allowlist, workflow semantics, production setting, or Git history was rewritten. No source-level correction was made because the available evidence does not establish a safe owner-approved remediation. This record is a new dated observation only; it does not claim exhaustive repository content validation or independent benchmark reproduction.

## Remaining acceptance gaps

1. Maintainer-local disposition for `secret-scan` findings.
2. Owner-approved diagnosis/remediation for the `hard-v6` failure.
3. Exhaustive repository-wide content/metadata coverage boundary.
4. Contradiction matrix and owner-question closure.
5. Revision-by-revision provenance/disposition.
6. Clean exact-tip verification package after any approved correction.

**Decision:** keep issue #25 open; do not send completion email; do not disable the automation.
