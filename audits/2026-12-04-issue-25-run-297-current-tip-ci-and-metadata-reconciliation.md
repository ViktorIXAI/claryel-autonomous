# Issue #25 bounded audit — run 297

- Observation date: 2026-12-04 (UTC timestamp available from workflow logs: 06:07Z).
- Issue: #25 remains open.
- Audited current main tip: `a4a0be1307b5c821f17a808b22ab15ddd11da357`.
- Repository metadata: public, default branch `main`; connected account has admin/maintain/push/pull/triage permissions.
- Scope checked: issue status/comments, latest commit history, current README and documentation/preservation policy files, version ledger, prior audit record, exact-tip push workflows, job steps and selected job logs.

## Exact-tip CI classification

- `hard-v6 scoring contracts`, run 957: success; all listed contract, frozen-pin, independent re-score, link-integrity and reproducibility steps passed.
- `devsecops`, run 1111: success; dependency-policy, static-QA and JSON-schema QA all passed.
- `contour self-tests`, run 1150: failure in Python 3.13 link-integrity. The job log reports 189 links checked across 667 Markdown files and one failure: `README.md -> https://www.linkedin.com/in/viktor-khudiakov-44a5447b` returned HTTP 429. Reproduce passed; Python 3.11 was cancelled after the 3.13 failure.
- `secret-scan`, run 1128: failure in current-checkout scan. Sanitized output reports 11 findings, all `absolute_local_path|metadata`, `credential_like=0`, with 18 vendored metadata exceptions. The workflow explicitly requires maintainer-local inspection of the private report; no raw report is uploaded.

Combined-status lookup returned `statuses=[]`; this is recorded as an evidence gap, not as a green verdict.

## Evidence-preserving disposition

No source-level correction was made in this run. The link failure is a rate-limit response, not proof that the URL is invalid; replacing or suppressing the link would be speculative. The secret-scan finding set is metadata-only in the sanitized result, but the workflow requires a private maintainer review before any disposition. No historical material, benchmark data, security policy, workflow semantics or production settings were changed.

## Acceptance status

Not independently complete. Remaining blockers are: maintainer-local secret-scan disposition; an accepted, reproducible policy/remediation for the HTTP 429 link check; exhaustive repository-wide content coverage; contradiction and owner-question closure; revision-by-revision provenance/disposition; and clean exact-tip CI without unresolved evidence gaps. Issue #25 remains open.
