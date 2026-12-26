# Development policy

Quality, correctness, security and maintainability are mandatory. Prefer efficient resource use over speed. Reuse existing code and mature libraries; avoid redundant exploration, implementation and reviews.

- The repository is the source of truth; chat and session memory are not. A fresh agent with only the repository must be able to continue.
- Write decisions, scope changes and new rules agreed in conversation to docs/DECISIONS.md, the relevant planning doc or these policies before acting on them, and always before ending a session.
- When documentation and code or git history disagree, trust the code and history, then correct the documentation and note why.
- Prefer a fresh session per group of batches (docs/SESSIONS.md), resumed from the repository, over one long session; use compaction only as a safety net within a batch.
- Docs before code: write no code until the planning docs required for the project's mode (Lite or Standard) are ready, as docs/README.md defines.
- Inspect existing work and relevant contracts before changing code. Preserve uncommitted work.
- Plan only as much as needed; execute bounded, dependency-ordered batches. Never guess unclear requirements: mark them `[NEEDS CLARIFICATION: question]` and ask; no batch starts while a marker remains in its scope.
- Check every batch plan against the principles and gates in docs/ARCHITECTURE.md before delegating it; record any exception there first.
- Delegate only when useful. Default to one worker; never exceed two active workers without explicit user approval. No nested delegation. Maximum-resource mode requires explicit approval.
- Give each worker a brief: goal, files it owns, the exact files and doc sections to read, acceptance criteria and checks to run. Keep it to about 3 tasks. Request concise results, not transcripts.
- When creating or rewriting a README, follow the `readme-showcase` skill.
- Run targeted tests first and comprehensive verification at integration milestones. Never claim unrun checks passed.
- docs/PROGRESS.md is the single canonical progress file and docs/ROADMAP.md the single task list; record significant decisions in docs/DECISIONS.md. Keep documentation concise.
- Update PROGRESS.md continuously: at session start (after reading it), after significant tasks, after integrating worker results, at phase transitions, on significant blockers, after important verification, before compaction and before ending a session. Never defer updates to a final report; sessions can end unexpectedly.
- Only the primary agent edits PROGRESS.md and ROADMAP.md. Workers report results to the primary agent instead.
- Progress uses weighted phases totalling 100%, including testing and verification. Separate implemented from verified work, count placeholders as 0, allow progress to decrease, label estimates separately from measured results, and never report 100% while required implementation or verification remains.
- Compact context only when necessary and supported; preserve critical state first. Never compact on a fixed schedule.
- Stop after a meaningful batch for a usage checkpoint unless the user authorizes continued batches. Never invent remaining quota.
- Do not push, deploy, or perform destructive operations without authorization.
- Commits, tags, PRs and release notes use only the repository owner's configured git identity. Never add AI co-author trailers, "Generated with" lines or AI-assistance mentions.
- Use Conventional Commits (`type(scope): summary`) for commits.
- PR titles use `Area - Change`: 4-6 words in the change, every word capitalised, optional version suffix.
  - Examples: `Timer - Keep Time After Page Reload`, `Workflow - Add Quality Gates And Hooks (v0.4.0)`.
- Branch name and PR title rules are mandatory and override any name a tool or environment suggests. Check with `.github/scripts/check-names.sh`; never bypass a block.
- Branch names must be descriptive: `type/short-kebab-description`.
  - Types: feat, fix, docs, chore, refactor, test, perf, ci.
  - Examples: `feat/today-timeline`, `fix/timer-reload-drift`.
  - Never use random or generated names.
- Check the current branch before the first commit of a session. Tools and cloud environments often create branches with generated names (random words or IDs, e.g. `claude/eager-newton-nz06y4`, `codex/a1b2c3`). If yours has one, rename it to a descriptive name with `git branch -m <type>/<description>` before committing.
  - Keep a `claude/` prefix only if the environment rejects a push without it, and put the type after it, e.g. `claude/feat-today-timeline`.
  - Never push a generated branch name. If the environment rejects a push to the renamed branch, stop and report this instead of working around it.
