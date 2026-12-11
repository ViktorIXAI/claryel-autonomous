# Issue #25 checkpoint — 2026-12-11 18:25 Europe/Rome

- Scope: bounded, append-only audit checkpoint; no historical rewrite or deletion.
- Issue state: open (verified via GitHub issue API). Acceptance criteria are not yet independently satisfied.
- Latest main tip observed before this checkpoint: `9aa79e8d342b3141697ec9ecad79392a98450c01`.
- Repository metadata observed: public repository, default branch `main`, connected account permission `admin`; current-facing description/topics remain owner-controlled and were not changed.
- Documentation/audit sources re-read: `README.md`, `docs/EVIDENCE-PRESERVATION.md`, `versions/VERSIONS.md`, prior issue #25 comments/checkpoints.
- Exact-tip push CI for `9aa79e8d...` (run 48824880536 etc.) is not green:
  - `secret-scan`: failure. Self-test passed; current checkout reported 11 `absolute_local_path|metadata` findings, `credential_like: 0`, across 11 files. Raw report is intentionally not uploaded; no exemption or bypass applied.
  - `hard-v6 scoring contracts`: failure at link integrity. The checker inspected 196 links across 814 Markdown files and reported `ACKNOWLEDGMENTS.md -> https://buymeacoffee.com/strataengine (http 403)`.
  - `devsecops`: failure because static QA failed; dependency-policy and JSON-schema QA passed.
  - `contour self-tests`: failure: Python 3.11 link-integrity job failed on the same HTTP 403; Python 3.13 job was cancelled after the shared failure path; fixer, v1.9, bank/plan, and privacy-boundary steps passed. Reproduce job passed.
- New evidence-preserving assessment: the latest checkpoint itself did not alter historical evidence, benchmark/raw data, security policy, production settings, or metadata. The observed CI failures expose actionable but security-sensitive/owner-controlled areas: the Buy Me a Coffee URL may be a transport/access-policy issue rather than a broken link; the secret-scan metadata findings require maintainer-local inspection before any correction; and static QA remains blocked by the same link result.
- Remaining blockers/uncertainties: 723-entry inventory remains structural rather than item-by-item content-audited; contradiction/evidence disposition and owner-question closure remain incomplete; current-facing GitHub metadata wording remains unresolved; exact-tip CI is not fully green.
- Rationale: record the fresh failures and their provenance without guessing, deleting evidence, changing security policy, adding exemptions, or duplicating prior corrections.
