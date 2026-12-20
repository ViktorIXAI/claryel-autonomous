# Daily Self-Evolution Research Summary 2026-12-20

Selected four works with strong empirical grounding for a frozen-model harness that uses paired evidence and an autonomy ledger.

## 1. vHarness: Formally Verifying AI Agent Harnesses via a Microkernel Architecture (arXiv:2612.20556)

**Core claim + evidence:** Isolates the compact stateful core governing async safety (causal prompt integrity, mediated tool execution, quiescent plugin lifecycles) into a formally verified per-session kernel (Verus), while host services handle I/O. Applied to Pi and DeepSeek Harness: all 17,719 upstream tests pass, all 63 evaluated failure scenarios blocked, prevents 440/846 (52%) historical bugs, adds ~1 ms turn latency (<0.5% overhead).

**Concrete tasks for harness:**
- Add a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) that must be logged in the autonomy ledger before admitting any control-flow or action-interface edit.
- Measure residual unpaired results or late-effect incidents under paired runs after any kernel-adjacent change.
- Prototype generation-checked descriptors or epoch tagging for in-flight state to separate committed vs in-flight control state.

**Potential risks:** Verification overhead or proof complexity if kernel grows; incomplete coverage of plugin/legacy bugs outside the kernel boundary; integration cost with existing TypeScript/Python harnesses.

## 2. HarnessWeaver: Continual Self-Improvement through Task-Conditioned Harness Composition and Model Routing (arXiv:2612.16328)

**Core claim + evidence:** Two-timescale framework that selects executor + compatible components from a typed Living Pool at task time, then proposes model/harness/joint revisions between rounds using execution-based validation. Distinguishes first-encounter transfer from within-batch recovery. On ALFWorld/Omni-MATH: first-encounter success 31.5% → 56.8% (+25.3), Full beats Harness-only and Model-only, token reductions up to 65.5% on Omni-MATH.

**Concrete tasks for harness:**
- Maintain a typed component pool (prompts, skills, processors, tool controls) and log successful model–harness assemblies as reusable playbooks in the autonomy ledger.
- Attribute failures to executor vs harness vs joint before proposing scoped revisions; require execution-based validation that tracks first-encounter transfer separately.
- Gate admission on source recovery + native-peer success; log resource deltas.

**Potential risks:** Pool bloat or interference from irrelevant components; over-attribution to model routing when harness is the true bottleneck; validation cost if every candidate is fully replayed.

## 3. Evaluating Recursive Self-Improvement for Agent Token Efficiency (arXiv:2612.22689)

**Core claim + evidence:** Adapts five RSI methods to revise harnesses of fixed models under a quality constraint. Across five benchmarks with independent repetitions, some method-benchmark pairs achieve large token reductions at equal or higher quality (e.g., AFlow −79.7% tokens on HotpotQA via fewer repeated demonstrations; RRSI −22.7% on ALFWorld). Call counts often change little; inheritance benefit remains open.

**Concrete tasks for harness:**
- Add quality-constrained token/cost gates: accept harness revisions only if mean quality ≥ baseline and tokens/cost decrease (or within margin) under paired runs.
- Prefer measure-then-revise for budget-exceeding candidates; log predicted vs observed token deltas.
- Track whether inheritance (prior successful edits) outperforms direct edits at equal evaluation cost.

**Potential risks:** Quality constraint too loose allows silent regressions; token savings concentrated on demonstration-heavy or checker-heavy workflows and may not transfer; early revisions may miss the quality threshold.

## 4. What Do Additional Agents Buy? A Controlled Comparison of Single- & Multi-Agent Systems (arXiv:2612.28759)

**Core claim + evidence:** On recent strong models (Sonnet 5, Gemini 3.8 Flash), optimized single-agent systems match or beat multi-agent systems across reasoning, automation, research, and SWE tasks, usually at lower cost (up to 3×) and lower latency. MAS outperforms mainly on older/weaker backbones where fresh subagent contexts counteract early stopping. Optimizers usually return SAS when free to choose either.

**Concrete tasks for harness:**
- Before spawning subagents, require a paired comparison (same test-time compute) showing MAS advantage on the specific failure mode; log the comparison in the ledger.
- Prefer single-context workflows with modular control/verification hooks unless evidence shows context contamination or early stopping.
- Measure coordination-failure rate vs single-agent baseline under paired evidence.

**Potential risks:** Over-generalization from the tested models; residual cases where specialized subagents still help; optimizer bias toward SAS.

## Broader influence note
Social-norm and agent-society papers (e.g., Guiding Social Norm Formation among LLM Agents) suggest treating multi-agent interaction rules as evolvable structural priors, but evidence remains largely simulation-based and should be gated behind paired empirical transfer before ledger admission.

## Proposed concrete tasks
1. Implement the invariant checklist + paired residual-incident logging for control-flow edits (from vHarness).
2. Add typed-assembly logging and first-encounter transfer annotation to the autonomy ledger (from HarnessWeaver).
3. Pilot a quality-constrained token gate on the next batch of harness proposals (from token-efficiency paper).
