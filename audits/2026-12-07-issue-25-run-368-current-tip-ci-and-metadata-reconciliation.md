# Issue #25 bounded audit — run 368

- Review time (UTC): 2026-12-07T05:23:51Z
- Issue: #25 — open
- Previous recorded audit tip: `8241d10b8cb2d899cebc7393ca04ea6fe6b89344` (run 367)
- Current main tip inspected: `8241d10b8cb2d899cebc7393ca04ea6fe6b89344`
- Historical material policy: append-only; no historical audit/result/frozen-bank bytes or Git history were rewritten or deleted.

## Checks performed

- Re-inspected issue #25 status and full comment history.
- Re-read README.md, versions/VERSIONS.md and docs/EVIDENCE-PRESERVATION.md.
- Re-inspected repository metadata and collaborator permission.
- Re-inspected latest commits and audit continuity.
- Exact-tip push workflow lookup for `8241d10b8cb2d899cebc7393ca04ea6fe6b89344`:
  - devsecops #1187 / run 47751117943 — success
  - secret-scan #1204 / run 47751117933 — failure
  - contour self-tests #1226 / run 47751117915 — failure
  - hard-v6 scoring contracts #1033 / run 47751117919 — success
- Legacy combined-status returned `statuses=[]`; recorded as an evidence gap, not as passing CI.

## Bounded correction

Added this new append-only audit record and will add a matching issue comment only. No source-level remediation was attempted: current failures require maintainer-local/private inspection and approved handling; raw secret-scan findings were not published.

## Remaining acceptance gaps

1. Private disposition for the current secret-scan failure.
2. Approved disposition/remediation for the current contour self-tests failure.
3. Independently demonstrated repository-wide coverage boundary, including GitHub metadata and current issue/PR scope.
4. Contradiction matrix with evidence, severity, disposition and owner-question closure.
5. Revision-by-revision provenance/disposition for the current line.
6. Clean exact-tip verification package after approved corrections.

Completion criteria are not met; issue #25 remains open.
