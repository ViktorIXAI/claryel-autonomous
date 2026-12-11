# Issue #25 bounded audit checkpoint — 2026-12-11 20:25 Europe/Rome

## Scope checked

- Issue #25 state and acceptance text.
- Latest main commits and prior audit comments.
- README, `docs/EVIDENCE-PRESERVATION.md`, and `versions/VERSIONS.md`.
- Current repository metadata and connected-account permissions.
- Exact-tip push CI for prior checkpoint tip `5c83b48c88778a602148fe388b2dccc3e4d60d2c`.

## Current repository metadata

- Repository: `ViktorIXAI/claryel-autonomous`
- Visibility: public
- Default branch: `main`
- Connected permissions: admin/maintain/push/triage/pull

## Exact-tip CI observed

For `5c83b48c88778a602148fe388b2dccc3e4d60d2c`:

- `devsecops`: success (run 48847181631)
- `hard-v6 scoring contracts`: success (run 48847181700)
- `contour self-tests`: success (run 48847181722)
- `secret-scan`: failure (run 48847181688)

### Secret-scan evidence

The workflow job `gitleaks` (job 150202667245) completed with:

- scanner self-test: success
- current checkout scan: failure
- sanitized summary: 11 findings, all `absolute_local_path|metadata`
- `credential_like`: 0
- vendored metadata exceptions: 18
- reported top files:
  - `docs/claryel01-to-p3001-migration-2026-11-18.md`
  - `hardware/load/p2005-load-report.py`
  - `hardware/inventory/CLARYEL01.md`
  - `scripts/tavern-motion/motion-fps-monitor.sh`
  - `scripts/tavern-motion/tavern-motion-hook.sh`
  - `scripts/tavern-motion/motion-tavern-watch.sh`
  - `scripts/tavern-motion/install-motion-tavern-root.sh`
  - `scripts/tavern-motion/motion-tavern.conf`
  - `scripts/tavern-motion/ha-latch-timestamp-semantics.py`
  - `scripts/taverna-greeting/taverna-greeting-e2e-test.py`
  - `scripts/taverna-greeting/wav-profile.py`

The workflow intentionally withholds raw findings and instructs a maintainer to inspect the private local report. This checkpoint records the evidence without attempting speculative remediation, deletion, exemption, or bypass.

## Acceptance status

Issue #25 remains open and is not independently verified complete. The 723-entry inventory remains structural rather than item-by-item content-audited; contradiction/evidence disposition and owner questions remain incomplete; current-facing GitHub metadata wording remains unresolved; and exact-tip security CI is not fully green.

No historical material, benchmark/raw evidence, workflow, security policy, production settings, or metadata was deleted or silently rewritten.
