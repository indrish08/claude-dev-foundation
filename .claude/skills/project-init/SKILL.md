---
name: project-init
description: "Use when starting a new project from this template, or when docs/PROGRESS.md is still the blank template: define scope, phases and weights, and initialise progress tracking."
---
1. Read the user's goal, docs/PLAN.md and docs/ARCHITECTURE.md. Ask about unclear scope or stack rather than guess.
2. Fill docs/PLAN.md: requirements, scope, milestones, acceptance criteria.
3. Define 3-7 phases with weights by effort, totalling 100, with testing/verification included. List tasks per phase.
4. Initialise docs/PROGRESS.md from its template at 0% with a real clock timestamp, Status In progress, Phase 1, and a specific first next action (follow the `progress-update` rules).
5. Record the phase and weight rationale in docs/DECISIONS.md.
6. Planning only: no code, no workers, no commits.
