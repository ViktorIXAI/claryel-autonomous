# Daily Research Summary 2026-12-24: Modular Self-Improvement, Behavioral Rubrics, Livelock Detection, and Verified Kernels

**Date:** 2026-12-24  
**Focus:** Agent harness self-evolution for frozen-model systems with paired evidence and autonomy ledger. Emphasis on modular editable components with gated evolution, implementation-agnostic behavioral rubrics, progress-based livelock governors, and formally verified async-safety kernels.

## Selected Papers

### 1. Harnesses That Improve Themselves: A Unifying Framework for Self-Improving Agent Harnesses
**arXiv:** 2611.22299 (submitted 17 Nov 2026)  
**Core claim + evidence:** Defines four editable runtime components (Context & State, Agent Control, Action Interface, Verification & Recovery) paired with a four-stage outer loop (Diagnose failures from traces, Propose code patches, Validate on runtime + held-out, Deploy or archive). Gated modular evolution outperforms prompt reflection and full-harness rewrites on SWE-bench Lite across models/repos at lower token cost. Discovers reusable mechanisms (pre-stop verifiers, loop breakers, persistent memory). Practical defenses against prompt bloat, benchmark gaming, evaluator tampering.  
**Concrete tasks for harness:**  
- Map current autonomy ledger and process to the four components; log which component a proposed edit targets.  
- Require diagnosis from paired execution traces before any proposal; enforce validation on held-out or replayed cases before admission.  
- Add loop-breaker and pre-stop verification hooks as first-class, measurable entries in the ledger.  
**Potential risks:** Modular gates may reject high-value cross-component edits; validation cost scales with held-out size; evaluator tampering if gates are themselves evolvable without isolation.

### 2. From Failures to Evolution: Behavioral Rubrics for Self-Evolving Agent Harnesses
**arXiv:** 2612.33053 (submitted 20 Dec 2026)  
**Core claim + evidence:** Introduces behavioral rubrics (desired behavior + applicable context + boundary constraints + supporting evidence) as an implementation-agnostic interface between execution traces and harness edits. Hierarchical experience memory preserves provenance (evidence → rubric → realization + outcome). On SWE-bench Verified and AppWorld across three models, RHE outperforms prior harness-evolution and experience methods; rubrics discovered on SWE transfer effectively to AppWorld.  
**Concrete tasks for harness:**  
- Extract and store behavioral rubrics in the autonomy ledger with explicit context and boundary fields; retrieve similar rubrics as context for new proposals.  
- Require every admitted edit to link back to at least one rubric and its supporting paired evidence.  
- Test cross-task transfer of rubrics by replaying held-out tasks under the new realization.  
**Potential risks:** Rubric quality depends on diagnosis accuracy; overly abstract rubrics may permit divergent or unsafe realizations; memory growth without pruning increases retrieval noise.

### 3. Self-Induced Livelock in LLM Agent Harnesses
**arXiv:** 2612.29384 (submitted 17 Dec 2026)  
**Core claim + evidence:** Compaction can induce livelock even for a deterministic cooperative script: it discards a still-needed file, re-read triggers another compaction that discards another. Reproduced in six released harnesses (pi, Hermes, etc.); one Hermes run sent 132M input tokens with zero result. Onset rules derived from source + one calibration run predicted 60/62 outcomes. Governor that counts only novel tool-output text or novel write-argument combinations as progress stopped all 48 held-out scripted loops, spared all 48 controls, and cut forwarded loop tokens 86.8–99.8%. Loop-related issues more than doubled in share across 20 harnesses.  
**Concrete tasks for harness:**  
- Add a progress governor to the autonomy ledger: log epochs between visible novel progress; halt or flag after N epochs without novel tool output or write.  
- Require calibration of compaction trigger vs working-set size before enabling aggressive compaction; store onset predictions with paired outcomes.  
- Prefer external progress files or ledger entries outside the compacted summary for completed subgoals.  
**Potential risks:** Governor may false-positive on slow but legitimate exploration; calibration drift if model or tools change; external progress files need integrity checks.

### 4. vHarness: Formally Verifying AI Agent Harnesses via a Microkernel Architecture
**arXiv:** 2612.20556 (submitted 13 Dec 2026)  
**Core claim + evidence:** Isolates async-safety control logic (tool-result pairing, post-cancellation revocation, budget mediation) in a small verified per-session kernel (Verus, ~14k SLOC Rust). Applied to Pi and DeepSeek Harness: all 17,719 upstream tests pass, all 63 failure scenarios blocked, prevents 440/846 (52%) historical bugs, adds ~1 ms turn latency (<0.5% overhead). Three-layer proof (interrupt-safe refinement, induction over sequences, host composition).  
**Concrete tasks for harness:**  
- Maintain a lightweight invariant checklist in the ledger for unique tool-result pairing, revocation on cancel, and budget mediation; measure residual unpaired or late-effect incidents under paired runs.  
- Treat the critical control core as less frequently edited than surrounding services; require stronger evidence gates for changes to it.  
- Log async-safety incidents separately from model failures.  
**Potential risks:** Formal verification overhead and tool-chain complexity; only covers the compact kernel (remaining ~half of historical bugs outside scope); integration bugs at the host-shim boundary.

## Broader Scientific Influences
- **Systems engineering:** Modular component isolation + gated evolution (paper 1) and microkernel separation of verified core from evolvable services (paper 4).
- **Cognitive science / psychology:** Behavioral rubrics as intermediate specification and hierarchical provenance memory for experience consolidation (paper 2).
- **Control theory / concurrency:** Livelock detection via progress certificates and onset prediction from source + calibration (paper 3).

## Practical Takeaways for the Current Harness
- Map ledger entries and process steps onto the four editable components; enforce diagnosis + held-out/replay validation before admission.
- Store behavioral rubrics with context, boundaries, and provenance links; retrieve them for proposals.
- Implement a simple progress governor (novel tool output or write) and log compaction-onset measurements.
- Strengthen invariant checks for tool-result pairing and cancellation revocation; measure residual incidents.
- Do not modify production code or the hard bank without explicit approval and paired evidence.

**Status:** Summary only. No production changes proposed for immediate execution. Operator review required before any harness edits.
