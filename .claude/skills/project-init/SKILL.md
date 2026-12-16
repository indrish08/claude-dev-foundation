---
name: project-init
description: "Use when starting a new project from this template, or when docs/PROGRESS.md is still the blank template: define scope, architecture, phases, weights and build sessions, and initialise progress tracking."
---
1. Read the user's goal, docs/PLAN.md and docs/ARCHITECTURE.md. Ask about unclear scope or stack rather than guess.
2. Fill docs/PLAN.md: requirements, scope (in and out), milestones as dependency-ordered batches with worker and folder ownership, and acceptance criteria.
3. Fill docs/ARCHITECTURE.md: stack, folder layout, boundaries and contracts, shared files with a single owner per batch, and verification commands.
4. Define 3-7 phases with weights by effort, totalling 100, with testing/verification included. List tasks per phase. The final phase always includes a "Showcase README (`readme-showcase`)" task.
5. Fill docs/SESSIONS.md: group the batches into sessions, each with a clear stop condition, and fill in the placeholders (git identity, verification commands).
6. Record every decision from the planning conversation in docs/DECISIONS.md, including the phase and weight rationale. Nothing agreed only in chat may be left out.
7. Initialise docs/PROGRESS.md from its template at 0% with a real clock timestamp, Status In progress, Phase 1, and a specific first next action (follow the `progress-update` rules).
8. Planning only: no code and no workers. Commit or push only if the user asks.
