# Daily Research Summary — 2026-12-01

Selected three strongest recent papers with empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger.

### Reinforcement Building: Toward Self-Improving Harnesses for Defensive Software Security Agents (arXiv:2611.36559)
**Core claim + evidence:** With rapid model releases, hand-tuned multi-agent harnesses degrade across generations. Reinforcement Building (RB) automatically builds the harness for a given model: in each round it runs the current harness on training vulnerabilities, grades patches with an execution oracle, an optimizer proposes edits to agents/tools/delegation/memory, and a validation gate keeps them only if they strictly improve the harness. No weight updates. Improves repair success of two open-weight models on three held-out benchmarks by 58–750% relative (8.5–36.1 pp). Outperforms ContraFix by 21% relative on SEC-bench; reaches same success as RLVR with 7.4× fewer episodes on Gemma-4-31B.
**Concrete tasks:** Map current gate/fixer/validator surfaces to RB's editable components (agents, tools, edges, memory). Propose one modular harness edit targeting a recurring hard-bank failure cluster and require a strict non-regression gate on a frozen protected subset before any acceptance. Log the number of candidates evaluated versus protected-subset outcome.
**Risks:** Strict improvement gate can freeze progress if variance is high; optimizer may overfit the training vulnerabilities and regress on OOD hard-bank cases.

### Demystifying the Autoresearch Harness: How Context and Skills Shape Self-Evolving Agents (arXiv:2611.28244)
**Core claim + evidence:** Isolates context management vs skill management for long-horizon self-evolving agents. Preserving individually accessible records of past attempts (context folding) outperforms rolling summaries by up to 19.2% across six settings on MLE-Bench and KernelBench. Selectively discarding persistently unused skills outperforms consolidation or promotion to standing rules. Combined MLEvolver achieves 72.7% medal rate on MLE-Bench Lite and 94% fast_1 on KernelBench Level 3 under same budget.
**Concrete tasks:** Prototype context folding (individually accessible digests + on-demand full records) for the last 10 autonomy proposals and measure token cost + hard-bank score versus current summarization (paired, non-production). Track skill/proposal usage and delete persistently unused ones after a protected-subset check.
**Risks:** Folding increases storage; aggressive skill deletion can remove rarely used but critical rules if the usage threshold is misspecified.

### Agent-as-a-Verifier: From Scores to Evidence for General Verification (arXiv:2611.34132)
**Core claim + evidence:** Scalar scores provide no auditable evidence. Role-separated agents inside a claim–obligation–certificate protocol extract a verdict-blind dependency graph, independently compile the acceptance contract, and derive checkable obligations. Deterministic orchestrator owns verdicts. Outperforms SOTA on Terminal-Bench 2.1; detects reward-hacking solutions that fool the official evaluator. Code released.
**Concrete tasks:** Require a minimal claim-obligation certificate (claim DAG + independent contract + audited obligations) before marking any repair Autonomously-adopted. Compare certificate coverage against current gates on the last 5 hard-bank failures (paired).
**Risks:** Certificate construction cost can dominate if applied to every intermediate step; incomplete claim extraction may produce false “not verified” on valid solutions.

**Proposed concrete tasks (2026-12-01):**
1. Prototype one RB-style modular edit (targeting a single recurring failure cluster) with a strict non-regression gate on a frozen protected subset and log candidate count versus outcome (paired, non-production).
2. Implement context folding for the last 10 autonomy proposals and measure token cost + hard-bank score versus current ledger summarization (paired).
3. Add a claim-obligation certificate check to the next autonomy acceptance decision and compare detection of silent/reward-hacking cases against existing gates.

**Question for operator:** Approve a controlled, non-production experiment that implements the RB-style modular edit with strict gate and the context-folding prototype on a frozen subset of the hard bank (no production code changes, no hard-bank modifications)? Yes / No / Modify.
