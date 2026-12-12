---
name: progress-update
description: "Use when updating docs/PROGRESS.md: at session start, after significant tasks, after integrating worker results, at phase transitions, on blockers, after verification, before compaction or session end. Primary agent only."
---
1. Only the primary agent runs this; workers report results instead.
2. Timestamp from the clock: bash `date '+%Y-%m-%d %H:%M %Z'` or PowerShell `Get-Date -Format 'yyyy-MM-dd HH:mm zzz'`. Never guess.
3. Light update (most triggers): targeted edits of header lines and affected task lines only; never rewrite the whole file.
4. Full recalculation: at session start/resume, phase transitions, after major verification, or when numbers change materially.
5. Rules:
   - Task credit: verified = 1.0, implemented but unverified = 0.5, placeholder/stub/pending = 0.
   - Phase % = sum of task credits / tasks in phase.
   - Overall % = sum(weight x phase %) / 100, rounded DOWN to whole percent; show the calculation.
   - Weights must total 100 and include testing/verification.
   - Progress bar: 20 chars like `[#######-------------]`, filled = floor(overall / 5), using `#` and `-`.
6. Measured results (tests, builds) only from commands actually run, with date/time, command and result. Everything else is labelled "estimate".
7. Lower percentages when defects or new requirements appear; note the reason and the previous value.
8. Never 100% unless every phase is fully verified. Status values: In progress / Blocked / Awaiting manual verification / Complete.
9. Header Next action must be one specific actionable task.
10. Keep the file compact: one-line tasks, keep only the latest 5 test/build results, collapse completed phases to one line in task lists.
