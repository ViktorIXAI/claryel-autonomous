# Issue #25 — bounded audit run 291

- Observation date: 2026-12-04
- Audited branch: main
- Audited tip: 7bfcfce59d53c59f24703da445b655ded8960fb8
- Issue: #25 remains open.
- Repository metadata observed: public repository, default branch main, authenticated account has admin/maintain/push/pull/triage permissions.

## Exact-tip push CI

Workflow runs for the audited tip:

- hard-v6 scoring contracts, run 949: success.
- devsecops, run 1103: success.
- secret-scan, run 1120: failure. The sanitized job output reports total_findings=11, all absolute_local_path|metadata, credential_like=0, with 18 vendored metadata exceptions. The workflow explicitly withholds raw findings and requires maintainer-local inspection.
- contour self-tests, run 1142: failure in the Python 3.11 link-integrity job. The job checked 189 links across 660 Markdown files and reported only README.md -> https://www.linkedin.com/in/viktor-khudiakov-44a5447b as HTTP 429. The Python 3.13 job was cancelled at a later contract step after prior tests passed; the reproduce job succeeded.

## Disposition

No source-level correction was made. The evidence does not justify:
- deleting or rewriting path-bearing historical material;
- changing secret-scan policy or suppressing findings;
- treating HTTP 429 as proof of an invalid external link;
- changing frozen benchmark or provenance material.

The bounded evidence-preserving action in this run is this append-only audit record plus the issue comment. Issue #25 remains open because the acceptance criteria are not independently satisfied: exhaustive content coverage, contradiction/owner-question closure, revision-by-revision provenance/disposition, maintainer-local secret-scan disposition, repeatable link-rate-limit disposition, and clean exact-tip CI remain unresolved.

Historical material is preserved; no force-push, deletion, or silent rewrite was performed.
