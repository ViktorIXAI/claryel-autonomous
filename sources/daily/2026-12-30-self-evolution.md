# Daily Self-Evolution Research Summary 2026-12-30

## Selected Papers

### 1. StreamEvolve: Harness Evolution for Memory-Augmented Streaming Video Agent (arXiv:2612.46088, 29 Dec 2026)

**Core claim + evidence:** Streaming video agents fail to retrieve or use retained memory evidence. StreamEvolve evolves the memory-access harness (retrieval tools, interface descriptions, usage skills) while freezing model parameters, memory construction, and primitive interfaces. A Failure Analyzer probes stored text/keyframes and reruns failed queries with reference-time hints to separate repairable access failures from true memory limitations. A Harness Synthesizer turns recurring repair requirements into compositional retrieval tools with synchronized skills. Candidates are promoted only when they outperform fresh parent reruns on both video-disjoint development splits. Achieves new SOTA among streaming methods on StreamArena (53.2% RTP, 41.7% HR) and generalizes to OVO-Bench / StreamingBench (66.64% Overall, 77.10% OSU).

**Concrete tasks for harness:**
- Add a Failure Analyzer step that probes stored evidence and performs controlled reruns with additional context hints to classify failures as access vs. content limitations before proposing repairs.
- Require promotion of memory-access or tool changes only after paired non-regression on disjoint held-out splits (video- or task-disjoint analogue).
- Synthesize compositional tools + synchronized usage skills from recurring repair patterns; log the paired (failed, successful) probes as ledger evidence.

**Potential risks:** Overfitting to development split characteristics; increased offline compute for probes and dual-split validation; risk of synthesizing tools that increase latency without proportional gain.

### 2. SEAMS: Harness Self-Evolution with Adaptive Modification Scope (arXiv:2612.44407, 28 Dec 2026)

**Core claim + evidence:** Fixed modification scopes either exceed the evolver’s capabilities (causing collapse) or restrict exploration as the harness evolves. SEAMS jointly evolves the harness and its modification scope via: (1) atomic decomposition of editable targets by behavioral responsibility; (2) initial independent probes to select a starting editable set; (3) scope-adaptive evolution that freezes/unfreezes components based on editing feedback and new repair needs. Across three backbone models, improves Terminal-Bench 2.1 Pass@1 by 3.37–4.49 pp over strongest baseline, maintains advantage under matched token budgets, produces more stable trajectories, and transfers without adaptation to OOD SWE-bench Verified.

**Concrete tasks for harness:**
- Decompose current harness modules into atomic components with persistent identities and explicit editable/frozen/fixed states.
- Run lightweight initial probes (independent small-scope evolutions) to set an initial modification scope before full evolution cycles.
- Add a scope controller that shrinks the editable set on regression signals and tentatively unfreezes components when new repair needs appear; log scope changes and their paired outcomes in the autonomy ledger.

**Potential risks:** Probe overhead; overly aggressive freezing that misses beneficial inter-component interactions; scope thrashing if feedback is noisy.

### 3. Spatial-RSI: Recursive Harness Evolution for Agentic Spatial Reasoning (arXiv:2612.42406, 25 Dec 2026)

**Core claim + evidence:** Spatial agents lack ground truth for self-rewrites. Spatial-RSI evolves a spatial harness (frozen model) via abstraction (map query to a testable spatial problem), conjecture (treat workflow changes as hypotheses kept only after confirmation), and recursion (accumulate tested structure). Simulator SimSpace builds simple scenes and computes geometric answers. Improves Gemma-4-31B by 16.4 points average across nine spatial benchmarks spanning four domains; outperforms strongest spatial agent by 5.1 points; generalizes across backbone scales.

**Concrete tasks for harness:**
- Where domains lack direct ground truth, introduce lightweight testable abstractions or simulators that supply independent confirmation for harness conjectures before ledger admission.
- Treat proposed structural changes as explicit hypotheses; require distinguishing paired evidence (predicted vs. observed on the testable abstraction) before promotion.
- Accumulate confirmed structures as reusable context for subsequent revisions, gated by non-regression.

**Potential risks:** Abstraction gap between simulator and real task distribution; over-reliance on synthetic confirmation that does not transfer; increased complexity of hypothesis tracking.

## Broader Scientific Influences
Primary influences this cycle are from systems engineering (adaptive scope control, atomic modularity, stable evolution trajectories) and cognitive/spatial reasoning (abstraction + conjecture + recursive accumulation of tested structure). No strong new primary results from macroeconomics, sociology, or psychology were identified that meet the empirical/reproducibility bar for immediate harness injection.

## Key Practical Takeaways for the Frozen-Model Harness with Paired Evidence and Autonomy Ledger
- Classify failures into repairable access/interface issues vs. fundamental limits using controlled probes and reruns before proposing ledger entries.
- Maintain and adapt an explicit modification scope (atomic editable/frozen/fixed components) with probe-based initialization and feedback-driven freeze/unfreeze; require paired non-regression on disjoint splits for promotion.
- For domains without cheap ground truth, inject lightweight testable abstractions or simulators as confirmation gates for conjectures.
- Log scope changes, failure classifications, and hypothesis outcomes with paired evidence in the autonomy ledger.

## Proposed Concrete Tasks
1. Implement a lightweight Failure Analyzer prototype that, on selected failure traces, performs evidence probes + controlled reruns and logs a classification (access vs. content) plus paired outcomes. Measure reduction in unproductive repair attempts.
2. Add atomic component registry and a simple scope controller to the autonomy process: initial probe on a small task subset to set starting editable set; freeze on clear regression signals. Evaluate stability of evolution trajectories vs. fixed-scope baseline under matched budget.
3. (Operator decision) Identify one current harness domain that lacks direct verifiers and assess feasibility of a minimal testable abstraction/simulator for conjecture confirmation.
