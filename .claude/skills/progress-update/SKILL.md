---
name: progress-update
description: "Use when updating docs/PROGRESS.md: at session start, after significant tasks, after integrating worker results, at phase transitions, on blockers, after verification, before compaction or session end. Primary agent only."
---
1. Only the primary agent runs this; workers report results instead.
2. Timestamp from the clock: bash `date '+%Y-%m-%d %H:%M %Z'` or PowerShell `Get-Date -Format 'yyyy-MM-dd HH:mm zzz'`. Never guess.
3. Light update (most triggers): set the task status in docs/ROADMAP.md, then make targeted edits of the affected lines in docs/PROGRESS.md; never rewrite the whole file.
4. Full recalculation: at session start/resume, phase transitions, after major verification, or when numbers change materially.
5. Rules:
   - Task credit from docs/ROADMAP.md: `[x]` = 1.0, `[~]` = 0.5, `[ ]` or `[!]` = 0. Placeholders and stubs stay `[ ]`.
   - Phase % = sum of task credits / tasks in phase.
   - Overall % = sum(weight x phase %) / 100, rounded DOWN to whole percent; show the calculation.
   - Weights must total 100 and include testing/verification.
   - Progress bar: 20 chars like `[#######-------------]`, filled = floor(overall / 5), using `#` and `-`.
6. Measured results (tests, builds) only from commands actually run, with date/time, command and result. Everything else is labelled "estimate".
7. Lower percentages when defects or new requirements appear; note the reason and the previous value.
8. Never 100% unless every phase is fully verified. Status values: In progress / Blocked / Awaiting manual verification / Complete.
9. Header Next action must be one specific actionable task.
10. Keep the file compact: never list tasks in it, and keep only the latest 5 test/build results.
