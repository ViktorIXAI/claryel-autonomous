# Issue #25 bounded audit — run 331

- Review time: 2026-12-05T16:32:34+01:00 (2026-12-05T15:32:34Z)
- Audited issue: #25
- Audited tip: `508e231f90b828b1c347a1c6d22fe998fea98123`
- Default branch: `main`
- Repository visibility/state: public, not archived, not disabled
- Permission observed from repository metadata: admin/maintain/push/triage/pull
- Combined-status API: `statuses=[]`, recorded as an evidence gap, not as passing CI

## Current-tip workflow evidence

Exact-tip workflow runs for `508e231f90b828b1c347a1c6d22fe998fea98123`:

- `contour self-tests`, run `1187`: success
- `secret-scan`, run `1165`: failure
- `devsecops` and `hard-v6 scoring contracts`: no newer exact-tip result was observed in the fetched current workflow window; absence is recorded as not_recorded, not inferred as success

### Secret-scan detail

The latest workflow summary reports a failing `secret-scan` run. Prior run-330 evidence remains historical and is not rewritten: scanner self-test passed; current-checkout findings were summarized as 11 `absolute_local_path|metadata`, `credential_like=0`, with 18 pinned vendored-metadata exceptions; raw findings were intentionally not uploaded and require maintainer-local private inspection.

## Documentation and provenance inspection

Inspected at the current repository state:

- `README.md`
- `versions/VERSIONS.md`
- `docs/EVIDENCE-PRESERVATION.md`
- issue #25 body/comments and latest audit log entries
- current repository metadata and recent commit history

The repository remains on the append-only audit path. No historical audit file, benchmark/result material, frozen prompt bank, security policy, scanner allowlisting, workflow semantics, production setting, or Git history was rewritten. No source-level correction was applied because the available public evidence still does not establish a safe owner-approved remediation for the secret-scan finding set or the full acceptance package.

## Acceptance state

Issue #25 remains open. Remaining gaps include:

1. maintainer-local disposition for the private secret-scan report;
2. exhaustive repository-wide inventory/coverage boundary;
3. contradiction matrix and owner-question closure;
4. revision-by-revision provenance/disposition;
5. complete exact-tip verification package with all required workflows independently observed.

This file is append-only and preserves the observed time, tip, workflow identifiers, and uncertainty.
