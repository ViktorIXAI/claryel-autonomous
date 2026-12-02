# Issue #25 bounded audit run 259 — current-tip CI failure provenance

- Observation time (UTC): 2026-12-02T17:06:20Z
- Issue: #25
- Issue state at start: open
- Default branch tip inspected: c78cb9867ec8c7131c2fc1a034efc630f9f2b6f4
- Prior audit record: audits/2026-12-02-issue-25-run-258-current-tip-reconciliation.md
- Repository visibility: public
- ViktorIXAI repository permission: admin
- Historical material policy: append-only; no deletions, force-pushes, or silent rewrites

## Sources inspected

- Issue #25 status and available issue comment history
- Latest commit search and current tip
- README.md
- docs/TESTING-PHILOSOPHY.md
- docs/EVIDENCE-PRESERVATION.md
- versions/VERSIONS.md
- Current-tip commit metadata
- Combined status API
- Push-triggered workflow runs for the exact current tip
- Failed secret-scan job steps and decoded job log
- hard-v6 scoring contracts job steps

## Exact-tip CI evidence

For tip `c78cb9867ec8c7131c2fc1a034efc630f9f2b6f4`:

- Combined status API: `statuses=[]`
- Push workflows:
  - devsecops: success (run 1068)
  - hard-v6 scoring contracts: success (run 914)
  - contour self-tests: success (run 1107)
  - secret-scan: failure (run 1085; job `gitleaks`)

The failed secret-scan job reached the current-checkout scan and reported 11 findings, all classified as `absolute_local_path|metadata`, with `credential_like: 0`. The report also recorded 18 vendored metadata exceptions pinned to historical benchmark paths. The workflow intentionally does not upload the raw report and instructs a maintainer to inspect the private report locally. Therefore this run records a confirmed blocking security-scan failure, but does not infer that the findings are safe or unsafe and does not change security policy, exception pins, or scanned files.

The hard-v6 contracts job steps all completed successfully, including link integrity, independent re-score of published arms, frozen bank/scorer pins, and adopted-line live-rate reproducibility. This is positive evidence for that workflow only; it does not close the repository-wide documentation audit.

## Acceptance status

Issue #25 remains open. Completion is not independently verified because the exact-tip secret-scan is failing, repository-wide content coverage and contradiction-matrix closure remain incomplete, owner questions and historical CI-failure dispositions are not all closed, and no independently green exact-tip documentation/link CI verdict is established.

## Preservation rationale

This record is additive only. It preserves the failure provenance and the workflow's stated handling of raw reports without editing historical benchmark data, security policy, permissions, or production settings.