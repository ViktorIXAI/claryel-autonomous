# Daily Self-Evolution Research Summary 2027-01-02

Selected four recent works with empirical held-out results, reproducibility indicators (code/data links where present), and direct applicability to a frozen-model harness that admits changes only under paired evidence and records them in an autonomy ledger.

## 1. ClinEvolve: Beyond target-score optimization: safety-gated recursive self-improvement of clinical AI agents (arXiv:2612.41292)

**Core claim + evidence:** An edit that corrects one decision can break others; rising target score does not reveal whether the editing procedure improved or patches accumulated. ClinEvolve uses a sandboxed meta-agent that repairs executable clinical decision programs from failures and rewrites its own repair program; each change accepted only if it passes prespecified safety gates on held-out patients (target gain + non-deterioration on non-target endpoints, tool execution, resource use, and previously correct decisions, referenced to run-to-run variability of unchanged agent). Across 2,400 patients, reduced treatment-guideline errors from 32.6% to 23.3%; newly incorrect decisions 10.1% (close to 9.7% rerun variability of unchanged agent). Removing gates + version archive nearly doubled new errors despite larger target gains. Self-modified repairer retained advantage (10.5 pp vs 7.3 pp) even after deleting all evolved task programs, and on a different backbone.

**Concrete tasks for harness / autonomy process:**
- Add safety-gate checks that measure not only target improvement but also rate of newly introduced failures on previously correct cases, benchmarked against rerun variability of the unchanged harness.
- Require version archive / snapshot of prior programs before admitting repairer self-modifications; log both task-program and repairer changes with paired evidence.
- Gate ledger admission on overall non-regression of correct decisions plus controlled new-error rate; separate evaluation of the improver itself on fresh agents.
- Log “what each edit breaks” metrics alongside target gains in the autonomy ledger.

**Potential risks:** Overly strict gates may stall useful progress; defining “previously correct” and rerun variability baselines requires careful paired design; clinical domain may not fully transfer to general coding/terminal tasks without adaptation of endpoints.

## 2. EvoUndo: Recoverability-Constrained Self-Evolution for LLM Agent Harnesses (arXiv:2608.28363)

**Core claim + evidence:** Successful capability-improving mutations can leave persistent effects that cannot be safely reversed in counterfactual states different from the creation state. Across 600 unseen one-shot self-evolution tasks, 197 capability-improving mutations fail recoverability verification. Conventional repair recovers 0/197 under original recovery language; deterministic oracle recovers 48/197 (L0) and 191/197 with extended recovery calculus. Protocol-locked 2x2 intervention shows exact state-address grounding and recovery-language expressivity are distinct bottlenecks (grounding lifts recovery from 0/48 to 38/48 when language sufficient; expressivity recovers 142/143 of S1 failures). Reliable self-evolution requires co-design of verification, state grounding, witness semantics, and recovery-language expressivity.

**Concrete tasks for harness / autonomy process:**
- Before ledger admission of any self-modification, require an independent recoverability check: generate or replay counterfactual pre-mutation states and verify that a recovery procedure restores observational equivalence.
- Capture witnesses (state addresses, typed diagnosis) alongside mutations; extend recovery language or diagnostic feedback if recovery fails on held-out counterfactuals.
- Log recoverability pass/fail rates and failure strata (language-insufficient vs grounding-insufficient) in the autonomy ledger; reject or require redesign for non-recoverable capability gains.
- Prefer mutations whose recovery procedures are state-grounded and independently verifiable.

**Potential risks:** Full counterfactual verification is expensive; incomplete recovery language can produce false negatives; model-dependent interactions between grounding and expressivity may require per-backbone calibration.

## 3. Bounded Loops: Pre-Run Spend Bounds, Proved Termination, and Verified Completion for Agent Harnesses (arXiv:2609.27871)

**Core claim + evidence:** A step should not end solely because the agent claims it finished. Defines bounded loop as worker + independent gate the worker cannot write + declared budget; graphs compose with repair relations. Guarantees: termination under global repair budget (closed-form worst-case attempts), no drift (no DONE without gate verdict in append-only hash-chained ledger), no overspend (ceiling enforced inside attempt). Instrument found 47 vacuous gates in 69-loop catalogue of shipped code; repaired gates show 0 false accepts on 209 destroying mutants (α ≤ 1.8%), but fresh operator family recovers 23.3% false-accept rate, showing saturation is not quality. Engine, catalogue, corpus Apache-2.0.

**Concrete tasks for harness / autonomy process:**
- Introduce independent completion gates (outside worker write scope) that must emit a verdict before any DONE; record verdicts in an append-only hash-chained section of the autonomy ledger.
- Enforce per-attempt spend/token ceilings and global repair budgets; log attempt counts and prove or measure termination bounds on critical loops.
- Audit existing verification gates for vacuity (satisfied by absence) and self-attestation; measure residual false-accept rate on held-out mutant or adversarial probes.
- Require paired evidence that gate repairs reduce false accepts without introducing new vacuity.

**Potential risks:** Independent gates add latency and implementation complexity; mutant corpora can be exhausted, giving false confidence; over-tight budgets may increase false terminations on legitimate long-horizon tasks.

## 4. RSIBench: Can AI Agents Improve Their Own Harnesses? (arXiv:2612.41450)

**Core claim + evidence:** Defines RSI lift as final harness held-out score minus initial harness held-out score. Agents revise an open-source Pi harness from task trajectories (weights fixed); revision replaces current only if it improves training tasks, then continues. Evaluated seven models on 100 tasks across Terminal, Environment Learning, Software Engineering, and Science. Claude Opus 5 achieves +8.33 pp overall held-out lift. GPT-5.5 shows small overall gain (+0.55 pp) but uneven: improves Science training yet loses 8.33 pp on held-out, with variable cross-domain transfer. Underscores necessity of held-out evaluation for RSI claims. Code and data on project page.

**Concrete tasks for harness / autonomy process:**
- Compute and log an explicit RSI-lift metric (held-out score delta) for every multi-round autonomy cycle before admitting persistent changes; flag negative or non-transferring lifts.
- Maintain a fixed held-out task set (or rotating sealed subset) that is never used for proposal generation or training-task selection.
- Require training-task improvement as necessary but not sufficient; demand non-negative held-out lift under paired evaluation before ledger admission of the revised harness.
- Track domain-specific transfer and freeze further evolution if held-out regressions appear.

**Potential risks:** Small held-out sets can produce noisy lift estimates; domain mismatch between training and held-out can mask or exaggerate gains; models may overfit the revision loop itself rather than produce generalizable harness improvements.

## Broader influences noted
Systems verification and reliability engineering (independent gates, recoverability witnesses, proved termination, hash-chained ledgers), experimental methodology (held-out RSI lift, new-error rate vs rerun variability, mutant testing of gates), and clinical/safety engineering (prespecified multi-endpoint gates that bound collateral damage).

All four papers keep model weights frozen and emphasize empirical validation on held-out data or independent verification, aligning with the harness requirement of paired evidence before ledger admission.