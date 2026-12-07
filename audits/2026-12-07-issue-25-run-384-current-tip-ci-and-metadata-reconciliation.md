# Issue #25 bounded audit — run 384

- Observation time (Europe/Rome): 2026-12-07 22:07
- Observation time (UTC): 2026-12-07 21:07
- Issue: https://github.com/ViktorIXAI/claryel-autonomous/issues/25
- Audited branch: `main`
- Audited tip before this append-only record: `a2f107b2ad348afc8fac3905dd69bf7e3cef6479`
- Method: direct GitHub reads of issue state/comments, current repository metadata and permissions, README, `docs/EVIDENCE-PRESERVATION.md`, `docs/documentation-policy.md`, `versions/VERSIONS.md`, exact-tip workflow runs for `push`, `pull_request`, and `schedule`, plus legacy combined status.
- Preservation: no historical file, benchmark result, secret-scan output, or prior audit record was deleted or rewritten.

## Current GitHub state

- Issue #25 state: **open**.
- Repository permissions observed for ViktorIXAI: **admin**.
- Current `main` ref before this write: `a2f107b2ad348afc8fac3905dd69bf7e3cef6479`.

## Exact-tip CI evidence

For `a2f107b2ad348afc8fac3905dd69bf7e3cef6479` and event `push`:

| Workflow | Run | Conclusion |
|---|---:|---|
| contour self-tests | 47904412742 / #1243 | success |
| secret-scan | 47904412931 / #1222 | failure |
| hard-v6 scoring contracts | 47904412925 / #1050 | success |
| devsecops | 47904412813 / #1204 | success |

For the same SHA, no matching `pull_request` runs and no matching `schedule` runs were returned.

Legacy combined status returned `statuses=[]`. This is recorded as an evidence gap, not as a pass.

## Documentation and audit findings

- The issue body still requires repository-wide coverage, contradiction matrix, individual rationales, unresolved owner questions, historical preservation, and exact CI/link evidence.
- `VERSIONS.md` still contains an older chronology plus a dated scope note stating that the later current-line sequence is not an exhaustive register; it explicitly says the full revision-by-revision mapping and exact-tip CI check remain open.
- Current README/version material distinguishes adopted, candidate, historical, and independently-unverified claims. This is evidence-preserving but does not itself close the acceptance criteria.
- The current exact-tip `secret-scan` failure remains unresolved and its raw findings were not exposed in this audit.
- There is still no independently verified repository-wide content audit, no completed contradiction/owner-question closure package, and no clean exact-tip verification package covering all required trigger surfaces.

## Disposition

Issue #25 remains **open**. This record is append-only. No completion claim is made. No email is sent while acceptance criteria remain unmet.
