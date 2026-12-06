# Issue #25 bounded audit run 340 — 2026-12-06

## Scope

This append-only run re-checked issue #25, latest issue comments, current repository metadata and permissions, README.md, versions/VERSIONS.md, docs/EVIDENCE-PRESERVATION.md, exact-tip push-triggered GitHub Actions for tip `759c370fc77a05291744f5723e4863e2735cba6f`, workflow job/step summaries, and the legacy combined-status endpoint.

## Current repository and issue state

- Issue #25: open; acceptance is not independently verified.
- Default branch: `main`.
- Repository visibility: public; archived: false.
- Available permissions: admin/maintain/push/triage/pull = true.
- Combined-status API for the audited tip returned `statuses=[]`; recorded as an evidence gap, not as a passing result.
- Current documentation continues to state that the repository is a working engineering project, that historical evidence is preserved, and that the documentation audit has not certified exhaustive coverage or successful documentation/link CI.

## Exact-tip workflow results

For commit `759c370fc77a05291744f5723e4863e2735cba6f`:

- `hard-v6 scoring contracts`, run `47586455137` / #1003 — **success**.
- `secret-scan`, run `47586455179` / #1174 — **failure**. Gitleaks self-test passed; `Scan current checkout` failed; the workflow's sanitized-summary step failed and raw findings were not exposed. Maintainer-local private inspection is still required.
- `devsecops`, run `47586455186` / #1157 — **failure** in `static-qa`; `dependency-policy` and `json-schema-qa` passed; `release-asset-validation` was skipped.
- `contour self-tests`, run `47586455183` / #1196 — **failure** in Python 3.11 at `link integrity`; fixer suite, v1.9 slot-normalizer, bank/plan sanity, privacy-boundary gateway rules, and reproduce passed. Python 3.13 link integrity passed, but the subsequent link-checker contract was cancelled.
- No secret values or raw scanner findings are reproduced here.

## Preservation / boundedness

Only this new append-only audit record is being added. No historical audit file, benchmark/result bytes, frozen prompt bank, security policy, scanner allowlisting, workflow semantics, production setting, repository metadata, or Git history is being rewritten. No source-level remediation is applied because the remaining actions require owner-approved handling of the private secret-scan report and the transport-sensitive link/static-QA failures.

## Remaining acceptance gaps

1. Maintainer-local private disposition for the failed secret scan.
2. Owner-approved diagnosis/remediation or documented acceptance for the `static-qa` failure.
3. Owner-approved handling of the link-integrity / HTTP-429 class of failure and a clean exact-tip verification package.
4. Exhaustive repository-wide content/metadata coverage boundary.
5. Contradiction matrix and owner-question closure.
6. Revision-by-revision provenance/disposition.

Issue #25 remains open.
