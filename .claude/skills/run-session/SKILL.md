---
name: run-session
description: "Use when the user says \"run session <n>\", \"/run-session <n>\" or \"continue the build\": run one build session from docs/SESSIONS.md, then stop and report."
---
1. Run `session-resume` first.
2. Read docs/SESSIONS.md: the rules for every session and the notes for this session.
3. Use the session number the user gave. Without one, use the session whose batches include the Next action in docs/PROGRESS.md. If all its batches are already on the main branch, say so and stop.
4. Run only that session's remaining batches, in order, following the per-batch loop in docs/SESSIONS.md (clarification and gate check, briefs, test-runner, ui-review for UI batches).
5. Before stopping, run the end-of-session consistency check from docs/SESSIONS.md.
6. Stop when the session's stop condition or a stop-early condition is met. Before stopping, commit, push when authorised, update docs/PROGRESS.md and give the end-of-session report.
