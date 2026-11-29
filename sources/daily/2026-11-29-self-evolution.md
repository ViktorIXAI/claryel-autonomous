# Daily Self-Evolution Research Summary 2026-11-29

Selected four recent papers with strong empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger.

### Agentic Harness Engineering: Observability-Driven Automatic Evolution of Coding-Agent Harnesses (arXiv:2604.25850)
Core claim: Three matched observability pillars (component: file-level editable surfaces; experience: layered drill-down evidence from trajectories; decision: self-declared prediction verified by next-round task outcomes) turn every harness edit into a falsifiable contract, enabling autonomous evolution without trial-and-error collapse.
Evidence: Ten iterations lift Terminal-Bench 2 pass@1 from 69.7% to 77.0%, surpassing Codex-CLI (71.9%) and self-evolving baselines ACE/TF-GRPO; frozen harness transfers to SWE-bench-verified (highest aggregate, 12% fewer tokens) and yields +5.1 to +10.1 pp cross-family gains; ablations localize gains to tools/middleware/memory rather than system prompt. Code released.
Concrete tasks: Represent current harness surfaces (gates, fixers, validators, telemetry) as explicit file-level components with stable interfaces. For each autonomy proposal, require a change manifest that declares predicted task-level outcomes; accept only if next paired hard-bank evaluation verifies the prediction or reverts at component granularity. Distill recent failure traces into a layered evidence corpus (summary + drill-down) for the proposer.
Risks: Regression foresight is weak (self-predictions reliable for fixes but near-random for regressions); non-additive component interactions can cap gains when stacking edits.

### Beyond Weight Updates: Evolving Agent Harnesses for Domain Specialization (arXiv:2611.25380)
Core claim: Evolving the agent harness (system prompt, tool schemas, skill library, planning scaffolding) while keeping the policy frozen recovers most of the gains of weight-based specialization at a small fraction of the compute and avoids SFT failure modes such as shortened reasoning chains.
Evidence: On Codev (Claude Code-style agent) across SWE-bench Verified, OfficeBench, and Terminal-Bench: harness-only recovers most of weight-only gains; combined path is best; harness adapters are loadable per domain, compose with RL, and require no GPU training. GEPA reflective evolutionary optimizer used.
Concrete tasks: Treat current autonomy ledger patterns as domain-specific harness adapters. Prototype a reflective outer loop that proposes modular harness edits from paired hard-bank contrasts and measures recovery of any prior rejected proposals under a fixed evaluation budget (paired, non-production). Log compute (tokens) versus score gain relative to any baseline weight-update analog if available.
Risks: Domain adapters can overfit the current bank and fail to transfer; reflective optimizer may amplify noisy evaluation signals (see Resolution Hypothesis).

### Agent Harness Awareness: Turning Verified Telemetry into Operational Control for Tool-Using Agents (arXiv:2611.05391)
Core claim: Agents suffer operational blindness—the harness possesses verified telemetry (tool health, recent failures) that the model does not; supplying a small, fresh, verified state snapshot before consequential actions reduces policy regret dramatically while retaining host authority over measurement and enforcement.
Evidence: 216-decision ablation across three models reduced mean observable policy regret by 96.9% and raised single-dispatch completion from 69.4% to 95.8%; live end-to-end replication with injected faults achieved zero excess cost and 9/9 completion versus 5/9 control.
Concrete tasks: Expose a verified telemetry snapshot (recent gate outcomes, tool-health flags, protected-case status) to the solver immediately before any repair or self-modification proposal. Measure reduction in avoidable retries or regressions on a frozen hard-bank subset versus current blind proposals (paired).
Risks: Snapshot can leak sensitive operational detail if not carefully scoped; over-reliance on telemetry may suppress useful exploration when health signals are incomplete.

### Metacognitive Loop Components for Agent Harnesses (cognitive science influence)
Core claim (from systems-engineering / psychology synthesis): Monitoring and control functions (recorder of episodes, detector of procedure failure, learner of replacement, gate for admission, controller of reasoning effort) can be externalized in the harness to close a metacognitive loop without weight updates.
Evidence: Conceptual mapping from cognitive monitoring literature to practical harness components; aligns with existing admission-control and verification papers in the reading list.
Concrete tasks: Map current autonomy ledger, gates, and validators onto the five components (recorder/detector/learner/gate/controller). Add an explicit detector step that flags when a previously accepted rule has stopped converting failures, and require a gate check before any controller adjustment of retry or budget policy.
Risks: Incomplete mapping can create overlapping or conflicting control paths; detector thresholds may produce false positives that freeze useful rules.

**Broader scientific note (systems engineering / cognitive science):** Observability pillars and metacognitive externalization supply measurable admission and control surfaces that reduce reliance on scalar scores and close the gap between harness knowledge and model decisions.

**Proposed concrete tasks (2026-11-29):**
1. Prototype file-level component representations + change-manifest prediction verification for the last three autonomy proposals (paired hard-bank evaluation only).
2. Add a verified telemetry snapshot before any repair proposal and measure avoidable-retry reduction on a frozen 20-failure subset.
3. Map existing gates/validators onto the metacognitive five-component loop and flag one missing detector or gate for operator review.

**Question for operator:** Approve a controlled, non-production experiment that implements the observability-style change-manifest verification and the verified-telemetry snapshot on a frozen subset of the hard bank (no production code changes, no hard-bank modifications)? Yes / No / Modify.
