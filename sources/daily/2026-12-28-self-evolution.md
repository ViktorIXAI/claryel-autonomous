# Daily Research Summary 2026-12-28: Formal Contract Verification for Harness Repair, Recursive Optimizer Improvement, Embodied Transfer Benchmarks, and Second-Order Diagnosis

**Date:** 2026-12-28  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on formal verification of harness contracts leading to production repairs, two-loop recursive improvement of the improver with structured mechanism evidence, large-scale transfer measurement under distribution shifts, and second-order diagnostic repair to avoid first-order thrashing.

## Selected Papers

### 1. KiroLean: Lean-Checked Contracts for Context, Memory, and Tool Use in Agent Harnesses
**arXiv:** 2612.33911 (submitted 21 Dec 2026)  
**Core claim + evidence:** Models agent harnesses as interacting extended state machines. Coding agents recover contracts, build executable Lean models, attempt proofs, and connect results to implementations via differential testing and counterexample replay. Applied to open-source KiroCrew, exposed correctness failures in context management, concurrent execution, and tool-use enforcement. Proofs established scoped guarantees (ownership, tool permissions, persistence, cancellation); counterexamples flagged bugs. Resulted in merged production harness fixes.  
**Concrete tasks for harness:**  
- Maintain a lightweight invariant checklist of harness contracts (tool-result pairing, ownership, cancellation finality, persistence consistency) with Lean-style or executable differential checks against implementations.  
- Require counterexample replay or differential failure evidence before admitting repair proposals to the autonomy ledger.  
- Log proof/check outcomes and residual incidents under paired runs as evidence.  
**Potential risks:** Model-implementation gaps can produce false counterexamples; high cost of formal modeling; incomplete contracts leave residual bugs.

### 2. Understanding the "Recursive" in Recursive Self-Improvement: Lessons from Automated Kernel Optimization (RSI-Kernel)
**arXiv:** 2612.33075 (submitted 20 Dec 2026)  
**Core claim + evidence:** Coding agents plateau by tuning around unchanged bottlenecks. RSI-Kernel decouples accepted kernel, structured mechanism evidence (including failures), and conditional search policy. Inner loop: evidence-guided refinement; outer loop: distill reusable rules and initialize successor policies from learned parents. With upfront policy learning (~16M tokens), beats strong coding agents on QuantMatmul (+3.01 / +4.07 pts); lifts held-out operator +4.27 pts; late promotions after 500 versions (+10.19 pts, 2.42-2.60x); explicit rules cut plateau-escape cost 6x; parent inheritance improves under matched feedback.  
**Concrete tasks for harness:**  
- Separate accepted harness state from structured mechanism evidence (positive + negative) and search policy.  
- Add an outer-loop rule distillation step that initializes future proposals from prior successful policies; require paired non-regression.  
- Log mechanism evidence and rule provenance in the autonomy ledger.  
**Potential risks:** Evidence accumulation cost; distilled rules can embed domain-specific shortcuts; parent inheritance may propagate early biases.

### 3. RUA-Arena: Benchmarking Recursive Self-Improvement for Robot-Use Agents
**arXiv:** 2612.37516 (submitted 22 Dec 2026)  
**Core claim + evidence:** Harness-centric benchmark comparing seven harnesses on three base models across four robots and eight scenes (4,410 episodes from 539 instances). Practice → Freeze → Transfer protocol under targeted shifts (scene, object, task rule, instruction, embodiment, compositional) with RGB-only and isolated verification. Self-improvement transfers strongly on capable models (best adaptive harness 68.9% held-out success) but stalls on weaker ones; leading harness shifts across models and latency budgets.  
**Concrete tasks for harness:**  
- Explicitly measure RSI-lift / transfer delta under controlled shifts before multi-round admission; flag capability-threshold effects.  
- Freeze artifacts (hash + read-only) for held-out evaluation; log residual transfer gaps.  
- Prefer per-backbone, time-aware evaluation of ledger changes.  
**Potential risks:** Embodiment-specific transfer may not generalize to pure software; evaluation cost of large shift suites; weak models show limited benefit.

### 4. Second-Order Problem Solving for Recursive Self-Improvement in Formal Verification (SO-RSI)
**arXiv:** 2610.05701 (submitted Oct 2026, revised)  
**Core claim + evidence:** Standard RSI is first-order (patches symptoms). SO-RSI monitors traces for recurrence, opposing edits, and expectation mismatch to trigger mechanism investigations with diagnostic probes and persistent inquiry memory. Accumulates causal evidence for structural edits. On Lean 4 proof generation and Verus verifiable code, improves held-out pass rates by +21.8 and +25.8 pp over naive RSI under matched 24h budgets; suppresses recurrence and zero-progress loops.  
**Concrete tasks for harness:**  
- Add lightweight monitors for structural anomalies (recurrence of failure modes, opposing successive edits) before proposing repairs.  
- Require distinguishing probes or causal evidence for mechanism-level changes; log predicted vs observed in ledger.  
- Gate promotion on held-out non-regression after second-order diagnosis.  
**Potential risks:** Extra diagnostic cost; false anomaly triggers; inquiry memory can grow noisy without pruning.

## Broader Scientific Influences
- **Formal methods / theorem proving:** Lean-checked contracts and counterexample-driven repair (KiroLean); second-order diagnostic inquiry in verification workflows (SO-RSI).
- **Systems engineering / optimization:** Two-loop separation of state, evidence, and policy with parent inheritance (RSI-Kernel).
- **Robotics / control under distribution shifts:** Practice-freeze-transfer protocols measuring capability thresholds (RUA-Arena).

## Practical Takeaways for the Current Harness
- Strengthen harness invariant checks with executable differential or counterexample evidence before ledger admission of repairs.
- Separate mechanism evidence store from search policy; distill rules for outer-loop initialization under paired non-regression.
- Explicitly log transfer / RSI-lift under shifts and freeze artifacts for held-out evaluation.
- Monitor for first-order thrashing signals and require second-order causal evidence for structural changes.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
