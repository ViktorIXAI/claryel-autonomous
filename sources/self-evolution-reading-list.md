# Self-Evolution and Broader Scientific Influence Reading List

This file collects key papers on agent harness self-evolution and related scientific domains. It is maintained for practical use by the autonomous agent: each entry includes what can be turned into concrete tasks.

Daily dated summaries live under sources/daily/.

## Daily Summary 2027-01-02

See full write-up in `sources/daily/2027-01-02-self-evolution.md`.

Selected four works focused on safety-gated RSI that bounds new errors relative to rerun variability and evaluates the improver itself (ClinEvolve), recoverability verification of mutations across counterfactual states with state grounding and recovery-language expressivity (EvoUndo), independent completion gates with proved termination, hash-chained ledger, and mutant-tested non-vacuity (Bounded Loops), and explicit held-out RSI-lift measurement showing uneven transfer (RSIBench). Broader influence from systems verification/reliability engineering (independent gates, recoverability witnesses, proved bounds), experimental methodology (held-out lift, new-error vs variability, mutant testing), and clinical safety engineering (multi-endpoint gates).

Key practical takeaways for the harness:
- Add multi-endpoint safety gates that measure newly introduced failures on previously correct cases against rerun variability; require snapshot/version archive before admitting improver self-modifications.
- Require independent recoverability checks on counterfactual states before ledger admission; capture witnesses and reject non-recoverable capability gains.
- Introduce independent completion gates outside worker write scope; record verdicts in append-only hash-chained ledger section; audit gates for vacuity and self-attestation.
- Compute and log explicit RSI-lift (held-out score delta) for multi-round cycles; treat training-task gains as necessary but not sufficient.
- Log all gate decisions, recoverability strata, new-error rates, attempt budgets, and lift metrics with paired evidence.

## Daily Summary 2027-01-01

See full write-up in `sources/daily/2027-01-01-self-evolution.md`.

Selected four works focused on cost-effective harness self-evolution via support-DAG opportunity discovery and Hybrid Gating (EvoCost), measured-evidence memory that counters variance confounds with independent retests (EviMap), bounded two-tempo RSI with strict same-world promotion and scope separation (Cadence), and multi-agent RSI with provenance case graphs, optimistic integration, and closed-loop repair (Polyphony). Broader influence from systems engineering (dependency and scope control), experimental methodology (paired retests and overall-gain separation), and multi-agent coordination.

Key practical takeaways for the harness:
- Add cost-aware discovery (skip/collapse/batch via dependency graphs) and require paired quality non-regression + cost reduction before ledger admission.
- Mandate independent retests of original harness on failure cases; maintain a measured-evidence map separating overall gains from individual fixes.
- Enforce strict paired superiority on identical worlds/seeds for persistent changes; keep promotion rules outside proposer scope.
- Extend ledger with provenance links for multi-edit changes; experiment with optimistic batch checks + reopen-on-regression.
- Log all gate decisions, dependency evidence, retest rates, and cost/quality deltas with paired evidence.

## Daily Summary 2026-12-31

See full write-up in `sources/daily/2026-12-31-self-evolution.md`.

Selected four works focused on transferable experimental know-how via multi-level shared memory of workflows/tool coordination/lessons (eSPIRIT), 4D contract verification with pre/post critic checks distinguishing prediction vs execution errors and RSI skill distillation (E5prit), anytime-valid certificate gates confining modifications around a frozen base (SEA), and paired anytime-valid commit evaluation that bounds false commits under optional stopping (PACE). Broader influence from experimental methodology (tacit know-how transfer), systems verification (contracts and statistical gates), and cognitive memory structures.

Key practical takeaways for the harness:
- Distill and version know-how with provenance; require paired non-regression for inheritance/transfer.
- Add lightweight pre/post contract or verification checks for critical steps; log predicted vs observed mismatches.
- Strengthen ledger admission with anytime-valid or paired statistical gates that emit certificates and bound false commits; maintain recoverability.
- Log all gate decisions, certificates, and distilled know-how entries with paired evidence.

## Daily Summary 2026-12-30

See full write-up in `sources/daily/2026-12-30-self-evolution.md`.

Selected three works focused on memory-access harness evolution with failure classification via probes and dual-split promotion (StreamEvolve), adaptive modification scope via atomic decomposition, initial probes, and feedback-driven freeze/unfreeze (SEAMS), and abstraction-conjecture-recursion with testable simulators for domains lacking ground truth (Spatial-RSI). Broader influence from systems engineering (scope control and modular stability) and cognitive/spatial reasoning (tested structural accumulation).

Key practical takeaways for the harness:
- Classify failures as repairable access/interface issues vs. fundamental limits using controlled probes and reruns before ledger admission.
- Maintain an adaptive modification scope of atomic components (editable/frozen/fixed) initialized by probes and updated on regression or new repair needs; require paired non-regression on disjoint splits.
- For domains without cheap verifiers, inject lightweight testable abstractions or simulators as confirmation gates for conjectures.
- Log scope changes, failure classifications, and hypothesis outcomes with paired evidence in the autonomy ledger.

## Daily Summary 2026-12-28

See full write-up in `sources/daily/2026-12-28-self-evolution.md`.

Selected four works focused on Lean-checked harness contracts with counterexample-driven production repairs (KiroLean), two-loop recursive improvement of the improver with structured mechanism evidence and parent-policy inheritance (RSI-Kernel), large-scale Practice→Freeze→Transfer benchmarking of embodied RSI harnesses under distribution shifts (RUA-Arena), and second-order diagnostic inquiry to suppress first-order thrashing in verification workflows (SO-RSI). Broader influence from formal methods/theorem proving, systems optimization, and robotics/control under shifts.

Key practical takeaways for the harness:
- Strengthen invariant checks with executable differential or counterexample evidence before ledger admission of repairs.
- Separate mechanism evidence store from search policy; distill rules for outer-loop initialization under paired non-regression.
- Explicitly log transfer / RSI-lift under shifts and freeze artifacts for held-out evaluation.
- Monitor for first-order thrashing signals and require second-order causal evidence for structural changes.

## Daily Summary 2026-12-27

See full write-up in `sources/daily/2026-12-27-self-evolution.md`.

Selected four works focused on modular plug-and-play evolution with scale-to-internalize pipelines (RSI-Galaxy), multi-objective Pareto frontier navigation with per-objective skill distillation (NavRSI), ordered code-then-policy-then-LM decision architectures with runtime guards and shields (The Harness), and experience-graph retrieval for contextualized tool transitions (RING-Nav). Broader influence from systems engineering (modular fixed loops, Pareto multi-objective), control/safety engineering (ordered hierarchies with shields), and cognitive science (experience graphs and skill bases).

Key practical takeaways for the harness:
- Pin core invariants in a fixed main loop; evolve only selective modules under bounded, isolated revisions with explicit coverage logging.
- Track multi-objective metrics (quality, safety, cost) and require Pareto non-regression before ledger admission.
- Introduce ordered fast-path guards/shields that reduce unnecessary model queries; log residual query rates.
- Maintain a lightweight experience/skill store of contextualized outcomes for retrieval as proposal context, gated by paired evidence.

## Daily Summary 2026-12-26

See full write-up in `sources/daily/2026-12-26-self-evolution.md`.

Selected four works focused on empirical held-out RSI lift for recursive harness revision (RSIBench), complementary learning systems with fast-stage locality gates against negative flips and slow-stage promotion (CLS-RSI), implementation-agnostic behavioral rubrics with hierarchical provenance and cross-environment transfer (RHE), and hypothesis-guided distinguishing experiments for selective repair. Broader influence from cognitive science (CLS theory) and systems verification.

Key practical takeaways for the harness:
- Log an explicit held-out / transfer delta (“RSI lift” analogue) before multi-round autonomy admission; flag non-transfer.
- Add a fast-stage locality gate measuring negative flips on paired failure + solved probes; promote to core only after slow-stage held-out non-regression.
- Extract, store, and retrieve behavioral rubrics with provenance as proposal context.
- Require explicit hypothesis + distinguishing paired evidence for targeted repairs; log predicted vs observed.

## Daily Summary 2026-12-25

See full write-up in `sources/daily/2026-12-25-self-evolution.md`.

Selected four works focused on dual-scored closed-loop scientific harness improvement with independent confirmation and answer guards (RAS), reference-trajectory credit assignment with dual quality/performance gates against forgetting and shortcuts (HarnessEvolve), empirical non-emergence of accumulating Recursive Harness Improvement (RHI) in creator-executor co-evolution, and measured verifier strength plus recoverability as preconditions for unattended updates. Broader influence from scientific methodology, systems reliability engineering, and cognitive limits on recursive attribution.

Key practical takeaways for the harness:
- Add dual scoring (discovery vs quality) + independent-run confirmation before ledger admission for research loops; enforce answer isolation.
- Where verifiable, log reference-aligned first-divergence evidence and require quality + non-regression gates.
- Track improver-generation performance separately and freeze when gains do not accumulate under paired evaluation.
- Measure verifier strength against reference cases and require snapshot recoverability before any unattended change.

## Daily Summary 2026-12-24

See full write-up in `sources/daily/2026-12-24-self-evolution.md`.

Selected four works focused on a unifying modular framework with gated evolution across four editable components (Harnesses That Improve Themselves), behavioral rubrics as an implementation-agnostic interface with hierarchical provenance memory (RHE), self-induced livelock from compaction with predictive onset rules and a progress governor (Self-Induced Livelock), and formally verified microkernel isolation of async-safety logic (vHarness). Broader influence from systems engineering (modular + microkernel isolation), cognitive science (rubric-based experience consolidation), and control/concurrency theory (progress certificates).

Key practical takeaways for the harness:
- Map current process to four editable components; require diagnosis from paired traces + held-out/replay validation before ledger admission.
- Extract and store behavioral rubrics (desired behavior + context + boundaries + evidence) with provenance links; retrieve similar historical rubrics as proposal context.
- Add a progress governor that treats only novel tool-output text or novel writes as progress; calibrate compaction triggers against working-set size and log onset predictions with outcomes.
- Maintain a lightweight async-safety invariant checklist (tool-result pairing, post-cancel revocation, budget mediation) and measure residual incidents under paired runs.

## Daily Summary 2026-12-23

See full write-up in `sources/daily/2026-12-23-self-evolution.md`.

Selected four works focused on hierarchical task decomposition with causal failure attribution and checkpointed search trees (TreeHarness), closed-loop scientific experimentation for dual-scored harness improvement with independent confirmation (RAS), persistent self-evolving organizational structures with cost-benefit evolution and turnover resilience (Organizational AGI), and role-separated formal verification with assumption provenance and counterexamples (FormalEcon). Broader influence from systems engineering, scientific methodology, sociology/organizational theory, and economics/formal methods.

Key practical takeaways for the harness:
- Add hierarchical condition tracking and failure-attribution entries to the autonomy ledger; store paired (failed, successful) alternatives from the same checkpoint as evidence.
- For research or diagnostic loops, adopt dual scoring (discovery vs prediction quality) + independent-run confirmation gates before ledger admission; enforce answer-guard isolation.
- Treat persistent shared structures (roles, handoff rules, shared memory) as first-class objects with cost-benefit justification and turnover resilience checks.
- Strengthen independent auditor / external evidence requirements with assumption-provenance links for high-stakes claims.

## Daily Summary 2026-12-22

See full write-up in `sources/daily/2026-12-22-self-evolution.md`.

Selected four works focused on behavioral rubrics as an implementation-agnostic interface for harness evolution with hierarchical provenance memory (RHE), explicit nested-loops RSI infrastructure with sealed held-out evaluation and snapshots (Recurva), formal verification of async-safety kernels via microkernel (vHarness), and quality-constrained token-efficiency RSI on fixed models. Broader influence from systems engineering (microkernel isolation) and cognitive science (structured experience consolidation).

Key practical takeaways for the harness:
- Extract and store behavioral rubrics (desired behavior + context + boundaries + evidence) in the ledger; retrieve similar historical rubrics as context for proposals.
- Enforce separation of method-visible feedback from sealed held-out evaluation; require immutable snapshots and event logs for nested proposals before ledger admission.
- Require a lightweight invariant checklist (unique tool-result pairing, post-cancellation revocation, budget mediation) logged in the ledger; measure residual unpaired or late-effect incidents under paired runs.
- Add quality-constrained token/cost gates; accept revisions only if quality holds and cost decreases under paired runs; prefer measure-then-revise.

## Daily Summary 2026-12-21

See full write-up in `sources/daily/2026-12-21-self-evolution.md`.

Selected four works focused on bidirectional policy-harness co-optimization with alternation (DuetHarness), brain-oriented memory consolidation for RSI (BoRSI), robustness of RSI under silent environment changes (RSI-Drift), and information-theoretic + calibrated semantic gates against harness overfitting. Broader influence from complementary learning systems in cognitive science.

Key practical takeaways for the harness:
- Alternate harness proposals with re-evaluation under the frozen model on historical + current versions; require mutual non-regression before admission.
- Annotate experiences with applicability boundaries and shared-relation anchors; consolidate before promotion.
- Add diagnostic re-runs of mastered tasks to detect silent shifts; gate further evolution on stability.
- Apply information-complexity / omitted-check filters to proposals; measure OOD separately.
