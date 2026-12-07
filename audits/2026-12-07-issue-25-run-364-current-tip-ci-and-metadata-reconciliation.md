# Issue #25 bounded audit run 364 — current-tip CI and metadata reconciliation

- Review date: 2026-12-07 (automation run; exact UTC observation time: 2026-12-07T00:58:38+01:00 / 2026-12-06T23:58:38Z)
- Issue: [#25](https://github.com/ViktorIXAI/claryel-autonomous/issues/25) — **open**
- Reviewed tip: `28d418266b66ce79ad4068947927972a3694fb93`
- Prior audit tip: `2f18b42b4c52464d0a354139bd5c92235e462f9e`
- Repository default branch: `main`
- Repository visibility: public
- Collaborator permission observed for ViktorIXAI: admin
- Tree inventory observed: 2,917 entries; truncated=false
- Historical material modified: false

## Sources inspected

- Issue status and full comment history for #25
- Latest commits on `main`
- `README.md`
- `versions/VERSIONS.md`
- `docs/EVIDENCE-PRESERVATION.md`
- Current repository metadata and permissions
- Prior append-only audit entries through run 363
- Exact-tip push workflow runs for the reviewed SHA
- Scheduled workflow lookup for the reviewed SHA
- Legacy combined-status for the reviewed SHA

## Current repository metadata

The repository remains public, unarchived, on `main`. Current GitHub description and topics remain unchanged and continue to contain the owner-requested framing conflict already recorded in prior audit material. No metadata write was attempted in this run.

## Exact-tip push CI

For `28d418266b66ce79ad4068947927972a3694fb93`:

- `secret-scan` #1200 / run 47720036392 — **failure**
- `contour self-tests` #1222 / run 47720036338 — **failure**
- `hard-v6 scoring contracts` #1029 / run 47720036442 — **success**
- `devsecops` #1183 / run 47720036389 — **success**
- scheduled lookup: no matching run observed; not treated as pass or failure
- legacy combined-status: `statuses=[]`; recorded as an evidence gap, not as success

Raw secret-scan output was not reproduced or published.

## Disposition

Issue #25 remains open. This run records completed exact-tip results for the current audit commit; it does not treat either failure as resolved. No source-level remediation was attempted because the remaining failures require maintainer-local/private inspection and approved handling. No duplicate audit file was created: this is a new run number and new reviewed tip.

Remaining acceptance gaps:

1. maintainer-local/private disposition of `secret-scan` findings;
2. approved disposition/remediation for `contour self-tests` failure;
3. independently verified repository-wide coverage boundary;
4. contradiction matrix and owner-question closure;
5. revision-by-revision provenance/disposition;
6. a clean exact-tip verification package after approved corrections.

## Preservation statement

This run is append-only. No historical audit file, benchmark/result bytes, frozen bank, security policy, workflow semantics, production setting, repository metadata, or Git history was deleted or silently rewritten.
