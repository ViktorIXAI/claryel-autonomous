# Daily Self-Evolution Research Summary 2026-12-16

## Selected Papers

### 1. Harnesses That Improve Themselves: A Unifying Framework for Self-Improving Agent Harnesses (arXiv:2611.22299, Nov 2026)
**Core claim + evidence:** Pairs four editable runtime components (context & state, agent control, action interfaces, verification & recovery) with a four-stage outer loop (diagnose failures from trajectories, propose modular patches, validate on runtime + held-out, deploy/route). Gated modular evolution outperforms pure prompt reflection and full-harness rewrites on SWE-bench Lite across models and repositories, at substantially lower token cost. Defenses against prompt bloat, benchmark gaming, and evaluator tampering are specified.

**Concrete tasks for harness:**
- Require every autonomy proposal to map to one primary of the four components and include a change manifest (predicted failure class + expected delta).
- Enforce modular (single-component or conflict-resolved) patches with paired validation on a protected held-out slice before ledger admission.
- Log component-level diffs and token cost deltas in the autonomy ledger.

**Risks:** Overfitting to development split if gates are weak; evaluator tampering if logs are not externally locked.

### 2. Reinforcement Building: Toward Self-Improving Harnesses for Defensive Software Security Agents (arXiv:2611.36559v2, Dec 2026)
**Core claim + evidence:** Iterative loop that runs current harness on training vulnerabilities, grades patches with execution oracle, has optimizer propose limited edits to agents/tools/edges/memory, and accepts only via statistical gate on held-out tasks. Median 77% relative improvement on three held-out benchmarks for three open-weight models (e.g., Gemma-4-31B 45.5% → 77.7% on SEC-bench); outperforms ContraFix by ~21% relative; more sample-efficient than RLVR (7.4	imes fewer episodes). Harnesses are model-specific; transfer is limited.

**Concrete tasks for harness:**
- Prototype a narrow oracle-gated edit cycle on a small, reproducible verification subset (execution-based checks only).
- Require statistical non-regression (or positive gain with significance) on a fixed gate slice before any ledger promotion of harness edits.
- Maintain a plan ledger of rejected/accepted edits with rationales for the next optimizer round.

**Risks:** Overfitting filters needed for training signals; model-specific harnesses reduce portability; high compute for multi-episode grading.

### 3. Verified Experience and Shared Skills for Safe, Speedy, Self-Evolving Coding Agents (S-Code, arXiv:2612.07455, Dec 2026)
**Core claim + evidence:** Distills short reusable Experiences from verified repair sequences (failing check passes after edit); admits only after approval. On recurring coding/terminal tasks, +10.6 and +12.0 pp success at two budgets (significant after Holm correction), 22–23% fewer model calls per solved task; beats summary memory from same runs. Gains largest on procedure-shared targets.

**Concrete tasks for harness:**
- Add Experience distillation from paired ledger entries (failure → edit → verified pass).
- Require explicit approval (operator or dual independent evaluator) before admitting an Experience as untrusted context.
- Measure call reduction and near-transfer rate on held-out procedure-similar tasks.

**Risks:** Approval becomes bottleneck; experiences may over-generalize outside source procedure.

### 4. ASSAY: Testing Harness Edits Where the Agent Fails (arXiv:2612.17171, Dec 2026)
**Core claim + evidence:** Treats candidate edits as hypotheses tested via counterfactual branching from divergence states in a prefix tree of successful vs failed trajectories, plus sequential held-out confirmation. Highest scores among evolution methods on WebShop, ScienceWorld, AppWorld, GAIA2 (avg +5.6 pts under matched budget).

**Concrete tasks for harness:**
- Localize candidate harness edits to earliest reliable divergence state between paired passing/failing runs.
- Require on/off counterfactual continuation from that state before admission; gate on sequential confirmation.

**Risks:** Prefix-tree construction cost; stochasticity may require multiple samples.

### Broader influence: Economy of Minds (arXiv:2606.02859, NeurIPS 2026)
Hayek-inspired decentralized auctions + wealth accumulation among weak LLM agents produce emergent multi-step strategies and outperform stronger monolithic baselines on math, financial research, scientific research, accelerator design, and distributed-system optimization. Suggests incentive structures (bid/credit assignment) as alternative to engineered coordination for multi-agent harnesses.

**Potential task:** Log subagent or tool-selection scores as auction-style bids in multi-step autonomy cycles and measure whether economic selection improves overall success without central routing.

## Proposed Concrete Tasks
1. Implement component-mapped change manifests + modular validation gate in the autonomy process (tied to paper 1).
2. Add Experience distillation prototype from existing paired ledger entries, with approval gate (paper 3).
3. Pilot counterfactual localization of one recurring failure class (paper 4).

**Operator question:** Approve prototyping the Experience distillation + approval gate on a non-production subset of the ledger, with paired measurement of call reduction before any broader admission?
