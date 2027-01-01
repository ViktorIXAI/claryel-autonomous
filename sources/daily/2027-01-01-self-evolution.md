# Daily Self-Evolution Research Summary 2027-01-01

Selected four recent works (Dec 28–31 2026) with empirical held-out results, reproducibility indicators (code/data links where present), and direct applicability to a frozen-model harness that admits changes only under paired evidence and records them in an autonomy ledger.

## 1. EvoCost: Cost-Effective Agents via Harness Self-Evolution (arXiv:2612.50163)

**Core claim + evidence:** Harness self-evolution can proactively reduce unnecessary interactions (via support-DAG dependency reconstruction + outcome signals) and translate opportunities into reusable edits, cutting inference cost while preserving or improving task score. Across 4 benchmarks × 3 backbones (12 settings), mean cost reduction 22.7%; performance preserved or improved in 10/12. Uses parallel patch generation, merging, and Hybrid Gating with stage-dependent cost/quality thresholds. Paired validation of candidate vs incumbent on development set.

**Concrete tasks for harness / autonomy process:**
- Instrument traces to build lightweight support DAGs (or dependency graphs) linking steps to terminal outcomes; log which interactions are ancestors of final decisions.
- Add a cost-aware discovery pass that proposes skip/collapse/batch/redirect edits; require paired re-run evidence that quality does not regress and cost decreases before ledger admission.
- Introduce Hybrid-style gating: individual edit screen + composed-merge validation under explicit multi-objective thresholds (quality ≥ baseline, cost ≤ baseline × factor).
- Log cost (token or energy proxy), quality, and dependency evidence for every candidate in the autonomy ledger.

**Potential risks:** Over-aggressive batching or skipping can discard needed evidence on long-horizon or non-deterministic tasks; DAG construction quality depends on annotator fidelity; stage-dependent thresholds may mask regressions if not held-out.

## 2. EviMap: Measured Evidence as Memory for Self-Improving LLM Agent Harnesses (arXiv:2612.48915)

**Core claim + evidence:** Apparent post-edit fixes are often confounded by variance; independent retests of 63 “fixes” on OfficeQA showed original harnesses still pass 31.9% of six new trials even when all prior attempts failed. EviMap is a shared measured-evidence memory that guides edits and separates overall gain assessment from individual fix claims. Improves mean test accuracy over Meta-Harness baseline by +6.3 pp on OfficeQA and +8.6 pp on BrowseComp-Plus (three searches per method). Replacing proposer diary with the map + guidance raises OfficeQA from 62.6% to 64.8%.

**Concrete tasks for harness / autonomy process:**
- For every candidate repair, require an independent paired retest (fresh seeds/reps) of the original harness on the same failure cases before treating the edit as causal.
- Maintain a versioned evidence map (or ledger section) of measured pass rates, failure classifications, and overall vs per-task gains; use it as retrieval context for future proposals.
- Gate ledger admission on overall non-regression (or positive delta) measured separately from individual case recoveries.
- Log “would-have-succeeded-anyway” probability estimates where variance is high.

**Potential risks:** Extra retests increase measurement cost; map can become stale or biased if not periodically refreshed; over-reliance on historical evidence may slow adaptation to silent distribution shifts.

## 3. Cadence: bounded two-tempo recursive self-improvement in language-model agents (arXiv:2612.46053)

**Core claim + evidence:** Explicit separation of scopes enables safe bounded RSI: episode-local skill library (admitted only after local completeness predicate), persistent versioned playbook rewritten by a coach between episodes, and external promotion rule that requires the candidate to strictly outscore an unchanged incumbent on the same promotion world. Model weights, coach procedure, exam, seeds, and promotion rule remain fixed. On Minecraft technology-tree benchmark, selected playbook averaged 4.88 milestones vs 4.00 (initial) and 3.50 (Voyager-style). Code available.

**Concrete tasks for harness / autonomy process:**
- Separate local (task- or episode-scoped) editable components from persistent core harness; admit local skills only under a lightweight local predicate + paired check.
- Require strict paired superiority (candidate > incumbent on identical seeds/world) before promoting any persistent change to the autonomy ledger.
- Keep promotion criteria, seeds, and evaluation harness outside the editable scope of the proposer.
- Log promotion decisions with the exact paired scores and world identifier.

**Potential risks:** Strict same-world promotion can be overly conservative and slow progress; local libraries may bloat if predicates are weak; assumes a clear “world” that can be replayed identically.

## 4. Polyphony: Recursive Self-Improvement for Agent Red-Teaming (arXiv:2612.44660)

**Core claim + evidence:** Decoupling per-case local trainers (coverage-first scheduling) from an asynchronous integrator (optimistic checks + closed-loop repair), with a case graph for full provenance, enables joint evolution of harness + playbook at scale. Frozen final attacker raises held-out attack success rate from 74.9% to 91.6% (and reduces messages 34.1%) on training target, and transfers zero-shot to unseen framework (71.9% → 79.6%). Self-evolution also refactors harness (eager loading → on-demand routing) to resolve scaling bottlenecks.

**Concrete tasks for harness / autonomy process:**
- Introduce a lightweight provenance graph (or ledger extension) linking proposals, trials, merges, and outcomes for multi-edit or multi-source changes.
- Experiment with optimistic/batch integration: accept provisional merges after re-running contributing cases + rotating sample of prior cases; reopen on regression.
- Monitor for harness bloat and require explicit refactoring proposals (e.g., routing instead of eager loading) gated by paired cost + quality evidence.
- For safety-critical or verification loops, log coverage and residual failure rates under the same protocol.

**Potential risks:** Optimistic checks can temporarily admit regressions that closed-loop repair must catch; case-graph complexity grows; red-teaming focus may not transfer directly to constructive harness tasks without adaptation of success criteria.

## Broader influences noted
Systems engineering (dependency graphs, modular scope separation, provenance), statistical/experimental methodology (independent retests, paired strict superiority, overall-gain separation), and multi-agent coordination (local exploration + centralized integration).

All four papers keep model weights frozen and emphasize empirical validation on held-out or retested data, aligning with the harness requirement of paired evidence before ledger admission.