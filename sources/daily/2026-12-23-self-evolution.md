# Daily Research Summary 2026-12-23: Hierarchical Failure Attribution, Scientific Harness RSI, and Organizational Structures

**Date:** 2026-12-23  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on hierarchical decomposition with causal failure attribution, closed-loop scientific experimentation for harness improvement, and persistent organizational structures with cost-benefit evolution.

## Selected Papers

### 1. TreeHarness: Verified Task-Decomposed Search Trees for Experience Retrieval and a Causal Data Engine toward Recursive Self-Improvement
**arXiv:** 2612.34417 (submitted 21 Dec 2026)  
**Core claim + evidence:** Casts long-horizon execution as search over a four-layer task tree (Task, Subtask, Manipulation, Step). Attributes every failure to the layer whose verified condition broke, enabling precise backtracking from checkpoints. Action candidates from multi-layer prompting of a frozen WAM plus analytic actions. Search trees serve as experience retrieval index and causal data engine for later fine-tuning. On RoboCasa365, frozen WAM + TreeHarness reaches 78.7% official / 75.6% unseen kitchens (no restore) vs lower for policy alone and other harnesses; 90.6%/89.6% with restore. Experts fine-tuned on causal data further improve.  
**Concrete tasks for harness:**  
- Introduce hierarchical task decomposition with explicit success conditions per layer in the ledger.  
- Require failure attribution to the first broken condition; store paired (failed candidate, successful alternative) from the same checkpoint as evidence.  
- Retrieve similar hierarchical trees as context for repair proposals.  
**Potential risks:** Over-decomposition increases overhead; attribution quality depends on accurate condition checks; simulation-to-real transfer of conditions may fail; fine-tuning path is outside frozen-model constraint unless carefully gated.

### 2. Recursive Autonomous Science through Self-Improving Agent Harnessing (RAS)
**arXiv:** 2612.33746 (submitted 20 Dec 2026)  
**Core claim + evidence:** Agents improve planning and modeling parts of their harness via closed-loop experimental campaigns graded on discovery (measurements) and learning (prediction quality). Each step edits the weaker stage; screens by replay/simulation/new runs, keeps only if separate runs confirm gain (exceeds 1 SE). Answer guard prevents memorized designs from entering harness. On Autonomous Science Bench, raises GPT-5.6 Luna resolution from 19% to 67% and Sonnet 5.5 from 19% to 86% (vs 33%/64% flat control); matches or exceeds larger frontier models at ~1/30 cost. Unseen biology campaign: both executors from 0 to 2/6 passes with evolved procedures. Code at https://ras.open-ssi.org.  
**Concrete tasks for harness:**  
- Add dual scoring (discovery vs learning/prediction quality) for research or diagnostic tasks in the ledger.  
- Require confirmation on independent runs or replay before admitting harness edits that target planning or modeling.  
- Enforce answer-guard style isolation so solutions do not leak into reusable procedures.  
**Potential risks:** High cost of real experimental confirmation; simulation/replay may not capture noise; confirmation threshold may reject useful but high-variance edits; answer guard may be incomplete if not formally checked.

### 3. Organizational AGI: From Autonomous Agents to Self-Evolving Organizations
**arXiv:** 2612.31967 (submitted 19 Dec 2026)  
**Core claim + evidence:** Shifts target from single agents to persistent self-evolving agent organizations that adapt roles, communication structure, shared memory, and collaboration rules under safety controls. Formalizes five organizational work levels, two-axis maturity (autonomy vs assurance), four-module architecture (collective cognition, environment execution, organization coordination, safety governance), and cost-benefit self-evolution objective (structural updates must earn back communication + human review costs). Analysis across 210 architectures/benchmarks shows gains from adaptive communication, coordination code updates from past runs, and durable collaboration rules; performance retained under agent replacement.  
**Concrete tasks for harness:**  
- Treat persistent shared structures (roles, handoff rules, shared memory entries) as first-class ledger objects with provenance and cost accounting.  
- Require cost-benefit justification (measured reduction in communication or review overhead, or quality gain) before admitting structural changes.  
- Log turnover/replacement resilience: re-evaluate after simulated or real agent swap.  
**Potential risks:** Organizational overhead can exceed benefits on short-horizon tasks; shared mutable state increases coordination bugs; cost-benefit metrics may be gamed; safety governance may lag structural evolution.

### 4. FormalEcon: A Multi-Agent System for Formal Verification and Problem Solving in Economic Theory
**arXiv:** 2612.23709 (submitted 15 Dec 2026)  
**Core claim + evidence:** Multi-agent system around Lean for verifying published economic theory and solving open problems without answer keys. Role separation (statement writing, proving, independent auditing); records assumption-to-text links, checks definition compatibility, pairs refuted claims with Lean-verified counterexamples + companion proofs. On textbook + 4 papers (110 results): proved 83 as printed, counterexamples for 25 (22 with companions), 2 unproved. Answered all 213 formalizable parts of 98 doctoral problems. Open-sourced audited Lean library (3883 theorems etc.).  
**Concrete tasks for harness:**  
- Introduce independent auditor role or external verifier for high-stakes claims in the ledger (paired evidence outside the proposer).  
- Require assumption-provenance links and compatibility checks before reusing formalized rules or rubrics.  
- Store verified counterexamples alongside failed claims.  
**Potential risks:** Formalization overhead high; Lean/proof assistant integration complex; economic domain may not transfer directly; incomplete formalization can create false security.

## Broader Scientific Influences
- **Systems engineering / robotics:** Hierarchical verified decomposition and causal attribution (TreeHarness) for precise repair and experience reuse.
- **Scientific methodology:** Closed-loop experimentation with dual grading and independent confirmation (RAS) for reliable procedure evolution under noisy feedback.
- **Sociology / organizational theory:** Persistent roles, shared memory, collaboration rules, and cost-benefit institutional evolution (Organizational AGI) that outlive individual agents.
- **Economics / formal methods:** Role-separated verification with assumption tracking and counterexample generation (FormalEcon).

## Practical Takeaways for the Current Harness
- Add hierarchical condition tracking and failure-attribution entries to the autonomy ledger; store paired alternatives from the same checkpoint.
- For research or diagnostic loops, adopt dual scoring + independent-run confirmation gates before ledger admission.
- Treat shared structural objects (roles, rules, memory) with explicit cost-benefit and turnover resilience checks.
- Strengthen independent audit / external evidence requirements for critical claims.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
