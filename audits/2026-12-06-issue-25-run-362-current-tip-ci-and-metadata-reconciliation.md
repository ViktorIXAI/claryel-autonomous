# Issue #25 bounded audit run 362 — current-tip CI and metadata reconciliation

- Review date: 2026-12-06 (automation run; exact UTC observation time: 2026-12-06T22:56:01Z)
- Issue: [#25](https://github.com/ViktorIXAI/claryel-autonomous/issues/25) — **open**
- Reviewed tip: `18a47f3066482bae6275633637b40c705ee5686c`
- Prior audit tip: `8816b2a36f64a0eb553ad91fe291b257038e2a94`
- Repository default branch: `main`
- Repository visibility: public
- Repository permissions observed: admin/maintain/push/pull/triage = true
- Historical material modified: false

## Sources inspected

- Issue status and full comment history for #25
- Latest commits on `main`
- `README.md`
- `versions/VERSIONS.md`
- `docs/EVIDENCE-PRESERVATION.md`
- Current repository metadata and permissions
- Prior append-only audit entries through run 361
- Exact-tip push workflow runs for the reviewed SHA
- Legacy combined-status for the reviewed SHA

## Exact-tip push CI

For `18a47f3066482bae6275633637b40c705ee5686c`:

- `secret-scan` #1198 / run 47708101398 — **failure**
- `contour self-tests` #1220 / run 47708101432 — **success**
- `hard-v6 scoring contracts` #1027 / run 47708101415 — **failure**
- `devsecops` #1181 / run 47708101330 — **failure**
- legacy combined-status: `statuses=[]` — recorded as an evidence gap, not as success

Raw secret-scan output was not reproduced or published.

## Disposition

Issue #25 remains open. This run records completed exact-tip results for the current audit commit; it does not treat any failure as resolved. Remaining acceptance gaps include:

1. maintainer-local/private disposition of `secret-scan` findings;
2. approved disposition/remediation for `hard-v6 scoring contracts` and `devsecops` failures;
3. independently verified repository-wide coverage boundary;
4. contradiction matrix and owner-question closure;
5. revision-by-revision provenance/disposition;
6. a clean exact-tip verification package after approved corrections.

## Preservation statement

This run is append-only. No historical audit file, benchmark/result bytes, frozen bank, security policy, workflow semantics, production setting, repository metadata, or Git history was deleted or silently rewritten. No source-level remediation was attempted because the remaining failures require maintainer-local inspection and approved handling.
