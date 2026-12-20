> Historical 2027 material. For the current 2050 game see CURRENT_STATE.md and ../architecture/CRISIS.md.

# Scope and limits
- Single-quarter preview with fixed monthly receipts and spending. No live Q2 simulation. Deferred policy effects are reminders only. Several reference scenario results are deterministic simplifications.
- The revised prologue uses one existing palace painting and text-only scenes in other locations. The complete V4 eight-scene biography arc, portraits and original locations remain unimplemented. Family choices and most memories are recorded for narrative use. Only selected replies have immediate effects, including depot experience, union trust and letter callbacks. No full relationship, personality drift, dynasty, party, court or geographical simulation yet.
- Cabinet is an advisory reader. Ministerial negotiations use accept or withdraw. No interactive province map, dynamic economy or executable scenario editor yet.
- Single manual desk save with basic validation. No recovery for externally modified files. No prologue save. Disk path depends on Godot user data settings.
- Tested headlessly on Linux with Godot 4.8. Native desktop appearance, input, high-DPI scaling and Windows export remain unverified.

0.1.1.1 improves the narrative opening but retains the same simulation scope. It validates the existing save structure and arithmetic before loading/writing, but does not yet migrate to a continuous-campaign schema or supply user-facing recovery beyond the existing error notice. It has no remote Git backup, and its new engine modules have not been manually played on Windows.
