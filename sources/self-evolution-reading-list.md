# Self-Evolution and Broader Scientific Influence Reading List

This file collects key papers on agent harness self-evolution and related scientific domains. It is maintained for practical use by the autonomous agent: each entry includes what can be turned into concrete tasks.

Daily dated summaries live under sources/daily/.

## Daily Summary 2026-12-21

See full write-up in `sources/daily/2026-12-21-self-evolution.md`.

Selected four works focused on bidirectional policy-harness co-optimization with alternation (DuetHarness), brain-oriented memory consolidation for RSI (BoRSI), robustness of RSI under silent environment changes (RSI-Drift), and information-theoretic + calibrated semantic gates against harness overfitting. Broader influence from complementary learning systems in cognitive science.

Key practical takeaways for the harness:
- Alternate harness proposals with re-evaluation under the frozen model on historical + current versions; require mutual non-regression before admission.
- Annotate experiences with applicability boundaries and shared-relation anchors; consolidate before promotion.
- Add diagnostic re-runs of mastered tasks to detect silent shifts; gate further evolution on stability.
- Apply information-complexity / omitted-check filters to proposals; measure OOD separately.

## Daily Summary 2026-12-20

See full write-up in `sources/daily/2026-12-20-self-evolution.md`.

Selected four works focused on formal verification of async-safety kernels (vHarness), continual task-conditioned harness composition with first-encounter transfer (HarnessWeaver), quality-constrained token-efficiency RSI on fixed models, and controlled evidence that optimized single-agent systems often match or beat multi-agent systems on strong models. Broader note on social-norm formation as a potential structural prior.

Key practical takeaways for the harness:
- Require a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) logged in the ledger before admitting control-flow edits; measure residual unpaired or late-effect incidents under paired runs.
- Maintain a typed component pool and log successful model–harness assemblies as reusable playbooks; attribute failures to executor/harness/joint and track first-encounter transfer separately before ledger admission.
- Add quality-constrained token/cost gates; accept revisions only if quality holds and cost decreases under paired runs; prefer measure-then-revise.
- Before spawning subagents, require paired same-compute comparison showing advantage; prefer single-context modular workflows unless evidence of contamination or early stopping.

## Daily Summary 2026-12-19

See full write-up in `sources/daily/2026-12-19-self-evolution.md`.

Selected four works focused on explicit nested-loops RSI infrastructure with sealed held-out evaluation and snapshots (Recurva), Pareto-guided multi-objective harness optimization with experience distillation (NavRSI), quality-constrained token-efficiency RSI on fixed models, and anytime-valid certificate gates with versioned harnesses around a frozen base (SEA).

Key practical takeaways for the harness:
- Separate method-visible feedback from sealed held-out evaluation; require immutable snapshots and event logs for nested proposals before ledger admission.
- Score proposals on multi-objective Pareto (utility/cost/safety) and distill short per-objective experience entries; pilot-screen before full evaluation.
- Add quality-constrained token/cost gates; prefer measure-then-revise and log deltas under paired runs.
- Prototype anytime-valid certificates against a fixed error budget with versioned harness snapshots and self-repair selection by measured fix-rate.

## Daily Summary 2026-12-17

See full write-up in `sources/daily/2026-12-17-self-evolution.md`.

Selected four works focused on a stateful Verified Harness with offline paired-replay RSI for inference infrastructure (Anydev-Auto, large measured speedups), independent operator verification to block silent numerical errors in self-hosted RSI (Armil), information-theoretic + calibrated semantic gates against harness overfitting and spurious shortcuts, and a DAG-based benchmark separating transferable embodied RSI from memorization (RoboRSIBench). Broader influence from Recursive Collective Intelligence limits on multi-agent teams.

Key practical takeaways for the harness:
- Strengthen stateful verification (retain context across compaction, evidence check before exit) and require offline paired-replay validation of general rule revisions before approval and ledger admission.
- Add an independent verification gate (separate context or deterministic checker) plus versioned snapshots for self-modifications that affect execution semantics or numerical behavior; log silent-error rejection.
- Prototype an information-complexity / shortcut filter (edit size, omitted-check detection, low-entropy rejection) on proposals and measure OOD transfer separately from in-suite gain.
- Annotate cycles with transfer type (direct vs near) and require matched held-out transfer measurement before promoting experience or rule changes.

## Daily Summary 2026-12-16

See full write-up in `sources/daily/2026-12-16-self-evolution.md`.

Selected four works focused on a unifying four-component + four-stage modular gated harness evolution framework (validated on SWE-bench Lite), reinforcement-style oracle-gated harness building for security repair (median 77% relative gains), verified repair-to-Experience distillation with approval gates (S-Code), and counterfactual divergence-state testing of harness edits (ASSAY). Broader influence from Hayek-inspired agent economies.

Key practical takeaways for the harness:
- Map every proposal to one of four editable components (context/state, control, action, verification/recovery) and enforce modular patches with paired held-out validation gates; log component diffs and token deltas.
- Use statistical oracle gates on fixed held-out slices for harness edits; maintain plan ledgers of accepted/rejected edits.
- Distill short Experiences from verified failure-edit-pass sequences and require explicit approval before ledger admission; measure call reduction and near-transfer.
- Localize edits to earliest reliable divergence states and require counterfactual on/off continuations plus sequential confirmation.

## Daily Summary 2026-12-15

See full write-up in `sources/daily/2026-12-15-self-evolution.md`.

Selected four works focused on formal verification of harness control logic via a microkernel for async safety (vHarness), runtime SOP enforcement with machine-checked Lean contracts and plugin guards (TAP), an extensible evaluation framework separating research capability, SI, and RSI with Base–Near transfer controls (RSI-Compass), and generation-wise measurement showing that improver gains fluctuate rather than accumulate (Improving the Improver).

Key practical takeaways for the harness:
- Require a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) logged in the ledger before admitting control-flow edits; measure residual unpaired or late-effect incidents under paired runs.
- Prototype a narrow typed pre-admission gate for tool-call policies with differential-trace logging; gate updates on compliance rate without protected-subset regression.
- Annotate autonomy cycles with RSI level and require a matched-budget evolved-vs-initial improver comparison on a held-out slice; log near-transfer separately and flag negative-transfer cases for operator review.
- When evaluating multi-generation proposals, demand generation-wise improver isolation before treating cumulative gains as evidence of better RSI ability; log per-generation delta and variance.

## Daily Summary 2026-12-14

See full write-up in `sources/daily/2026-12-14-self-evolution.md`.

Selected four works focused on layered locked/evolvable harness evolution with ledger-guided single-layer edits and three-state gates (SearchEvo), hypothesis-driven counterfactual testing of edits at divergence states (ASSAY), recoverability constraints on self-modifications (EvoUndo), and retrospective verifier distillation from post-commit evidence (RVD).

Key practical takeaways for the harness:
- Separate Locked Evaluation Layers from Evolvable Execution Layers; restrict proposals to single primary layer with pre-stated delta and ledger entry; apply three-state gate (Accept/Reject/Invalidate) on practice subset; measure tool reduction and transfer.
- Localize candidate edits at the earliest reliable divergence state between passing and failing runs; require paired on/off continuation from that state before admission; gate on sequential held-out confirmation.
- Require explicit recoverability check or snapshot of affected surfaces before ledger admission of self-modifications; flag capability-positive but non-recoverable mutations for human review.
- Track oracle coverage vs realized accuracy on multi-candidate runs; distill lightweight ranking from post-commit evidence (abstain on ambiguous) and gate selector updates on one-use held-out slices.

## Daily Summary 2026-12-13

See full write-up in `sources/daily/2026-12-13-self-evolution.md`.

Selected four works focused on verified repair-to-Experience distillation with approval gates (S-Code), multi-objective compositional harness evolution separating transferable mechanisms from adaptations (Harmony), empirical verification-layer design and independent-critic trade-offs, and organizational RSI of multi-agent role/coordination structures (ASGM).

Key practical takeaways for the harness:
- Distill short reusable Experiences from verified repair sequences (failing check → edit → pass) and require approval before ledger admission as untrusted context; measure call reduction and near-transfer.
- Score proposals on multiple paired objectives and prefer non-dominated or factorized (general mechanism vs environment-specific) edits; flag single-objective regressions.
- Prefer independent critic review (fresh context) for favorable accuracy-cost tradeoff before final admission of harness changes.
- When multi-stage or multi-agent, make role composition and routing explicit and evolvable under paired evidence of reduced coordination failures.

## Daily Summary 2026-12-12

See full write-up in `sources/daily/2026-12-12-self-evolution.md`.

Selected four works focused on hypothesis-driven counterfactual testing of harness edits at divergence states (ASSAY), two-ledger control of collateral regressions (ErrorBook-RSI), task-conditioned model–harness composition for continual transfer (HarnessWeaver), and verified narrow-interface policies (eBPF-style).

Key practical takeaways for the harness:
- Localize candidate edits at the earliest reliable divergence state between passing and failing runs; require paired on/off continuation from that state before admission; gate on sequential held-out confirmation.
- Maintain a two-ledger Error Book (gains-to-keep vs regressions-to-fix) and prefer surgical repair of top regressions under a noise-calibrated gate.
- Attribute failures to executor vs harness vs joint; admit scoped revisions only after execution-based validation that tracks first-encounter transfer separately.
- Prefer narrow typed hooks + pre-admission verification for control/policy changes over unrestricted rewrites.

## Daily Summary 2026-12-11

See full write-up in `sources/daily/2026-12-11-self-evolution.md`.

Selected four works focused on layered locked/evolvable harness evolution with ledger-guided single-layer edits and three-state gates, world-model lookahead for cost-efficient RSI, verification plateaus with retrospective verifier distillation, and verified harness + RSI with paired-replay and human approval for infrastructure optimization.

Key practical takeaways for the harness:
- Separate Locked Evaluation Layers from Evolvable Execution Layers; restrict proposals to single primary layer with pre-stated delta and ledger entry; apply three-state gate (Accept/Reject/Invalidate) on practice subset.
- Use predictive multi-step lookahead (or simple scoring) to rank candidate patches and evaluate only high-value paths when budget is limited; log predicted vs observed for calibration.
- Track coverage vs realized accuracy on multi-candidate runs; distill lightweight ranking from post-commit evidence (abstain on ambiguous) and gate selector updates on one-use held-out slices.
- Strengthen stateful verification (retain context across compaction, evidence check before exit); validate general rule revisions via offline paired replay before human/external approval.

## Daily Summary 2026-12-10

See full write-up in `sources/daily/2026-12-10-self-evolution.md`.

Selected four works focused on limits of recursive harness improvement (fluctuating rather than accumulating gains), verified experience distillation from repairs with approval gates, explicit executable orchestration scripts with failure-driven regeneration and fact store, and RSI benchmarking in scientific research domains.

Key practical takeaways for the harness:
- Annotate RSI level and require generation-wise improver isolation (evolved vs initial creator under matched budget) before treating multi-generation gains as evidence of better RSI ability.
- Distill short reusable Experiences from verified repair sequences and require approval before ledger admission; measure call reduction and near-transfer.
- Represent control paths as explicit scripts or modular patches; on failed gates generate retrospective revision + fact entry and re-score before discard.
- Treat task-harness improvement and improver improvement as distinct capabilities; prefer domain-agnostic phrasing and external protection for meta-edits.

## Daily Summary 2026-12-09

See full write-up in `sources/daily/2026-12-09-self-evolution.md`.

Selected four works focused on verification plateau + retrospective verifier distillation, auditable claim-evidence binding with full retention, variance-as-signal diagnosis via high/low contrast, and verified narrow-interface policies (eBPF-style).

Key practical takeaways for the harness:
- Require claim registration before scoring supporting evidence; retain all intermediate results for exact replay and false-support control.
- Distill lightweight verifier ranking from post-commit evidence on multi-candidate pools; gate verifier updates on held-out slices and measure recovered accuracy.
- Turn high run-to-run variance into diagnostic signal by contrasting high- vs low-scoring traces along the evidence chain.
- Prefer narrow typed hooks + pre-admission verification for control/policy changes over unrestricted rewrites.

## Daily Summary 2026-12-08

See full write-up in `sources/daily/2026-12-08-self-evolution.md`.

Selected four papers focused on verified experience distillation from repairs, budget-aware measure-then-revise of compute routers, modular gated self-improvement architecture, and reinforcement-style harness building.

Key practical takeaways for the harness:
- Distill short reusable Experiences from verified repair sequences and require approval before ledger admission; measure call reduction and transfer.
- Prefer measure-then-revise over discard for budget-exceeding candidates; log consumption and re-score revised policies under paired evidence.
- Require component-mapped change manifests (context/state, control, action, verification) and prefer modular patches with held-out gates.
- Map proposals to editable components and enforce strict non-regression on protected subsets before acceptance.

## Daily Summary 2026-12-07

See full write-up in `sources/daily/2026-12-07-self-evolution.md`.

Selected four papers focused on harness-sensitivity measurement (HSA), auditable claim-evidence binding (EvidenceTree), modular gated self-improvement architecture, and retrospective repair from failures (ReBranch).

Key practical takeaways for the harness:
- Measure harness edits with paired behavior metrics (grounding, verification, recovery) against rerun noise, not only final TSR.
- Require claim registration (evidence source + expected delta) before scoring supporting traces; retain all intermediate results in the ledger.
- Prefer modular component patches with held-out validation over full rewrites; map proposals to the four editable components.
- On failed gates, generate a retrospective revision (localize + concrete alternative) and re-score before discard.

## Daily Summary 2026-12-06

See full write-up in `sources/daily/2026-12-06-self-evolution.md`.

Selected four papers/works focused on dual-loop optimization of the improver itself, empirical limits of editor advantage in RSI, verifiable narrow-interface policy evolution (eBPF-style), and budget-aware measure-then-revise of compute routers.

Key practical takeaways for the harness:
- Separate and gate meta-edits (improver) with matched-task/budget comparison; log improver-transfer separately from task-harness transfer.
- Require editor-advantage isolation (evolved vs initial editor on fixed targets) before treating task gains as evidence of better RSI ability.
- Prefer narrow typed hooks + external deterministic (SMT-style) verification for safety-critical policies over free-form rewrites.
- Prefer measure-then-revise over discard for budget-exceeding candidates; gate on accuracy + compliance.

## Daily Summary 2026-12-05

See full write-up in `sources/daily/2026-12-05-self-evolution.md`.

Selected four papers focused on preservation-aware evaluation of harness evolution, modular gated self-improving harnesses, regularization against overfitting in RSI, and external admission control for self-modification.

Key practical takeaways for the harness:
- Require preservation-aware paired metrics (coverage gain + coverage loss + collateral regression rate) before promotion.
- Prefer modular component edits with change manifests and independent validation gates over full rewrites.
- Apply proposal regularization (edit limits, prefer unexplored components) and a pruner for sub-threshold changes to reduce overfitting.
- Enforce external replay-based admission: trigger improvement without protected-subset regression; log collateral-regression rate; periodic corpus re-test.

## Daily Summary 2026-12-04

See full write-up in `sources/daily/2026-12-04-self-evolution.md`.

Selected four papers focused on grounded fact constraints for RSI, human-gated bounded improvement across projects, budget-aware measure-then-revise of compute routers, and deterministic pure-function verification gates.

Key practical takeaways for the harness:
- Require grounding citations (measurement or trajectory) for any new fact or rule in autonomy proposals.
- Prefer measure-then-revise over discard when token budgets are exceeded; gate on both accuracy and compliance.
- Use independent or deterministic verifiers on admission gates; log defect-detection rate.
- Annotate RSI level and enforce domain-agnostic phrasing for meta-edits; protect unobserved hazards externally.

## Daily Summary 2026-12-03

See full write-up in `sources/daily/2026-12-03-self-evolution.md`.

Selected four papers focused on intervention failure repair and interactions, modular self-improving harness framework, observability-driven AHE evolution, and self-healing admission control for self-modification.

Key practical takeaways for the harness:
- Tag proposals by failure type and require visible error signals before harness recovery.
- Require change manifests (predicted repair + component + expected delta) and falsify them.
- Gate promotion on protected-subset non-regression (with margin) in addition to trigger improvement.
- Prefer modular component edits (tools/middleware/memory/verification) over full rewrites or pure prompts.

## Daily Summary 2026-12-02

See full write-up in `sources/daily/2026-12-02-self-evolution.md`.

Selected four papers focused on budget-aware measure-then-revise, limits of recursive harness RSI under paired gates, error-frontier localization for long-horizon repair, and feedback-free skill erosion toward model priors.

Key practical takeaways for the harness:
- Prefer revise-over-discard when token/energy budgets are measured.
- Annotate RSI level and protected constraints before meta-edits.
- Localize repair to the first unreliable step after a mastered prefix.
- Flag skill rewrites that discard external evidence outside the model prior.

## Scope clarification — 2026-12-21T05:25:16Z

This file is a curated index of third-party publications and possible engineering questions. “Scientific” in the historical title describes the external literature's subject matter; it does not classify this repository as an academic research program or claim scientific conclusions. The phrase “autonomous agent” in the opening describes the intended software reader/workflow, not an assertion of unbounded autonomy, independent authority, or permission to modify production systems. All proposed takeaways remain hypotheses until separately implemented, permission-reviewed, and supported by this repository's own evidence. This scope note follows the current-facing wording rules in `docs/documentation-policy.md` and the preservation rules in `docs/EVIDENCE-PRESERVATION.md`; the original title and opening text are retained unchanged.

**Provenance:** reviewed at 2026-12-21T05:25:16Z; source path `sources/self-evolution-reading-list.md`; pre-change blob `2c303836669cfc1c10c06df46954d0bf19e80eb4`; inspected base commit `2d815392eb63444b296d5d1d22fb73cfb6c0fd80`; historical text retained; no benchmark, version, security policy, or execution permission changed. This is a scoped clarification, not a claim of repository-wide coverage.