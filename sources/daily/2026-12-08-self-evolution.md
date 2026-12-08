# Daily Research Summary — 2026-12-08

Selected four strongest recent papers with empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger. Focus on verified experience distillation, budget-aware measure-then-revise, modular gated architecture, and reinforcement-style harness building.

### Verified Experience and Shared Skills for Safe, Speedy, Self-Evolving Coding Agents (arXiv:2612.07455, 2026-12-04)
**Core claim + evidence:** S-Code harness distills candidate Experiences from verified repairs (failing check passes after edit); admits only after approval. Experiences raised success +10.6 / +12.0 pp over no-memory on recurring tasks at two budgets (significant after Holm), 22-23% fewer model calls per solved task, and beat summary memory on all suites/budgets. Gains largest on procedure-shared targets. Open-source code and project page available.
**Concrete tasks:** Implement a lightweight Experience distiller: when a paired gate fails then succeeds after a harness patch, extract a short reusable lesson (condition + repair) and require operator or secondary-evaluator approval before adding to the autonomy ledger or skill store. Measure call reduction and transfer to held-out similar failures.
**Risks:** Primarily coding/terminal tasks; approval step adds latency; may overfit to specific procedures; shared Skills require multi-evaluator consensus.

### Measure Then Revise: Budgeted Compute Routers From a Harness Self-Improvement Loop (arXiv:2611.39968, 2026-11-29)
**Core claim + evidence:** Across 75 full-loop runs and 966 harnesses on τ-bench (unseen tasks, 2	imes token budget): prompt/guards give little gain; Python compute routers generalize (95.6% of 180 beat baseline) but 60.6% exceed budget. Measure-then-revise (use measured tokens to revise expensive routers) cuts budget violations from 38/72 to 2/72, reduces wasted episodes 53%, and all revised seeds achieve positive held-out gains (11.6 ± 2.9 pp vs 5.4 ± 6.4 for discard-and-resample).
**Concrete tasks:** Add a measure-then-revise path to autonomy proposals that exceed token/energy/latency budgets: log per-level consumption, propose a revised router or control policy that stays under budget, and re-evaluate under the same paired evidence before discarding. Track budget-violation rate and held-out delta.
**Risks:** Demonstrated on τ-bench conversational tasks; router edits are Python-code level; assumes measurable intermediate consumption; may still require multiple revision rounds.

### Harnesses That Improve Themselves: A Unifying Framework for Self-Improving Agent Harnesses (arXiv:2611.22299, 2026-11-17)
**Core claim + evidence:** Four editable components (context/state, agent control, action interfaces, verification/recovery) + four-stage loop (diagnose, propose, validate, deploy). Modular gated evolution outperforms prompt reflection and full rewrites on SWE-bench Lite across models/repositories at lower token cost. Provides defenses against prompt bloat, benchmark gaming, and evaluator tampering. Full rewrites tend to overfit or break modules.
**Concrete tasks:** Require every autonomy proposal to name the target component(s) from the four and include a change manifest (expected failure mode + predicted metric delta). Prefer modular patch + held-out validation gate over full rewrites. Log component-level change history in the autonomy ledger.
**Risks:** Results limited to SWE-bench Lite; descriptive framework; modular boundaries may need mapping to current harness structure; no public code of the evaluated system.

### Reinforcement Building: Toward Self-Improving Harnesses for Defensive Software Security Agents (arXiv:2611.36559, 2026-11-26)
**Core claim + evidence:** RB automatically builds the harness for a given model: run on training vulns, grade patches with execution oracle, optimizer proposes edits to agents/tools/delegation/memory, validation gate keeps only strict improvements. No weight updates. Improves repair success of open-weight models by median 77% relative on held-out benchmarks; outperforms ContraFix by 21% relative on SEC-bench; reaches RLVR success with 7.4	imes fewer episodes on Gemma-4-31B.
**Concrete tasks:** Map current gate/fixer/validator surfaces to RB's editable components. Propose one modular harness edit targeting a recurring hard-bank failure cluster and require a strict non-regression gate on a frozen protected subset before acceptance. Measure relative repair-success lift.
**Risks:** Domain-specific (vulnerability repair); requires an execution oracle for grading; optimizer model quality affects proposals; strict improvement gate may reject useful but noisy gains.

**Proposed concrete tasks (2026-12-08):**
1. Prototype an Experience distiller that extracts a short reusable lesson from a successful repair sequence and stores it pending approval in the autonomy ledger.
2. Add a measure-then-revise branch for budget-exceeding autonomy candidates: measure consumption, propose a revised control policy, and re-score under the same paired evidence.
3. Enforce component-level change manifests (map to the four editable components) for all new autonomy proposals and prefer modular patches.

**Question for operator:** Approve a controlled experiment that adds Experience distillation, measure-then-revise budgeting, and component-mapped manifests to the next autonomy cycle (no production code changes, no hard-bank modifications)? Yes / No / Modify.
