# Issue #25 bounded audit — run 315

- Review date: 2026-12-05 (UTC)
- Issue: #25 — open
- Audited tip: 03ed3ab9d2684e22b981273f5a721744af634eaa
- Audit method: read-only inspection of issue state/comments, recent commits, README, versions ledger, evidence-preservation policy, current GitHub workflow metadata, combined-status API, and failed-job logs.

## Current exact-tip push CI

- hard-v6 scoring contracts, run 975: success.
- contour self-tests, run 1168: success.
- devsecops, run 1129: failure. dependency-policy and json-schema-qa passed; static-qa failed at the aggregate step `Run all repository static QA gates`. The available job log shows the gate suite running through multiple checks, but the connector does not expose a concise maintainer-approved root-cause/disposition beyond the aggregate failure. No speculative fix was applied.
- secret-scan, run 1146: failure. Scanner self-test passed. Current-checkout scan reported 11 `absolute_local_path|metadata` findings, `credential_like: 0`, and 18 pinned vendored-metadata exceptions. The workflow intentionally withholds raw findings and explicitly requires a maintainer-local private inspection. No allowlist or source change was made.

Combined-status API returned `statuses=[]`; this remains an evidence gap, not a green verdict.

## Preservation / change decision

No source-level correction was safe to perform from the available evidence. Historical audit files, benchmark data, security policy, scanner allowlisting, workflow semantics, and production settings were not rewritten or changed. This append-only record preserves the observed run IDs and current tip for later independent verification.

## Remaining acceptance gaps

- maintainer-local secret-scan disposition;
- exact, owner-approved diagnosis/remediation for devsecops static-qa;
- exhaustive repository-wide inventory/coverage boundary;
- contradiction matrix and owner-question closure;
- revision-by-revision provenance/disposition;
- clean exact-tip verification package after any approved correction.

Issue #25 remains open. Completion email is not sent because acceptance criteria are not independently met.
