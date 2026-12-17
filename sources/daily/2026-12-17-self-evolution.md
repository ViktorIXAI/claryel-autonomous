# Daily Self-Evolution Research Summary 2026-12-17

## Selected Papers

### 1. Anydev-Auto: A Self-Improving System for AI Inference, from Human-in-the-Loop to Fully Automatic (arXiv:2612.10445, Dec 2026)
**Core claim + evidence:** Combines a coding worker agent, a stateful Verified Harness (checks evidence, restores context after compaction, controls exit), and an RSI loop that diagnoses guidance gaps, writes general Verifier rules, and tests them via offline paired replay before human approval. On LingBot-VA / Jetson AGX Thor: worker alone 3.37	imes, +Verified Harness 4.86	imes, full RSI 10.1	imes (920.9 ms) with 100% native CUDA Graph. Controlled fixed-snapshot tests: RSI-evolved Verifier 1.97× faster than early Verifier and 2.27× faster than unguided frontier agent. Additional deployments show large speedups; experience reuse cuts tokens 94.5%.

**Concrete tasks for harness:**
- Strengthen stateful verification: retain experimental/execution context across compaction and require evidence check before task exit; log unpaired or late-effect incidents in the ledger.
- For harness-rule proposals, require offline paired-replay validation on a fixed snapshot of past runs before operator approval and ledger admission.
- Measure guidance-gap reduction and residual failure rate under paired runs.

**Risks:** High API cost per optimization run (~$110–125); human approval bottleneck; risk of verifier rules that overfit to observed guidance gaps.

### 2. Armil: Verifiable Recursive Self-Improvement of AI Infrastructure (arXiv:2612.11567, Dec 2026)
**Core claim + evidence:** When an optimizer inherits its own modifications, aggregate-metric gates admit silent numerical errors that corrupt the baseline and block later repairs. Armil requires independent operator verification (Aritheia) plus automated controller promotion. Serving: DeepSeek V4.1 Flash improved its own 8-GPU stack across 11 versions, 10.17× throughput, 88.5% lower replay time, 1M-token context preserved. Training: 1.61–1.64× on TPU workloads with gradient/validation-loss checks. On VRSI-Bench, Aritheia rejected faulty candidates that passed replay/output tolerances; pure replay screening promoted faults and rejected correct repairs, raising validation loss 9.1–9.5%.

**Concrete tasks for harness:**
- Add an independent verification gate (separate context or deterministic checker) for any self-modification that affects execution semantics or numerical behavior, in addition to aggregate success metrics.
- Log silent-error rate and baseline-corruption incidents; require non-regression on protected numerical/invariant checks before ledger promotion.
- Maintain versioned snapshots of the harness state for recoverability checks.

**Risks:** Independent verifier may become a bottleneck or itself require evolution; false negatives on valid but numerically subtle changes.

### 3. Mitigating Overfitting in Recursive Self-Improvement via Information-Theoretic and Calibrated Semantic Verification (arXiv:2612.19209, Dec 2026)
**Core claim + evidence:** Harness RSI on frozen weights improves a small development suite but degrades on OOD traffic. Overfitting appears as information-inefficient memorization or information-compact spurious shortcuts (omitting preconditions/checks). Introduces a single-backbone two-stage cascade (MDL-Gate with NetMDL > 0 and capacity bounds, then RSI-Verifier with calibrated LoRA and Leave-One-Hunk-Out pruning). Raises compact-shortcut rejection from 0% to 91.7% (AUROC 0.972); improves OOD accuracy on several benchmarks (e.g., TextGrad 69.45% → 75.56%, SWE-bench OOD 50% → 62.5%) while reducing regression breakage.

**Concrete tasks for harness:**
- Prototype an information-theoretic or complexity filter (e.g., edit size, entropy, or NetMDL-style) on proposed harness patches before full validation; reject low-entropy shortcuts that omit checks.
- Require calibrated semantic verification or LOHO-style pruning on held-out slices for ledger admission; measure OOD transfer separately from in-suite gain.
- Log memorization vs shortcut signals in the autonomy ledger.

**Risks:** Overly strict filters may reject useful domain-specific adaptations; calibration overhead on small models.

### 4. RoboRSIBench: Benchmarking Recursive Self-Improvement in Embodied Agents (arXiv:2612.25122, Dec 2026)
**Core claim + evidence:** Rising success on a practiced task can reflect trajectory memorization rather than transferable competence. RoboRSIBench provides 30 dynamic tasks organized in a three-tier skill-dependency DAG with fine-grained physical verification. Two-stage Playground-Exam protocol (practice budget with graded resets, then freeze experience and isolated exam). Contrasts Zero-Shot, Direct Practice, and DAG Transfer for two RSI agents, distinguishing reusable skill growth from brittle specialization.

**Concrete tasks for harness:**
- Annotate autonomy cycles with transfer type (direct vs near/DAG-style) and require a matched held-out transfer evaluation before treating practice-set gains as evidence of RSI capability.
- Freeze versioned experience snapshots and measure isolated transfer performance separately from in-practice success.
- Flag negative or zero transfer cases for operator review.

**Risks:** DAG construction and physical verification may not map cleanly to software harness tasks; simulation-to-software gap.

### Broader influence: Do AI Agent Teams Earn Their Keep? Recursive Collective Intelligence (arXiv:2612.09314, Dec 2026)
Field test of Recursive Collective Intelligence (RCI) on 45k+ software-work episodes: a multi-agent team earns credit only when it beats the same agents working apart at equal budget. Agent teams take over part of detection but not direction; collective intelligence stops at the criteria the human holds. Suggests organizational/sociological limits on fully autonomous multi-agent harness coordination.

**Potential task:** Log equal-budget team vs solo comparisons in multi-agent autonomy runs and measure whether collective gains exceed solo baselines without expanding the human-held criteria.

## Proposed Concrete Tasks
1. Prototype independent verification gate + versioned snapshot requirement for harness self-modifications that affect execution semantics (inspired by Armil), measured on a non-production subset.
2. Add an information-complexity / shortcut filter (edit size, omitted-check detection) to the proposal admission process and measure OOD vs in-suite delta (inspired by the overfitting paper).
3. Annotate ledger entries with transfer type and require at least one near-transfer measurement before promotion of experience or rule changes.

**Operator question:** Approve prototyping the independent verification gate (separate-context or deterministic checker) plus versioned snapshot logging for a small set of harness-rule proposals on non-production tasks, with paired measurement of silent-error rejection rate before any broader use?
