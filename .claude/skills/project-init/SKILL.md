---
name: project-init
description: "Use when starting a new project from this template, or when docs/PROGRESS.md is still the blank template: define scope, architecture, design, phases, weights and build sessions, and initialise progress tracking."
---
1. Read the user's goal and docs/README.md. Ask about unclear scope or stack rather than guess.
2. Recommend Lite or Standard using docs/README.md and let the user confirm. Record it on the Mode line in docs/PRD.md. In Lite, delete the docs and "(Standard)" sections that docs/README.md lists; the blank templates must already be committed so they can be restored.
3. Fill the docs in the order docs/README.md gives, replacing every `[prompt]`. Mark open points `[NEEDS CLARIFICATION: question]`, ask the user, and resolve them all before finishing. Use the `frontend-design` skill, if available, for docs/DESIGN-SYSTEM.md; delete that file for projects without a UI.
4. Do not go past a doc marked "before code" while it is not ready.
5. In docs/ROADMAP.md, define 3-7 phases (Lite: 1-3) with dependency-ordered batches, and worker and folder ownership. If there is no working app yet, make B1 a setup batch: the app starts; build, lint and test commands run (with at least one real test); the documented commands in docs/ARCHITECTURE.md work; `.env.example` lists the needed variable names, if any (Standard: and the docs/DEPLOYMENT.md Environment variables table is up to date); no product features. Skip it for an existing working codebase, or a Lite script too small to need it, and say why in docs/DECISIONS.md. Include testing and verification. Keep the release phase last. Check the batches against the gates in docs/ARCHITECTURE.md.
6. Fill docs/SESSIONS.md: group the batches into sessions, each with a clear stop condition, and fill in the placeholders (git identity, verification commands). Lite usually needs one session.
7. Record every decision from the planning conversation in docs/DECISIONS.md, including the mode and the phase and weight rationale. Nothing agreed only in chat may be left out.
8. Initialise docs/PROGRESS.md from its template with the ROADMAP.md phases and weights by effort totalling 100, at 0%, with a real clock timestamp, Status In progress, Phase 1, and a specific first next action (follow the `progress-update` rules).
9. Planning only: no code and no workers. Commit or push only if the user asks.
