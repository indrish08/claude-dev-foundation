@AGENTS.md

# Claude Code workflow

The user selects Opus as the main model. Opus plans, decomposes tasks, makes architectural decisions and handles critical escalations. Delegate actual implementation, repository exploration, debugging, tests, routine review and integration to Sonnet using the `sonnet-worker` agent. Keep Opus context focused on decisions and concise worker results.

Use one Sonnet worker by default; use two only for independent substantial tasks. Wait for completion before starting replacements. Do not use inherited or more expensive worker models. If explicit Sonnet delegation is unavailable, report the limitation and ask before proceeding with a different model. Do not claim the concurrency policy is a runtime-enforced cap.

Claude Code cloud starts each session on a generated branch (e.g. `claude/eager-newton-nz06y4`). Rename it as AGENTS.md requires before the first commit; workers must not create branches unless told the exact name.

Do not automatically launch workers for planning-only requests. Do not assume autonomous compaction is supported; request manual compaction only when needed.

Builds run as numbered sessions defined in docs/SESSIONS.md. When the user says "Run session <n>" (or `/run-session <n>`), use the `run-session` skill.

Project-specific requirements belong in docs/PLAN.md and docs/ARCHITECTURE.md. Read relevant sections on demand rather than importing all documentation into every session.

## Progress tracking

Opus (the primary session) owns docs/PROGRESS.md and follows the `progress-update` skill. Start each session with `session-resume`; initialise new projects with `project-init` (when PROGRESS.md is still the blank template). Update PROGRESS.md immediately after integrating `sonnet-worker` results and before requesting compaction. Prefer light updates (targeted edits); do not rewrite the whole file. Take timestamps from the system clock, never guess them.
