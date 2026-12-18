---
name: project-init
description: "Use when starting a new project from this template, or when docs/PROGRESS.md is still the blank template: define scope, architecture, design, phases, weights and build sessions, and initialise progress tracking."
---
1. Read the user's goal and the docs/ templates. Ask about unclear scope or stack rather than guess.
2. Fill docs/PLAN.md: requirements, scope (in and out), milestones as dependency-ordered batches with worker and folder ownership, and acceptance criteria. Mark every open point `[NEEDS CLARIFICATION: question]`, ask the user, and resolve all markers before finishing.
3. Fill docs/ARCHITECTURE.md: stack, layout, contracts, shared files with a single owner per batch, commands, and project-specific principles. Check the batch plan against its gates.
4. For projects with a UI, fill docs/DESIGN.md (direction, tokens, components, screen states, breakpoints), using the `frontend-design` skill if available. Otherwise delete docs/DESIGN.md.
5. Define 3-7 phases with weights by effort, totalling 100, with testing/verification included. List tasks per phase. The final phase always includes a "Showcase README (`readme-showcase`)" task.
6. Fill docs/SESSIONS.md: group the batches into sessions, each with a clear stop condition, and fill in the placeholders (git identity, verification commands).
7. Record every decision from the planning conversation in docs/DECISIONS.md, including the phase and weight rationale. Nothing agreed only in chat may be left out.
8. Initialise docs/PROGRESS.md from its template at 0% with a real clock timestamp, Status In progress, Phase 1, and a specific first next action (follow the `progress-update` rules).
9. Planning only: no code and no workers. Commit or push only if the user asks.
