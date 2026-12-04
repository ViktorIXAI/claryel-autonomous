# Issue #25 bounded audit — run 303

- Observation date: 2026-12-04 (UTC timestamp of this audit commit is authoritative).
- Issue: #25
- Audited branch: main
- Audited tip: f3bb1eb33f3c79893492c9e888f84e20072977bf
- Parent tip: d84f1eb70f561c575b50c14ab3d5b7d1a5019f15
- Method: connected GitHub reads of issue status/comments, latest commit, current documentation, repository metadata/permissions, append-only audit directory, exact-tip push workflow runs/jobs/logs, followed by this append-only audit record.

## Issue and repository state

Issue #25 remains open. Repository metadata confirms a public repository with default branch `main`; connected account has admin/maintain/push/pull/triage permissions. No About/topic mutation was attempted. Current documentation and prior audit records were read without rewriting historical material.

## Exact-tip CI

Workflow runs attached to push tip `f3bb1eb33f3c79893492c9e888f84e20072977bf`:

- `secret-scan` run 1134: failure. Scanner self-test passed. Current checkout reported 11 `absolute_local_path|metadata` findings, `credential_like: 0`, and 18 pinned vendored-metadata exceptions. The workflow withholds raw findings and explicitly requires maintainer-local inspection.
- `contour self-tests` run 1156: success on reproduce and both Python 3.11 and 3.13 test jobs, including link-integrity.
- `devsecops` run 1117: success for static QA, JSON-schema QA, and dependency policy.
- `hard-v6 scoring contracts` run 963: failure at `link integrity` after contract, bank, manifest, independent re-score, and corrected plain-D reproducibility steps passed. The log checked 189 links across 673 Markdown files and reported one result: `README.md` -> LinkedIn URL returned HTTP 429. The link-checker contract was skipped after this failure.
- Combined-status API returned an empty `statuses[]` collection; this is recorded as an evidence gap, not as a green verdict.

## Preservation and disposition

No source-level correction is justified in this run:

1. HTTP 429 is a transport/rate-limit result, not proof that the LinkedIn URL is invalid; replacing or deleting it would be speculative.
2. Ignoring HTTP 429 in the checker would change CI semantics and requires explicit owner approval.
3. Secret-scan allowlisting, file relocation, or policy changes require maintainer-local inspection of the private report and must not be inferred from sanitized output.
4. Historical benchmark, version, security, and provenance materials remain untouched.

## Remaining acceptance gaps

- maintainer-local disposition for secret-scan findings;
- owner-approved handling of HTTP 429 link-check behavior;
- clean exact-tip CI across all required workflows;
- independently verified exhaustive content coverage, contradiction/owner-question closure, and revision-by-revision provenance/disposition.

This is an append-only observation record, not a completion claim. Issue #25 remains open.
