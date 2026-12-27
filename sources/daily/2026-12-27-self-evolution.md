# Daily Research Summary 2026-12-27: Modular Plug-and-Play Evolution, Multi-Objective Pareto Navigation, and Ordered Code-Policy-LM Harnesses

**Date:** 2026-12-27  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on modular fixed-loop evolution with scale-to-internalize pipelines, multi-objective trade-off navigation with skill distillation, and ordered decision architectures with runtime guards/shields.

## Selected Papers

### 1. RSI-Galaxy: Evolve, Scale and Internalize Harness for General Agents
**arXiv:** 2612.41368 (submitted 24 Dec 2026)  
**Core claim + evidence:** Unifies Evolve (plug-and-play Fixed Main Loop optimizing five selective modules: Prompt/Plan/Tool/Memory/Compact via bounded Generate→Analyze→Evolve with preflight and sandbox isolation), Scale (1,000+ MCP services → 10k+ verifiable tasks into diverse Harness Galaxy), and Internalize (SFT distillation of high-efficiency traces including hard cases). Test-time plug-and-play on DeepSeek-V4.1-Flash lifts AutomationBench +6.33 pp, MCPMark Verified +5.51 pp, SkillsBench +4.79 pp; reproduces on Codex avg +4.48 pp (concentrated on non-Easy). Collection-scale evolution lifts training coverage 52.4% → 79.5% (+27.1 pp), cuts median turns 1.67×; internalized into Qwen3.6-27B beats Static Pass@4 on all three benches under native harnesses.  
**Concrete tasks for harness:**  
- Pin invariant mechanics in a fixed main loop; evolve only selective modules under bounded revisions with preflight checks and isolation.  
- Log per-module contribution and hard-case coverage deltas in the autonomy ledger as paired evidence.  
- For high-value traces, consider distillation candidates only after explicit non-regression on held-out probes.  
**Potential risks:** Per-task specialization may not transfer without careful module gating; large-scale aggregation cost; distillation can embed non-generalizable shortcuts if hard-case selection is biased.

### 2. NavRSI: Navigating Multi-Objective Recursive Self-Improvement of Agent Harnesses
**arXiv:** 2612.25663 (submitted 16 Dec 2026)  
**Core claim + evidence:** Addresses multi-objective RSI (utility, safety, token consumption, tool-call cost). Uses evolving Pareto frontier to guide search toward underperforming objectives and under-covered trade-offs. NavSkill distills per-objective experience from successes/failures to guide targeted modifications while preserving prior gains. Across four benchmarks and five backbones under matched token budgets, outperforms baselines on best-harness overall score and Pareto hypervolume; strong cross-benchmark generalization and robustness to alternative proposers/harnesses.  
**Concrete tasks for harness:**  
- Track multi-objective metrics (quality, safety incidents, token/cost) on paired runs; require Pareto non-regression before ledger admission.  
- Maintain a lightweight evolving skill base of per-objective lessons with provenance; retrieve for targeted proposals.  
- Log frontier position and objective deltas as evidence.  
**Potential risks:** Pareto navigation increases evaluation cost; skill distillation may overfit to observed objectives; incomplete objective coverage can hide regressions on unmeasured dimensions.

### 3. The Harness: One Agent Harness for Anything that Acts
**arXiv:** 2612.39739 (submitted 23 Dec 2026)  
**Core claim + evidence:** Open platform turning a foundation model into a policy for any embodiment via ordered decisions: code, then learned policy, then language model. Model writes programs that perceive/act/check; programs call bounded skills; agent-written guards react without model query; fixed shield checks every command. Configurable models/skills/tools/embodiments. Max setting: 72.12 Score (64.58% SR) on 34 non-Open RoboDojo tasks; +13.0 pp on OSWorld (59.4% vs 46.4% GUI policy); Minecraft Ender Dragon defeated from empty inventory in 46 min with zero deaths (reflex tree 0.001 s median). Code public.  
**Concrete tasks for harness:**  
- Introduce ordered decision layers (fast code/guards first, model only when needed) with explicit shield/guard checks logged in the ledger.  
- Require agent-written self-checks or guards to be evaluated on paired failure + solved probes before promotion.  
- Measure residual model-query rate and latency under the ordered architecture.  
**Potential risks:** Guard/shield incompleteness can create false safety; embodiment-specific ordering may not generalize to pure software harnesses; configuration surface increases attack/regression surface.

### 4. RING-Nav: A Recursive Self-Improving Harness for Training-Free Generalist Navigation
**arXiv:** 2612.34244 (submitted 21 Dec 2026)  
**Core claim + evidence:** Contextualized navigation state unifies task progress, spatial evidence, episodic memory, and tool feedback for a frozen VLM. RSI experience graph records contextualized tool transitions and outcomes, retrieves relevant past experience, and guides subsequent decisions without weight updates. Unifies spatially grounded tool orchestration with experience-driven improvement. Higher success rates than baselines on single-task and heterogeneous multi-stage navigation.  
**Concrete tasks for harness:**  
- Record contextualized tool-transition outcomes (state + action + result) in an experience graph with retrieval for similar situations.  
- Gate promotion of retrieved guidance on paired non-regression.  
**Potential risks:** Graph growth and retrieval noise; over-reliance on past transitions can miss novel conditions; state abstraction quality critical.

## Broader Scientific Influences
- **Systems engineering:** Modular fixed main loops with selective module evolution and isolation (RSI-Galaxy); multi-objective Pareto navigation for competing constraints (NavRSI).  
- **Control theory / safety engineering:** Ordered decision hierarchies with runtime guards and fixed shields (The Harness).  
- **Cognitive science:** Experience graphs and skill bases for retrieval-augmented adaptation without parameter updates (RING-Nav, NavSkill).

## Practical Takeaways for the Current Harness
- Pin core invariants in a fixed loop; evolve only selective modules under bounded, isolated revisions with explicit coverage logging.
- Adopt multi-objective tracking (quality + safety + cost) and Pareto non-regression gates before autonomy ledger admission.
- Introduce ordered fast-path guards/shields that reduce unnecessary model queries; log residual query rates.
- Maintain a lightweight experience/skill store of contextualized outcomes for retrieval as proposal context, gated by paired evidence.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
