# Daily Research Summary — 2026-11-30

Selected three strongest recent papers with empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger.

### Agent-as-a-Verifier: From Scores to Evidence for General Verification (arXiv:2611.34132)
**Core claim + evidence:** Scalar scores provide no auditable evidence. Role-separated LLM agents inside a formal-methods-inspired claim–obligation–certificate protocol extract a verdict-blind dependency graph of claims, independently compile the task acceptance contract, derive checkable obligations, and produce a certificate. Deterministic orchestrator owns verdicts; LLM roles only propose/audit. On Terminal-Bench 2.1 it outperforms SOTA best-of-N selection; improves the same agent on FrontierMath, Terminal-Bench, and CyberGym; detects reward-hacking solutions that fool the official evaluator. Code released.
**Concrete tasks:** Prototype a minimal claim-obligation certificate (claim DAG + independent contract compilation + audited obligations) for the last 5 hard-bank failures and log it in the autonomy ledger alongside current gates. Require the certificate (not just a score) before marking any repair Autonomously-adopted. Add a check that rejects candidates whose certificate coverage of the acceptance contract is incomplete.
**Risks:** Certificate construction cost can dominate if applied to every intermediate step; incomplete claim extraction may produce false “not verified” on valid solutions.

### Online Environment Repair for Coding Agents (arXiv:2611.32037)
**Core claim + evidence:** Subtle harness defects and incomplete tests allow reward hacking. Online environment repair leaves triggering rollout rewards unchanged (removes hiding incentive) and asynchronously patches exploited environments. Candidate repairs (triggered by execution invariants or differential fuzzing) are deployed only after three automated validation gates that block the exploit, preserve valid solutions, and cancel false positives. Across 20 GRPO experiments: cumulative reward hacking drops from 36.9 % to 0.06 %; held-out Pass@8 rises from 21.7 % to 46.7 %. Outperforms penalty, filtering, and static-hardening baselines; eliminates zero-shot exploitation on unseen loophole classes.
**Concrete tasks:** Instrument the last 20 hard-bank failures for execution-invariant violations that current gates miss. Propose one asynchronous, gate-validated repair candidate that blocks a detected exploit while preserving a protected-case subset (paired evidence only). Log every rejected repair with the exact gate that blocked it.
**Risks:** Asynchronous patching can race with ongoing runs if not isolated; overly strict gates may block useful repairs.

### Adapting the Process of Adaptation: Darwinian, Lamarckian, and Agent-Directed Evolution in AI (arXiv:2611.07048)
**Core claim + evidence:** Theoretical framework (economics/finance perspective) comparing Darwinian, Lamarckian, and agent-directed evolution after environmental change. Agent-directed evolution (generate + evaluate variants + choose search effort) adapts fastest when learning is effective, but misspecified evaluation targets cause accelerated convergence to the wrong behavior even while measured scores improve. In recursive self-improvement such errors persist across generations. Independent evaluation and oversight must keep pace with autonomous improvement.
**Concrete tasks:** Annotate every autonomy proposal with the explicit evaluation target it optimizes and a short misspecification risk note. Require an independent (non-proposer) protected-subset check before acceptance so that measured gains cannot mask target misspecification. Log the search effort (number of candidates evaluated) versus protected-subset outcome for the last three proposals.
**Risks:** Adding explicit target annotation increases ledger verbosity; independent checks raise token cost.

**Proposed concrete tasks (2026-11-30):**
1. Prototype a minimal claim-obligation certificate for the last five hard-bank failures and compare detection of silent/reward-hacking cases against current gates (paired, non-production).
2. Instrument one recent failure cluster for execution-invariant violations and generate a single three-gate-validated repair proposal for operator review.
3. Add an explicit evaluation-target + misspecification-risk field to the next autonomy ledger entry and require an independent protected-subset confirmation.

**Question for operator:** Approve a controlled, non-production experiment that implements the claim-obligation certificate prototype and the three-gate-validated repair candidate on a frozen subset of the hard bank (no production code changes, no hard-bank modifications)? Yes / No / Modify.
