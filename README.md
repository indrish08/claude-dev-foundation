# Dev Foundation

Version: 0.7.0

A technology-neutral GitHub template for efficient AI-assisted development.

1. Upload these files to a private GitHub repository and enable Template repository in its settings.
2. Create a project using the template. The planning templates are in docs/.
3. Start Claude Code Cloud with Opus selected and describe the goal. `project-init` helps you pick Lite (small projects) or Standard, then fills the planning docs with you. No code until they are ready; see [docs/README.md](docs/README.md).
4. Build one session at a time: start a fresh session with `Run session <n> from docs/SESSIONS.md`. Check usage between sessions.

## How it works

The repository is the source of truth. Every session rebuilds its state from the docs and git history, not from chat or memory, so any fresh session can continue where the last one stopped.

| Need | File |
|---|---|
| Fill order, Lite and Standard modes, no-code rule | docs/README.md |
| Requirements, scope, acceptance criteria | docs/PRD.md |
| Stack, data model, layout, principles and gates | docs/ARCHITECTURE.md |
| Design system for UI projects | docs/DESIGN-SYSTEM.md |
| Ranked UI skills and libraries | [docs/UI-SKILLS.md](docs/UI-SKILLS.md) |
| Phases, batches, task status | docs/ROADMAP.md |
| Test strategy, definition of done | docs/TESTING.md |
| Auth, secrets, vulnerability checklist | docs/SECURITY.md |
| Environments, deploy steps, rollback | docs/DEPLOYMENT.md |
| Decisions and rationale | docs/DECISIONS.md |
| Session plan and per-batch loop | docs/SESSIONS.md |
| Current state and next action | docs/PROGRESS.md |

AGENTS.md contains portable policies; CLAUDE.md adds Claude-specific instructions. Other agents can use AGENTS.md without adopting Claude-specific model names. The worker cap is instructional, not enforced by a runtime guard. Template copies do not automatically receive updates. Validate model selection, agent discovery and instruction loading in the actual cloud environment before relying on them.

## Progress tracking

docs/PROGRESS.md is the canonical progress file: weighted phases, a progress bar, and implemented vs verified work. Tasks are listed only in docs/ROADMAP.md. Both are updated continuously at defined triggers (see AGENTS.md). Only the primary agent edits them; workers report to it. Skills in .claude/skills run automatically or via /name: `project-init` (new project setup), `session-resume` (session start), `run-session` (one build session), `readme-showcase` (release README), `ui-review` (screenshot check of UI batches), `launch-check` (release readiness check), `progress-update` (updates and calculation rules). These rules are instructional, not runtime-enforced; a hook could enforce them later.

Git conventions: commits use the owner's identity, Conventional Commits, and descriptive `type/short-kebab-description` branch names. PR titles use `Area - Change`, with 4-6 capitalised words in the change. Generated branch names (such as the `claude/<random>` branches Claude Code cloud creates) are renamed before the first commit and never pushed.

## Quality and cost controls

- **Clarify first:** unclear requirements are marked `[NEEDS CLARIFICATION]` and resolved before any batch starts.
- **Gates:** each batch plan is checked against the principles in docs/ARCHITECTURE.md (simplest design, no speculative abstraction, one representation per concept).
- **Lean workers:** every worker gets a short brief naming the exact files and doc sections to read; verification runs on the cheaper `test-runner` agent.
- **UI review:** every UI batch is screenshot-checked against docs/DESIGN-SYSTEM.md at narrow and wide sizes, light and dark.
- **Consistency check:** each session ends by comparing PRD.md acceptance criteria with what was built.
- **Launch check:** before the first production deploy or a release, `launch-check` reports a readiness verdict for that commit.
- **Hooks** (.claude/settings.json): show the progress header at session start, block Claude from using invalid branch names or PR titles, and remind to update PROGRESS.md after commits. They need `bash` and `git`.
- **Names check** (.github/workflows/names.yml): fails a pull request with an invalid branch name or title. To block merging, mark it as a required check in the repository settings.
