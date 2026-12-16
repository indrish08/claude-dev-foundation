---
name: session-resume
description: "Use at the start of every development session, or when resuming after an interruption or compaction, before any other work."
---
1. Rebuild state only from the repository. Do not rely on earlier chat, summaries or memory.
2. Read docs/PROGRESS.md first. If it is the blank template, use `project-init` instead.
3. Reconcile it with `git status`, recent `git log`, open branches and the actual files. Code and history win over documentation; treat claims without evidence as unverified.
4. Correct stale documentation and numbers (they may go down) and note why.
5. Update header timestamp, status and next action immediately (`progress-update`, light or full as appropriate).
6. Continue with the next action. Do not redo verified work.
