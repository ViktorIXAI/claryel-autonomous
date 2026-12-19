# Daily Research Summary 2026-12-19

## Selected Papers

### 1. Recurva: Explicit Recursive Self-Improvement via Nested Loops (arXiv:2612.29132)
**Core claim + evidence:** Nested-loops protocol makes RSI explicit by having outer layers optimize inner improvement mechanisms, with separation of method-visible feedback (X) from sealed held-out evaluation (Y), immutable snapshots, hierarchical accounting, and event logs. On CyberGym, Harness² raises reproduction rate from 28.47% to 42.87%; no significant gain on Harvey LAB (scarce headroom, no objective feedback). A/B on retention rule shows overfitting to visible feedback.
**Concrete tasks:** Implement X/Y feedback separation in autonomy cycles; require immutable snapshot + event log entry for every nested proposal; add hierarchical resource accounting to ledger.
**Risks:** Overhead of nested evaluation; risk of still overfitting if Y seal is incomplete; infrastructure complexity.

### 2. NavRSI: Navigating Multi-Objective Recursive Self-Improvement of Agent Harnesses (arXiv:2612.25663)
**Core claim + evidence:** Uses evolving Pareto frontier to guide search directions and NavSkill to distill per-objective success/failure experience for targeted hook edits. Under matched token budgets across 4 benchmarks and 5 models, outperforms baselines on overall score and hypervolume; strong cross-benchmark transfer and robustness to alternative proposers.
**Concrete tasks:** Score proposals on multi-objective Pareto (utility, safety/cost/tokens); distill short NavSkill-style entries into ledger from verified outcomes; pilot-screen candidates before full evaluation.
**Risks:** Computational cost of frontier maintenance; skill distillation may inject noisy experience if verification is weak; multi-objective trade-offs require operator-defined priorities.

### 3. Evaluating Recursive Self-Improvement for Agent Token Efficiency (arXiv:2612.22689)
**Core claim + evidence:** With model fixed, adapted RSI methods can reduce whole-task token cost under quality constraint. Across 5 benchmarks with repetitions, 3/15 pairs used fewer tokens at equal/higher quality. AFlow: -79.7% tokens on HotpotQA via fewer demos; RRSI: -22.7% on ALFWorld. Code available.
**Concrete tasks:** Add quality-constrained cost gate (tokens/calls) to admission; prefer measure-then-revise for budget exceedances; log token delta vs quality on held-out.
**Risks:** Quality threshold may be too loose leading to subtle regressions; inheritance benefit unproven; limited to tested methods.

### 4. Self-Evolving Agents with Anytime-Valid Certificates (SEA, arXiv:2607.00871)
**Core claim + evidence:** Confines self-modification to steering adapter + versioned harness around frozen base; admits only via anytime-valid gates emitting auditable certificates against fixed error budget. Verifier-in-the-loop mechanisms (best-of-N, micro-step, self-repair, etc.) supply dense signals. On 52-instance SWE-bench subset, isolates +4/+5 from suite on strong models; event logs confirm mechanisms prevent regressions.
**Concrete tasks:** Prototype anytime-valid certificate + error-budget ledger entry for each admitted edit; add self-repair primitive selection by measured fix-rate; version harness snapshots.
**Risks:** Single-run results on expensive evals (variance unknown); gates can only select existing behaviors; certificate overhead.

## Proposed Tasks
1. Add X/Y feedback separation and snapshot logging to the autonomy ledger (from Recurva).
2. Implement multi-objective Pareto scoring and pilot screening for proposals (from NavRSI).
3. Introduce quality-constrained token-cost gate on harness admissions (from Token Efficiency).

**Question for operator:** Which of these (or combination) should be prioritized for a paired-evidence prototype in the next cycle? Prefer starting with ledger extensions (snapshots + multi-objective scores) before any code changes to production paths?
