# Daily Research Summary — 2026-12-09

Selected four strongest recent works with empirical grounding and direct applicability to a frozen-model harness that uses paired evidence and an autonomy ledger. Focus on verification plateaus and retrospective verifier improvement, auditable claim-evidence binding, variance-as-signal diagnosis for high-variance domains, and verified narrow-interface policies.

### When Solver Progress Outruns Selection in Self-Evolving Agents (arXiv:2612.12902, 2026-12-08)
**Core claim + evidence:** Identifies Verification Plateau: oracle coverage rises while realized accuracy lags (gap 8.7→23.8 pp on AppWorld over 10 rounds). RVD distills post-commit evidence into lightweight verifier ranking; solver frozen, ambiguous evidence unlabeled, every update gated on one-use slice. Improves realized accuracy +4.7 pp AppWorld, +4.1 LiveCodeBench over pairwise selector; gains grow with solver evolution. Highest when paired with solver evolution on SWE-bench Verified too. Accepted AAAI 2027.
**Concrete tasks:** Log multi-candidate pools and post-commit evidence in the autonomy ledger. Prototype a lightweight retrospective verifier that ranks candidates from execution/test/state evidence and requires a held-out one-use gate before admission. Measure recovered accuracy (realized vs oracle coverage) on hard-bank clusters.
**Risks:** Requires multi-candidate sampling and auditable feedback; verifier updates may overfit to available evidence fraction; domain bias toward environments with strong oracles.

### EvidenceTree: An Auditable Confirmation Harness for Adaptive Scientific Agents (arXiv:2612.02770, 2026-12-01)
**Core claim + evidence:** e-value based confirmation harness with typed MCP tools. LLM explores freely, but held-out outcomes stay behind host until claim is registered. Deterministic compiler rejects incompatible plans; ledger binds plan to resource/error level, retains every result, supports exact replay. All-null audit keeps false support below declared level as retries grow (ablation that resets does not). Live hyperparameter search: zero false support in 150 matched episodes. NeurIPS 2026 workshop.
**Concrete tasks:** Require claim registration (evidence source + expected delta + error level) in the autonomy ledger before scoring supporting traces. Retain all intermediate results; add a replayable confirmation path that rejects plans violating pre-registration. Measure false-support rate under increasing retries.
**Risks:** Adds latency and host-side complexity; e-value machinery may be overkill for simple binary gates; assumes typed interfaces for claims.

### NovaHarness: Recursive Self-Improvement of Financial Agent Harnesses (arXiv:2612.07186, 2026-12-04)
**Core claim + evidence:** High variance (10-pt SD scores, 9.24× token variance) turns into diagnostic signal by contrasting high- vs low-scoring runs along evidence chain. Joint randomized on/off testing of K candidates reduces evaluation cost (O(1) vs O(K); 62.2% less time for 8 changes). Evolved harnesses beat Self-Harness by 13.4% avg and hand-engineered Finance Agent v2 on three benchmarks. Code available.
**Concrete tasks:** For high-variance autonomy proposals, generate paired high/low scoring traces of the same task and localize harness failure points along the evidence chain. Prototype joint candidate testing (random toggle pool) to reduce evaluation cost before individual promotion. Log variance and contrast-derived repairs in the ledger.
**Risks:** Domain-specific (finance, high variance); contrast method assumes multiple runs per task; joint testing requires careful randomization balance.

### Agent Harnesses Need Their eBPF (ext, Wang & Akella, UT Austin blog, 2026-12-01)
**Core claim + evidence:** Narrow typed hooks + restricted language + pre-load SMT (Z3) verification of policies against built-in and operator rules. Zero rule violations across >550 runs; enforced $0.30 budget in all 6 runs (vs prior overspend); improved long-horizon coding and research QA at equal or lower cost; agents learn reusable policies. Attaches to unmodified Claude Code via hooks/proxy. Code forthcoming.
**Concrete tasks:** Map current control/verification surfaces to narrow typed hooks (e.g., budget, compaction, stop). Prototype a lightweight pre-admission static check (or SMT-style) for autonomy proposals that touch control policies; reject or request revision on rule violations with counterexamples. Measure rule-violation rate and budget-compliance under paired evidence.
**Risks:** Restricted language limits expressiveness; SMT verification overhead and modeling fidelity; code not yet public; early evaluation.

**Proposed concrete tasks (2026-12-09):**
1. Add claim-registration requirement to autonomy ledger proposals and retain all intermediate evidence for exact replay.
2. Prototype retrospective verifier distillation on multi-candidate hard-bank clusters: distill ranking signal from post-gate evidence and gate the verifier update.
3. Introduce variance-contrast diagnosis for proposals that show high run-to-run variance before promoting modular patches.

**Question for operator:** Approve a controlled experiment that adds claim pre-registration + full evidence retention, retrospective verifier ranking, and variance-contrast diagnosis to the next autonomy cycle (no production code changes, no hard-bank modifications)? Yes / No / Modify.
