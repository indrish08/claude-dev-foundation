@AGENTS.md

# Claude Code workflow

The user selects Opus as the main model. Opus plans, decomposes tasks, makes architectural decisions and handles critical escalations. Delegate actual implementation, repository exploration, debugging, tests, routine review and integration to Sonnet using the `sonnet-worker` agent. Keep Opus context focused on decisions and concise worker results.

Use one Sonnet worker by default; use two only for independent substantial tasks. For verification-only steps (build, lint, tests) use the cheaper `test-runner` agent (Haiku). Wait for completion before starting replacements. Do not use inherited or more expensive worker models; cheaper models are fine for mechanical steps. If explicit Sonnet delegation is unavailable, report the limitation and ask before proceeding with a different model. Do not claim the concurrency policy is a runtime-enforced cap.

Claude Code cloud starts each session on a generated branch (e.g. `claude/eager-newton-nz06y4`). Rename it as AGENTS.md requires before the first commit; workers must not create branches unless told the exact name.

Do not automatically launch workers for planning-only requests. Do not assume autonomous compaction is supported; request manual compaction only when needed.

Project hooks in .claude/settings.json show the PROGRESS.md header at session start, block invalid branch names and PR titles, and remind you to update PROGRESS.md after commits. If a hook blocks you, fix the cause; never bypass it.

Builds run as numbered sessions defined in docs/SESSIONS.md. When the user says "Run session <n>" (or `/run-session <n>`), use the `run-session` skill.

## Docs before code

docs/README.md defines the planning docs, the Lite and Standard modes, and when each doc must be ready.

- Before writing or delegating code in a session, read docs/PRD.md, docs/ARCHITECTURE.md and, if it exists, docs/DESIGN-SYSTEM.md once. If one is not ready, stop and finish it with the user first.
- Before UI work, read docs/DESIGN-SYSTEM.md (if it exists) and docs/UI-SKILLS.md, then state which tools you chose and why. Do not use a UI library outside that list without asking the user.
- Mockups are the first stage of UI work: at session start, make mockups of the new or changed screens for all of the session's UI batches, share them together in the chat and ask for one approval before development. Ask again mid-session only if a screen must differ from its approved mockup. Save approved mockups in docs/design/.
- Mockups with no reply 30 minutes after sharing count as approved. Set a 30-minute scheduled message or wakeup when sharing them; if none is available, wait for the user. Any reply cancels the timer: apply requested changes, share again and restart it. Record auto-approvals in docs/DECISIONS.md. This covers mockups only, never commits, pushes, merges or deploys.
- Read other docs only when the task needs them. Give workers the exact sections, not whole docs.
- Update task status in docs/ROADMAP.md as each task changes, not at the end of the session.

## Progress tracking

Opus (the primary session) owns docs/PROGRESS.md and docs/ROADMAP.md and follows the `progress-update` skill. Start each session with `session-resume`; initialise new projects with `project-init` (when PROGRESS.md is still the blank template). Update PROGRESS.md immediately after integrating `sonnet-worker` results and before requesting compaction. Prefer light updates (targeted edits); do not rewrite the whole file. Take timestamps from the system clock, never guess them.
