# Daily Research Summary 2026-12-25: Dual-Scored Science Loops, Reference-Guided Gates, Recursive Improver Limits, and Measured Recoverability

**Date:** 2026-12-25  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on dual-scored confirmation gates for scientific loops, reference-trajectory diagnosis with dual quality/performance gates, empirical limits of recursive harness improvement (RHI), and measurable preconditions (verifier strength + recoverability) for unattended changes.

## Selected Papers

### 1. Recursive Autonomous Science through Self-Improving Agent Harnessing
**arXiv:** 2612.33746 (submitted 20 Dec 2026)  
**Core claim + evidence:** Agents improve their own harnesses via closed-loop experimentation on Autonomous Science Bench. Each campaign is scored on discovery (what is measured) and learning (predictive model quality); the weaker stage is edited. Edits are screened by replay/simulation/new runs and kept only when separate confirmation runs confirm the gain. Answer guard prevents memorized designs from entering the harness. RAS raises resolution of GPT-5.6 Luna from 19% to 67% and Sonnet 5.5 from 19% to 86% (vs 33%/64% flat control), matching or exceeding frontier agents at ~1/30 cost. Evolved procedures transfer to an unseen biology campaign.  
**Concrete tasks for harness:**  
- Add dual scoring (discovery vs prediction/quality) to research or diagnostic loops in the autonomy ledger; edit only the weaker stage.  
- Require independent-run confirmation (replay or fresh) before ledger admission of any harness edit.  
- Implement a simple answer-guard / isolation check so campaign-specific answers cannot leak into reusable procedures.  
**Potential risks:** Confirmation cost on noisy or expensive tasks; dual-score calibration may miss interactions between stages; answer guard can be incomplete if leakage paths are indirect.

### 2. HarnessEvolve: Learning from Reference Trajectories for Reliable Agent Self-Evolution
**arXiv:** 2609.00829 (submitted 1 Sep 2026)  
**Core claim + evidence:** Decouples execution, evaluation, optimization, and gating. Generates reference trajectories (with ground-truth) and aligns failed executions against them to locate the first divergence (credit assignment). Clusters errors for systematic patterns. Candidate updates must pass a quality gate (no data leakage or prompt bloat) and a performance gate (improves current batch without degrading recent batches), with epoch-end held-out validation. Improves accuracy substantially (e.g., CloudCoreNetwork-QA 43.4% → 86.9% on Qwen3.6-27B, outperforming GEPA by 21.6 points).  
**Concrete tasks for harness:**  
- For tasks with known answers or verifiable outcomes, generate or cache reference trajectories and log first-divergence points as paired evidence in the ledger.  
- Enforce dual gates before admission: quality (leakage/bloat check) + performance (non-regression on recent + held-out paired runs).  
- Cluster recurring failure modes from the ledger and propose component-targeted edits only against the dominant cluster.  
**Potential risks:** Reference generation cost or unavailability on open-ended tasks; gate thresholds may be brittle across domains; over-reliance on reference alignment can miss novel failure modes not present in references.

### 3. Improving the Improver: Does Recursive Harness Improvement Emerge in Web Search Agents?
**arXiv:** 2612.14010 (submitted 8 Dec 2026)  
**Core claim + evidence:** Tests whether Recursive Harness Improvement (RHI) emerges when a creator role improves the harness of an executor (both using the same fixed model). Generation-wise evaluation under identical conditions shows evolved creators can beat the initial creator, but gains fluctuate across generations rather than accumulate. Co-evolution improves evidence recall on some benchmarks, but continued creator evolution is task-dependent and executor gains do not accelerate. Effective creators produce compact, measurement-centered harnesses but attribute edits only within single rounds.  
**Concrete tasks for harness:**  
- Log generation-wise (or iteration-wise) improver performance separately from executor performance in the autonomy ledger; do not assume monotonic improvement.  
- Add a stopping or freeze rule for the improver role when gains stop accumulating under paired held-out evaluation.  
- Prefer measurement-centered, compact edits; require explicit cross-round side-effect checks before admitting multi-iteration changes.  
**Potential risks:** Apparent first-to-last gains can mask non-monotonic or reversing progress; task-dependent behavior makes automatic stop rules hard to calibrate; single-round attribution misses compounding side effects.

### 4. Recoverability and Verifier Strength: Two Measured Preconditions for Unattended Agent Self-Improvement
**arXiv:** 2610.27465 (submitted 20 Oct 2026)  
**Core claim + evidence:** Defines two measurable quantities for unattended updates: verifier strength σ (agreement of the operational verifier, often an LLM judge, with a trusted reference) and recoverability (cost and completeness of undoing a change). A change may run unattended only if both are adequate and measured. On a real platform and τ^{2}-bench, LLM judges sometimes scored identically regardless of input (9/37 settings) without error; only saved-copy rollbacks restored original behavior (regenerated undos did not); deployed changes altered 17% of task outcomes beyond run-to-run noise.  
**Concrete tasks for harness:**  
- Measure and log verifier strength periodically against a reference set of paired cases; refuse unattended admission if strength is unmeasured or below threshold.  
- Require immutable snapshots of harness state before any edit; prefer snapshot rollback over regenerated undo; record recoverability status in the ledger.  
- Track outcome divergence (beyond normal variance) while a change is live and flag for human review if it exceeds a threshold.  
**Potential risks:** Measuring verifier strength requires a trusted reference that itself may drift; snapshot storage cost; strict gates reduce autonomy and may delay useful improvements.

## Broader Scientific Influences
- **Scientific methodology:** Dual scoring of discovery vs learning + independent confirmation runs (paper 1) mirrors experimental design and replication standards.
- **Systems engineering / reliability:** Reference-trajectory credit assignment and dual quality/performance gates (paper 2); measured recoverability and verifier strength as admission preconditions (paper 4).
- **Cognitive / decision science:** Non-monotonic, fluctuating gains in recursive improvement and single-round attribution limits (paper 3) highlight the need for explicit progress tracking rather than assuming compounding self-improvement.

## Practical Takeaways for the Current Harness
- Introduce dual scoring and independent confirmation gates for any research or diagnostic loops before ledger admission.
- Where verifiable outcomes exist, log reference-aligned first-divergence points and enforce quality + non-regression gates.
- Track improver-generation performance separately; add explicit stop/freeze conditions when gains do not accumulate under paired evaluation.
- Measure verifier strength against reference cases and require snapshot-based recoverability before considering any unattended change.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
