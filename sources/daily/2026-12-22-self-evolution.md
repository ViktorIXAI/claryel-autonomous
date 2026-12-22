# Daily Research Summary 2026-12-22: Behavioral Rubrics and Explicit Nested RSI Infrastructure

**Date:** 2026-12-22  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on behavioral abstraction, formal verification of control logic, and explicit recursive infrastructure.

## Selected Papers

### 1. From Failures to Evolution: Behavioral Rubrics for Self-Evolving Agent Harnesses (RHE)
**arXiv:** 2612.33053 (submitted 20 Dec 2026)  
**Core claim + evidence:** Behavioral rubrics serve as an implementation-agnostic interface between execution evidence and harness modifications. Each rubric captures desired behavior, applicable context, boundary constraints, and supporting evidence. Hierarchical experience memory preserves provenance (evidence → rubric → realization + outcomes). Evaluated on SWE-bench Verified and AppWorld across three backbone models; consistently outperforms prior harness-evolution and experience-based methods. Rubrics discovered on SWE-bench Verified transfer effectively to AppWorld.  
**Concrete tasks for harness:**  
- Extract behavioral rubrics (desired behavior + context + boundaries + evidence) from failed trajectories before proposing harness edits.  
- Store rubrics in the autonomy ledger with links to supporting traces and prior realizations.  
- Require retrieval of similar historical rubrics as context for new proposals.  
**Potential risks:** Over-abstraction that loses critical implementation details; rubric quality depends on accurate diagnosis; transfer may fail if context boundaries are poorly specified.

### 2. Recurva: Explicit Recursive Self-Improvement via Nested Loops
**arXiv:** 2612.29132 (v2, 19 Dec 2026)  
**Core claim + evidence:** Nested-loops protocol makes recursive improvement explicit. Each layer is a self-contained loop; outer layer optimizes the improvement mechanism of the inner and evaluates candidates by executing the inner loop. Separates method-visible feedback (X) from sealed held-out evaluation (Y). Provides immutable snapshots, hierarchical resource accounting, and persistent event logs. Case study Harness² raises CyberGym reproduction from 28.47% to 42.87%; no significant gain on Harvey LAB (limited objective feedback and headroom). A/B testing of retention thresholds shows overfitting risk when gating is within noise.  
**Concrete tasks for harness:**  
- Enforce separation of method-visible feedback from sealed held-out evaluation for all nested proposals.  
- Require immutable snapshots and full event logs before ledger admission of multi-layer changes.  
- Log resource accounting per layer.  
**Potential risks:** Added infrastructure complexity; sealed evaluation may slow iteration if not carefully budgeted; false confidence if noise is not accounted for in gating.

### 3. vHarness: Formally Verifying AI Agent Harnesses via a Microkernel Architecture
**arXiv:** 2612.20556 (submitted 13 Dec 2026)  
**Core claim + evidence:** Isolates async-safety control logic in a small, verified per-session kernel (Verus). Three-layer verification: interrupt-safe causal refinement, induction over call sequences, composition with async host model. Applied to Pi and DeepSeek Harness: all 17,719 upstream tests pass, all 63 failure scenarios blocked, prevents 440/846 (52%) historical bugs, ~1 ms latency overhead (<0.5%).  
**Concrete tasks for harness:**  
- Maintain a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) logged in the ledger.  
- Require evidence of residual unpaired or late-effect incidents under paired runs before admitting control-flow edits.  
- Consider microkernel-style isolation for the most critical control surfaces.  
**Potential risks:** Verification effort is high for new surfaces; incomplete modeling of host effects; overhead may accumulate if not carefully scoped.

### 4. Evaluating Recursive Self-Improvement for Agent Token Efficiency
**arXiv:** 2612.22689 (submitted 14 Dec 2026)  
**Core claim + evidence:** RSI can reduce whole-task token cost while preserving quality under explicit constraints. Adapted five methods to revise harnesses with model fixed; selected low-cost revisions under quality constraint. Across five benchmarks with independent repetitions, some method-benchmark pairs achieved equal or higher quality with fewer tokens (e.g., AFlow –79.7% tokens on HotpotQA via fewer repeated demonstrations; RRSI –22.7% on ALFWorld). Call counts often stable.  
**Concrete tasks for harness:**  
- Add quality-constrained token/cost gates: accept only if quality holds (or improves) and cost decreases under paired runs.  
- Prefer measure-then-revise over discard for budget-exceeding candidates.  
- Log token and call deltas explicitly in the ledger.  
**Potential risks:** Quality constraints may be under-specified; token reductions may hide quality regressions on edge cases; inheritance benefits remain open.

## Broader Scientific Influences
- **Systems engineering:** Microkernel isolation of critical control logic (vHarness) provides a concrete pattern for containing verification scope while allowing the rest of the harness to evolve.
- **Cognitive science / psychology:** Hierarchical experience memory with provenance (RHE) parallels structured knowledge consolidation; applicability boundaries help avoid overgeneralization.

## Practical Takeaways for the Current Harness
- Introduce behavioral rubrics as a first-class ledger entry type linking evidence to desired behavior independent of implementation.
- Strengthen sealed held-out separation and snapshot requirements for any nested or multi-layer proposals.
- Enforce quality-constrained cost gates and invariant checklists with paired-run measurement.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
