# Issue #25 bounded audit — run 342

- Observation date: 2026-12-06
- Reviewed tip: `5f95bdb4f17adad9312045145bd77d7e7f60cb02`
- Scope: issue status/comments, latest commits, README.md, versions/VERSIONS.md, docs/EVIDENCE-PRESERVATION.md, repository metadata/permissions, exact-tip push/scheduled workflow lookup, workflow jobs/steps, combined-status API.
- Preservation: append-only audit record only. No historical audit, benchmark/result bytes, frozen task banks, security policy, scanner allowlist, workflow semantics, production setting, repository metadata, or Git history was rewritten.

## Repository and metadata

- Repository permission for ViktorIXAI: `admin`.
- Latest commit search returned run-341 audit commit `5f95bdb4f17adad9312045145bd77d7e7f60cb02` as the newest observed commit before this record.
- Current README still contains dated/historical status material and the 2026-11-17 nine-set digest clarification; `versions/VERSIONS.md` still has its historical heading ending at `0.0.2.7`. These are preserved observations, not silently normalized.
- Legacy combined-status API returned `statuses=[]`; this is recorded as an evidence gap, not as CI success.

## Exact-tip push workflow evidence

For `5f95bdb4f17adad9312045145bd77d7e7f60cb02`:

- `hard-v6 scoring contracts`, run `47597986006` (#1005): **success**. Contract, bank-shape, frozen-pin, independent re-score, corrected plain-D reproducibility, link integrity, link-checker contract, and adopted-line live-rate map steps passed.
- `contour self-tests`, run `47597986086` (#1198): **success** on Python 3.11 and 3.13; fixer, slot-normalizer, bank/plan sanity, privacy-boundary, link integrity, link-checker contract, and reproduce steps passed.
- `devsecops`, run `47597986032` (#1159): **failure** only in `static-qa`; `dependency-policy` and `json-schema-qa` passed; `release-asset-validation` was skipped.
- `secret-scan`, run `47597986092` (#1176): **failure**. Gitleaks self-test passed; `Scan current checkout` failed; the workflow emitted only a sanitized summary and intentionally withheld raw findings. Maintainer-local private inspection is still required.
- Scheduled-run lookup for this tip returned no runs. This does not prove scheduled CI passed or failed.

## Disposition

No source-level remediation was applied. A safe owner-approved disposition is still not established for the private secret-scan findings or the static-QA failure. Issue #25 remains open.

Remaining acceptance gaps:
1. maintainer-local private disposition for `secret-scan`;
2. owner-approved diagnosis/remediation or documented acceptance for `devsecops/static-qa`;
3. exhaustive repository-wide content/metadata coverage boundary;
4. contradiction matrix and owner-question closure;
5. revision-by-revision provenance/disposition;
6. clean exact-tip verification package after any approved correction.

This record intentionally does not infer completion from passing workflows, and it does not alter historical evidence.
