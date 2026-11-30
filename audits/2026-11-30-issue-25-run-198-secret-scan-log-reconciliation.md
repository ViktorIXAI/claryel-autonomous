# Issue #25 bounded audit — run 198

- Observation date: 2026-11-30 (UTC date; exact tool observation timestamp not recorded in this file).
- Scope: re-opened the exact-tip secret-scan failure from run 196 using the workflow job summary and decoded job log; no source files or security policy were changed.
- Issue: #25 remains open.
- Pre-write current tip: ccab4587a2b6fb4776d426b34e623febd548ad1f.
- Repository metadata: public, not archived, default branch `main`; owner permission remains `admin`.
- Exact-tip CI evidence reviewed: workflow run `46323495523`, job `gitleaks`, job id `141536830724`, for prior exact tip `362306b9cd0f99a03b773453891967254fa610e6`.
- Decoded job result: the self-test passed with 5 intentional canary findings; the current-checkout strict scan failed with 11 findings, all classified as `absolute_local_path|metadata`. The report also recorded `credential_like: 0` and 18 vendored metadata exceptions. The workflow intentionally does not upload the raw report and instructs a maintainer to inspect the private report locally.
- Affected paths exposed by the sanitized summary: `docs/claryel01-to-p3001-migration-2026-11-18.md`, `hardware/load/p2005-load-report.py`, `hardware/inventory/CLARYEL01.md`, `scripts/tavern-motion/motion-fps-monitor.sh`, `scripts/tavern-motion/tavern-motion-hook.sh`, `scripts/tavern-motion/motion-tavern-watch.sh`, `scripts/tavern-motion/install-motion-tavern-root.sh`, `scripts/tavern-motion/motion-tavern.conf`, `scripts/tavern-motion/ha-latch-timestamp-semantics.py`, and `scripts/taverna-greeting/taverna-greeting-e2e-test.py`. The sanitized output does not provide line numbers or enough context to determine whether each path is harmless historical metadata, a false positive, or a real disclosure.
- Security decision: no ignore rule, exception, deletion, redaction, or rewrite was added. The available evidence is insufficient to classify the findings safely without the maintainer's private local report and line-level review. This preserves historical material and avoids silently weakening the gate.
- Remaining blockers: maintainer-local inspection and disposition of the 11 findings; then a fresh exact-tip secret-scan verification. Other issue #25 acceptance gaps remain: exhaustive repository-wide semantic coverage, complete revision-by-revision provenance mapping, contradiction/owner closure, exact-tip documentation/link QA, authoritative current-tip CI, and resolution of the documented duplicate-audit defect.
- Decision: keep issue #25 open; do not send completion email; do not disable the automation.
