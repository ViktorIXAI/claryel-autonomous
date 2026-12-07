# Issue #25 bounded audit run 381

- Observation date (UTC): 2026-12-07
- Scope: current issue status, latest known tip, documentation/preservation policy, repository metadata/permissions, audit continuity, exact-tip CI, and combined status.
- Issue #25: OPEN. No completion or closure claim is made.

## Exact-tip CI evidence

Tip audited: 79c99c6d6437d48bda33112605c379c79dda3cae

Push runs:
- contour self-tests #1240 / run 47881434473: FAILURE
- secret-scan #1219 / run 47881434540: FAILURE
- devsecops #1201 / run 47881434536: SUCCESS
- hard-v6 scoring contracts #1047 / run 47881435039: SUCCESS

Pull-request runs for this SHA: none observed.
Scheduled runs for this SHA: none observed.
Legacy combined status: statuses=[]; retained as an evidence gap, not interpreted as pass.

## Preservation and metadata notes

- Historical evidence-preservation requirements remain active; no historical file, frozen benchmark/result bytes, security policy, workflow semantics, or Git history was deleted or silently rewritten.
- Repository metadata and collaborator permission were inspected; no metadata correction was applied in this bounded run.
- Current documentation still distinguishes historical chronology from later current-line claims and explicitly leaves exact-tip CI and revision-by-revision mapping open.

## Acceptance state

Not complete. Remaining blockers include:
1. failing exact-tip checks without approved/private disposition;
2. independently demonstrated repository-wide content coverage;
3. contradiction matrix and owner-question closure;
4. revision-by-revision provenance/disposition;
5. clean exact-tip verification package.

Raw secret-scan findings are intentionally not reproduced here.
