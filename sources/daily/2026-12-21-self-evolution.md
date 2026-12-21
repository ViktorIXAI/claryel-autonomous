# Daily Research Summary — 2026-12-21

Selected four strongest recent papers with empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger.

### DuetHarness: Bidirectional Policy-Harness Co-Optimization for LLM Agents (arXiv:2612.30014)
**Core claim + evidence:** Policy and harness form a common-payoff game; alternating approximate best-response updates (editor revises harness from rollouts while policy frozen; policy trains against current + historical harnesses) outperform one-sided optimization. On three agent benchmarks with Qwen3.5-9B, consistent gains over vanilla and baselines; ablations attribute gains to alternation. Code available.
**Concrete tasks:** For frozen-model setting, prototype an alternating ledger cycle: (1) propose harness edits from paired failure traces with frozen model, score on practice + held-out; (2) if accepted, log historical harness versions and re-evaluate the same model under the new harness on a fixed task slice to measure interaction effects; require mutual non-regression before ledger admission. Measure delta under paired runs.
**Potential risks:** Policy updates in original work may not transfer; risk of co-adaptation overfitting to visible feedback without sealed evaluation; historical harness pool may increase evaluation cost.

### BoRSI: Brain-Oriented Recursive Self-Improvement for Agents (arXiv:2612.24958)
**Core claim + evidence:** Inspired by complementary learning systems and sleep consolidation, organizes memory into episodic, long-term (abstraction of shared relations with roles/boundaries), and working memory to reduce overfitting while enabling reuse. Achieves leading performance on standard benchmarks and long-horizon SE (83.93% held-out DeepSWE, 94.64% AppWorld).
**Concrete tasks:** Annotate autonomy proposals with explicit applicability boundaries and relation anchors drawn from prior ledger entries; require a consolidation step that extracts shared mechanisms (not instance literals) before promoting experiences; measure near-transfer vs direct reuse under paired evidence.
**Potential risks:** Abstraction may discard useful instance-specific repairs; cognitive analogy may not map cleanly to software ledger without additional verification gates.

### RSI-Drift: Do Recursively Self-Improving Agents Evolve in the Right Direction When the World Changes? (arXiv:2612.21771)
**Core claim + evidence:** On 165 multi-round tasks with silent environment changes, agents remain reliable in static settings (91-100%) but drop to 41-60% after change, primarily from failing to notice the shift and continuing old skills (>83% of wrong results reported as done).
**Concrete tasks:** Add a lightweight change-detection probe to the autonomy process: periodically re-run a small diagnostic slice of previously mastered tasks and flag variance exceeding historical noise as a potential environment shift; require operator review or sealed re-evaluation before further self-modification. Log detection latency and false-positive rate under paired runs.
**Potential risks:** Over-sensitive probes may trigger unnecessary freezes; silent changes outside the diagnostic slice remain undetected.

### Mitigating Overfitting in Recursive Self-Improvement via Information-Theoretic and Calibrated Semantic Verification (arXiv:2612.19209)
**Core claim + evidence:** Dual regimes of harness overfitting (information-inefficient memorization vs compact spurious shortcuts). Single-backbone two-stage cascade (MDL-Gate + calibrated RSI-Verifier with LOHO pruning) on a small model raises shortcut rejection to 91.7% (AUROC 0.972), improves OOD accuracy across shifts including cross-repo SWE-bench (50% → 62.5%), and halves regression breakage, with zero extra rollouts.
**Concrete tasks:** Prototype a lightweight pre-admission filter on harness proposals: compute simple description-length or edit-entropy proxy plus an omitted-check detector (e.g., missing verification calls); reject or flag high-risk low-entropy edits that omit preconditions; measure OOD transfer separately from in-suite gain under paired evidence before ledger admission.
**Potential risks:** Filter may reject valid concise repairs; calibration of semantic stage requires domain-disjoint data that may be scarce.

## Key practical takeaways for the harness
- Alternate harness proposals with re-evaluation under the frozen model on historical + current versions; require mutual non-regression before admission.
- Annotate experiences with applicability boundaries and shared-relation anchors; consolidate before promotion.
- Add diagnostic re-runs of mastered tasks to detect silent shifts; gate further evolution on stability.
- Apply information-complexity / omitted-check filters to proposals; measure OOD separately.

Broader note: cognitive science (complementary learning systems) supplies a structural prior for separating episodic evidence from consolidated mechanisms in the autonomy ledger.