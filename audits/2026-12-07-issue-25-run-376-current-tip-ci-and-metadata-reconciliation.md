# Issue #25 bounded audit — run 376

- Review date (UTC): 2026-12-07
- Scope: current issue status, latest commits, current-facing documentation, repository metadata/permissions as exposed by connected GitHub tools, audit-log continuity, and exact-tip CI.
- Issue: #25 remains open.
- Latest observed commit before this audit: fb9c34d727d2fc03d351b95fd18536d62b127f6e.
- Prior audit record: audits/2026-12-07-issue-25-run-375-current-tip-ci-and-metadata-reconciliation.md.
- Historical material preserved: this record is append-only; no prior audit, benchmark/result bytes, security policy, workflow semantics, or Git history was deleted or rewritten.

## Documentation and policy observations

- README.md, docs/EVIDENCE-PRESERVATION.md, versions/VERSIONS.md, and docs/documentation-policy.md were re-read from the default branch.
- The evidence-preservation policy requires dated/versioned corrections, preservation of original claims and artifacts, and explicit treatment of missing metadata as not_recorded.
- The documentation policy explicitly distinguishes local docs-freshness checks from external-link verification and requires exact workflow/run/SHA references when reporting CI.
- The current version ledger contains a dated 2026-11-08 scope note stating that the older chronology is not an exhaustive register of later revisions and that issue #25 remains open for evidence-backed revision mapping and exact-tip CI verification.

## Exact-tip CI evidence

For commit `fb9c34d727d2fc03d351b95fd18536d62b127f6e` and event `push`:

- hard-v6 scoring contracts #1042, run 47806637130 — failure
- devsecops #1196, run 47806637298 — success
- secret-scan #1213, run 47806637101 — failure
- contour self-tests #1235, run 47806637006 — failure

For the same SHA, matching `pull_request` and `schedule` workflow-run lookups returned no runs. The legacy combined-status endpoint returned `statuses=[]`. These absences are recorded as evidence gaps, not as passes.

## Acceptance status

Issue #25 is not complete. Remaining gaps include:

1. maintainer/private handling and approved disposition for failing `secret-scan`, `hard-v6 scoring contracts`, and `contour self-tests`;
2. independently demonstrated repository-wide content-coverage boundary;
3. contradiction matrix and owner-question closure;
4. revision-by-revision provenance/disposition;
5. a clean, independently verified exact-tip completion package.

Raw secret-scan findings are intentionally not reproduced here. No completion claim, issue closure, or automation disablement is justified by this run.
