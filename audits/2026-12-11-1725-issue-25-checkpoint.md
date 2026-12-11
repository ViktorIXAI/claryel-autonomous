# Issue #25 checkpoint — 2026-12-11 17:25 Europe/Rome

- Scope: bounded, append-only audit checkpoint; no historical rewrite or deletion.
- Issue state: open (verified via GitHub issue API). Acceptance criteria are not yet independently satisfied.
- Latest main tip observed before this checkpoint: `e6a2460d42a894caf15ffecb7a21a23144d64161`.
- Prior checkpoint chain observed: `12e1f08194156136522b63982dc090c6a5f30a2d` -> `e6a2460d42a894caf15ffecb7a21a23144d64161`.
- Repository metadata observed: public repository, default branch `main`, permissions include admin/maintain/push/triage/pull. Current description and topics remain owner-controlled metadata and were not changed.
- Documentation/audit sources re-read: `README.md`, `docs/EVIDENCE-PRESERVATION.md`, `versions/VERSIONS.md`, issue #25 history and prior audit checkpoints.
- Exact-tip push CI for `e6a2460d...`: `hard-v6 scoring contracts` success (run 48813465497); `devsecops` success (48813465650); `contour self-tests` success (48813466026); `secret-scan` failure (48813465539).
- Secret-scan job inspection: Gitleaks self-test passed; current checkout scan failed. No raw finding details were exposed by the available job-summary endpoint, so no evidence-based remediation or exemption was applied.
- Remaining blockers/uncertainties: the 723-entry inventory is structural rather than item-by-item content-audited; contradiction/evidence disposition and owner-question closure are incomplete; current-facing GitHub metadata wording remains unresolved; exact-tip security CI is not fully green.
- Rationale: this checkpoint records fresh observed state and the security block without guessing, deleting evidence, bypassing controls, or duplicating prior corrections.
