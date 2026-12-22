# Self-Evolution and Broader Scientific Influence Reading List

This file collects key papers on agent harness self-evolution and related scientific domains. It is maintained for practical use by the autonomous agent: each entry includes what can be turned into concrete tasks.

Daily dated summaries live under sources/daily/.

## Daily Summary 2026-12-22

See full write-up in `sources/daily/2026-12-22-self-evolution.md`.

Selected four works focused on behavioral rubrics as an implementation-agnostic interface for harness evolution with hierarchical provenance memory (RHE), explicit nested-loops RSI infrastructure with sealed held-out evaluation and snapshots (Recurva), formal verification of async-safety kernels via microkernel (vHarness), and quality-constrained token-efficiency RSI on fixed models. Broader influence from systems engineering (microkernel isolation) and cognitive science (structured experience consolidation).

Key practical takeaways for the harness:
- Extract and store behavioral rubrics (desired behavior + context + boundaries + evidence) in the ledger; retrieve similar historical rubrics as context for proposals.
- Enforce separation of method-visible feedback from sealed held-out evaluation; require immutable snapshots and event logs for nested proposals before ledger admission.
- Require a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) logged in the ledger; measure residual unpaired or late-effect incidents under paired runs.
- Add quality-constrained token/cost gates; accept revisions only if quality holds and cost decreases under paired runs; prefer measure-then-revise.

## Daily Summary 2026-12-21

See full write-up in `sources/daily/2026-12-21-self-evolution.md`.

Selected four works focused on bidirectional policy-harness co-optimization with alternation (DuetHarness), brain-oriented memory consolidation for RSI (BoRSI), robustness of RSI under silent environment changes (RSI-Drift), and information-theoretic + calibrated semantic gates against harness overfitting. Broader influence from complementary learning systems in cognitive science.

Key practical takeaways for the harness:
- Alternate harness proposals with re-evaluation under the frozen model on historical + current versions; require mutual non-regression before admission.
- Annotate experiences with applicability boundaries and shared-relation anchors; consolidate before promotion.
- Add diagnostic re-runs of mastered tasks to detect silent shifts; gate further evolution on stability.
- Apply information-complexity / omitted-check filters to proposals; measure OOD separately.

