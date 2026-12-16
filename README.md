# Dev Foundation

Version: 0.3.0

A technology-neutral GitHub template for efficient AI-assisted development.

1. Upload these files to a private GitHub repository and enable Template repository in its settings.
2. Create a project using the template. Fill in the project-specific documents as needed.
3. Start Claude Code Cloud with Opus selected and describe the goal. `project-init` fills PLAN, ARCHITECTURE, DECISIONS, SESSIONS and PROGRESS; no code yet.
4. Build one session at a time: start a fresh session with `Run session <n> from docs/SESSIONS.md`. Check usage between sessions.

## How it works

The repository is the source of truth. Every session rebuilds its state from the docs and git history, not from chat or memory, so any fresh session can continue where the last one stopped.

| Need | File |
|---|---|
| Requirements, batches, acceptance criteria | docs/PLAN.md |
| Stack, layout, ownership | docs/ARCHITECTURE.md |
| Decisions and rationale | docs/DECISIONS.md |
| Session plan and per-batch loop | docs/SESSIONS.md |
| Current state and next action | docs/PROGRESS.md |

AGENTS.md contains portable policies; CLAUDE.md adds Claude-specific instructions. Other agents can use AGENTS.md without adopting Claude-specific model names. The worker cap is instructional, not enforced by a runtime guard. Template copies do not automatically receive updates. Validate model selection, agent discovery and instruction loading in the actual cloud environment before relying on them.

## Progress tracking

docs/PROGRESS.md is the canonical progress file: weighted phases, a progress bar, and implemented vs verified work. It is updated continuously at defined triggers (see AGENTS.md). Only the primary agent edits it; workers report to it. Skills in .claude/skills run automatically or via /name: `project-init` (new project setup), `session-resume` (session start), `run-session` (one build session), `readme-showcase` (release README), `progress-update` (updates and calculation rules). These rules are instructional, not runtime-enforced; a hook could enforce them later.

Git conventions: commits use the owner's identity, Conventional Commits, and descriptive `type/short-kebab-description` branch names. Generated branch names (such as the `claude/<random>` branches Claude Code cloud creates) are renamed before the first commit and never pushed.
