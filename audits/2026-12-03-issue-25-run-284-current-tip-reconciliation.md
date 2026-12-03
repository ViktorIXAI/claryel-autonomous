# Issue #25 bounded audit — run 284

- Observation date: 2026-12-03
- Audited pre-record head: `1428a97ae1c053dc3e2e6353282de127062707c3`
- Default branch: `main`
- Repository visibility: public
- ViktorIXAI permission: admin
- Issue #25: open

## Scope checked

- Issue status and latest issue comments
- Latest commits and current default-branch head
- Current-facing documentation: `README.md`, `docs/TESTING-PHILOSOPHY.md`, `docs/EVIDENCE-PRESERVATION.md`, `versions/VERSIONS.md`, `docs/documentation-policy.md`
- Existing audit trail under `audits/`
- Exact-tip push-triggered GitHub Actions for the audited head

## Exact-tip CI

For `1428a97ae1c053dc3e2e6353282de127062707c3`:

- `hard-v6 scoring contracts`: success, run 942 (`47154682768`)
- `devsecops`: success, run 1096 (`47154682720`)
- `contour self-tests`: failure, run 1135 (`47154682718`)
- `secret-scan`: failure, run 1113 (`47154682428`)

### Evidence from failed jobs

- Contour self-tests: all fixer, v1.9, data-sanity, and privacy-boundary tests passed. The failure is the online link-integrity step: 189 links across 653 Markdown files, with one reported external HTTP 429 for the LinkedIn URL in `README.md`. This is a rate-limit observation, not proof the URL is invalid.
- Secret scan: current-branch scan reported 11 `absolute_local_path|metadata` findings and `credential_like: 0`; the workflow deliberately withholds raw findings and requires maintainer-only local inspection. The self-test canary output is not evidence about repository credentials.

## Acceptance status

Issue #25 remains unfinished. Independent completion is not established because:

1. exhaustive repository-wide content audit is not proven;
2. contradiction matrix and owner-question closure are incomplete;
3. revision-by-revision provenance/disposition is incomplete;
4. exact-tip CI is not independently green;
5. secret-scan requires local maintainer review before any disposition;
6. the LinkedIn 429 needs a later recheck or documented transport exception.

## Preservation / non-duplication

This file is append-only. No historical, benchmark, security, permission, workflow, or production material was deleted or silently rewritten. No speculative source-level correction was made because the observed failures do not identify a unique safe fix without risking false suppression or provenance loss.
