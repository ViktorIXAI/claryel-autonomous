# Daily Research Summary 2026-12-26: Held-Out RSI Lift, Complementary Learning Gates, Behavioral Rubrics, and Hypothesis-Guided Repair

**Date:** 2026-12-26  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on empirical held-out evaluation of recursive harness edits (RSI lift), cognitive-science-inspired fast/slow complementary gates against negative flips, implementation-agnostic behavioral rubrics with transfer, and hypothesis-guided selective repair.

## Selected Papers

### 1. RSIBench: Can AI Agents Improve Their Own Harnesses?
**arXiv:** 2612.41450 (submitted 24 Dec 2026)  
**Core claim + evidence:** Introduces RSIBench with 100 verifier-backed tasks across Terminal, Environment Learning, SWE, and Science, split train/held-out. Fixed-weight models revise an open-source Pi harness over 5 rounds using trajectories; revisions accepted only if they improve training score. RSI lift = final held-out score − initial held-out score. Across 7 models, mean lift +3.75 pp (bootstrap 95% CI +1.93 to +5.80); Claude Opus 5 +8.33 pp overall and positive in all domains; some models show training gains that reverse on held-out. Code and data public.  
**Concrete tasks for harness:**  
- Define and log an analogous “RSI lift” or paired held-out delta for any multi-round harness proposals before ledger admission.  
- Require explicit train-vs-held-out separation in autonomy proposals; reject or flag when training gains do not transfer under paired evaluation.  
- Track which modules/edits pass the training gate and measure their contribution to held-out delta.  
**Potential risks:** Gate on training only can hide non-transfer; small held-out sets increase variance; domain-specific transfer patterns may not generalize to the hard bank.

### 2. CLS-RSI: Complementary Learning Systems for Recursive Self-Improving Agents
**arXiv:** 2612.35114 (submitted 21 Dec 2026, revised 22 Dec)  
**Core claim + evidence:** Draws from complementary learning systems (CLS) theory (cognitive science). Fast “wake” stage admits scoped skills/code only if they fix more than they break on paired probes of recent failures and already-solved tasks (efficacy + locality via negative flips). Slow “sleep” stage promotes to always-on core only if held-out loss stays within re-evaluation noise (generality). Outperforms 12 baselines (incl. GEPA, ACE, ADAS, MetaHarness) on 9 benchmarks (avg 77.11 vs 68.35 strongest); 83.33% on Terminal-Bench 2.0; only method above initial harness on every transfer benchmark.  
**Concrete tasks for harness:**  
- Add a fast-stage locality gate: any candidate edit must be evaluated on a paired probe set of recent failures + previously solved hard-bank tasks; reject if negative flips exceed a noise threshold.  
- Separate scoped/temporary experiences from always-on core rules; require held-out non-regression before promotion.  
- Log negative-flip counts and probe outcomes in the autonomy ledger as paired evidence.  
**Potential risks:** Probe-set construction cost and bias; noise thresholds need calibration; slow promotion may delay useful consolidation.

### 3. From Failures to Evolution: Behavioral Rubrics for Self-Evolving Agent Harnesses
**arXiv:** 2612.33053 (submitted 20 Dec 2026)  
**Core claim + evidence:** Behavioral rubrics (desired behavior + context + boundaries + evidence) act as an implementation-agnostic interface between execution traces and harness edits. Hierarchical experience memory preserves provenance. On SWE-bench Verified and AppWorld, RHE outperforms prior harness-evolution and experience methods across three backbones; rubrics discovered on SWE transfer effectively to AppWorld.  
**Concrete tasks for harness:**  
- Extract and store compact behavioral rubrics from failed/successful paired runs in the ledger, with provenance links.  
- Retrieve similar historical rubrics as context when proposing new edits.  
- Prefer rubric-guided edits over direct trajectory patching for better transfer.  
**Potential risks:** Rubric quality depends on extraction fidelity; over-general rubrics may under-constrain; storage and retrieval overhead.

### 4. Let Agents Fix It: Autonomous Safety Repair for Fine-Tuned LLMs
**arXiv:** 2612.40244 (submitted 24 Dec 2026)  
**Core claim + evidence:** Hypothesis-Guided Autonomous Safety Repair: agent forms mechanistic hypotheses, prioritizes distinguishing experiments, applies controlled interventions (weight edits), and revises hypotheses on predicted-vs-observed discrepancies. Reduces unsafe rate on every of 8 model-task pairs while retaining >98% of task gains on average; with GPT editor, HEx-PHI mean unsafe 9.85% → 1.63%.  
**Concrete tasks for harness:**  
- For recurring harness failure clusters, require an explicit hypothesis + distinguishing paired probe before proposing an edit.  
- Log hypothesis, predicted effect, and observed delta in the ledger; revise or discard on mismatch.  
- Prefer minimal, selective edits that restore the failing case without regressing solved cases.  
**Potential risks:** Hypothesis space can be incomplete or misleading; distinguishing probes may be expensive; residual side effects if probes miss interactions.

## Broader Scientific Influences
- **Cognitive science:** Complementary learning systems (fast episodic/scoped vs slow semantic/core consolidation) directly inform the two-speed gates and negative-flip locality checks (paper 2).
- **Systems engineering / verification:** Held-out RSI lift and train/held-out separation (paper 1); hypothesis-driven distinguishing experiments (paper 4).
- **Behavioral / interface design:** Implementation-agnostic rubrics as a stable specification layer (paper 3).

## Practical Takeaways for the Current Harness
- Introduce an explicit held-out / transfer delta (“RSI lift” analogue) logged before any multi-round autonomy admission.
- Add a fast-stage locality gate that measures negative flips on paired failure + solved probes; promote to core only after slow-stage held-out non-regression.
- Store and retrieve behavioral rubrics with provenance as proposal context.
- Require hypothesis + distinguishing evidence for targeted repairs; log predicted vs observed.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
