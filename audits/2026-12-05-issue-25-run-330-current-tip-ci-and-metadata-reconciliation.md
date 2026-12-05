# Issue #25 bounded audit — run 330

- Review time: 2026-12-05T16:18:07+01:00 (2026-12-05T15:18:07Z)
- Audited issue: #25
- Audited tip: `59d46b0e1cf89fedcc6c9c260602d55527c41b75`
- Default branch: `main`
- Repository visibility/state: public, not archived, not disabled
- Permission observed: admin/maintain/push/triage/pull
- Combined-status API: `statuses=[]` (recorded as an evidence gap, not as passing CI)

## Current-tip workflow evidence

Exact-tip push workflows for `59d46b0e1cf89fedcc6c9c260602d55527c41b75`:

- `contour self-tests`, run `1186`: success
- `hard-v6 scoring contracts`, run `993`: success
- `devsecops`, run `1147`: success
- `secret-scan`, run `1164`: failure

### Secret-scan detail

Job `gitleaks`, job id `145700320300`:

- scanner self-test: success
- current checkout scan: failure
- sanitized current-checkout summary: 11 findings, all `absolute_local_path|metadata`
- `credential_like=0`
- vendored metadata exceptions: 18 pinned exceptions
- raw findings intentionally not uploaded by workflow
- workflow explicitly requires maintainer-local private inspection

The scanner self-test canary output is not evidence about repository secrets; it is recorded separately from the current-checkout result.

## Documentation and provenance inspection

Inspected at the audited tip:

- `README.md`
- `versions/VERSIONS.md`
- `docs/EVIDENCE-PRESERVATION.md`

No historical audit file, benchmark/result material, frozen prompt bank, security policy, scanner allowlisting, workflow semantics, production setting, or Git history was rewritten. No source-level correction was applied because the public evidence does not establish a safe owner-approved remediation for the remaining secret-scan finding set.

## Acceptance state

Issue #25 remains open. Remaining gaps include:

1. maintainer-local disposition for the private secret-scan report;
2. exhaustive repository-wide inventory/coverage boundary;
3. contradiction matrix and owner-question closure;
4. revision-by-revision provenance/disposition;
5. clean exact-tip verification package after any approved correction.

This file is append-only and preserves the observed time, tip, workflow run identifiers, and uncertainty.
