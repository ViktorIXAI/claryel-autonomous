# Issue #25 bounded audit — run 285

- Observation time (UTC): 2026-12-03T19:33:46Z
- Audited issue: #25
- Audited main tip: `2a8739a30aa88478b47b3f1eed905538452b6512`
- Scope: issue state/comments, current README and governing documentation, repository metadata/permissions, latest commit stream, exact-tip push workflows, failed-job logs.

## Current repository and issue state

- Issue #25 remains open.
- Repository default branch: `main`; repository is public; collaborator `ViktorIXAI` has admin permission.
- No historical material was deleted or rewritten in this run.

## Exact-tip CI evidence

Push-triggered workflows for `2a8739a30aa88478b47b3f1eed905538452b6512`:

- `hard-v6 scoring contracts`, run 943: success.
- `contour self-tests`, run 1136: failure. Python 3.11 tests passed through fixer, v1.9, data sanity and gateway checks; link integrity checked 189 links across 654 Markdown files and reported one external LinkedIn URL in `README.md` returning HTTP 429. This is rate limiting, not proof of a dead target.
- `secret-scan`, run 1114: failure. The current checkout produced 11 findings, all `absolute_local_path|metadata`, with `credential_like: 0`; the workflow explicitly withholds raw findings and requires a maintainer-only local review. Self-test canaries are separate and passed.
- `devsecops`, run 1097: failure in `static-qa`; dependency-policy and JSON-schema QA succeeded. The job output shows the repository test suite passing until `scripts/qa/docs_policy.py --push`, which exited 1. The truncated tail does not expose the exact diagnostic, so the cause is recorded as unresolved rather than guessed.

## Acceptance status

Not independently complete. Remaining blockers/uncertainties:

1. Exact-tip CI is not green.
2. Secret-scan still requires maintainer-only inspection of the private report.
3. Static-QA docs-policy failure needs the earlier diagnostic lines or a reproducible local run.
4. The repository-wide contradiction matrix, owner-question closure, and revision-by-revision provenance/disposition are not yet proven exhaustive.

## Decision

No speculative source-level correction was made. A source change that merely suppresses the LinkedIn 429, alters secret-scan policy, or masks the docs-policy failure would risk changing security semantics or provenance without sufficient evidence. Keep issue #25 open and continue with the next bounded evidence-gathering pass.
