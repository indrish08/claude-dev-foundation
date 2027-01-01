# Planning docs

**No code until the docs marked "before code" are ready.** Ready means no `[prompt]` and no `[NEEDS CLARIFICATION: question]` is left in the file. Replace each prompt with a short answer or "none"; aim for 10-15 minutes per doc. `project-init` fills them with you.

## Pick a mode

Record it on the Mode line in PRD.md.

- **Lite:** scripts, experiments, projects of a day or two.
- **Standard:** multi-session builds or real users. Always Standard for logins, payments or personal data.

## Fill in this order

| # | Doc | Answers | Lite | Standard |
|---|---|---|---|---|
| 1 | PRD.md | What, for whom, why | before code | before code |
| 2 | ARCHITECTURE.md | How it is built | before code | before code |
| 3 | ../AGENTS.md, ../CLAUDE.md | How agents work | ready as is | ready as is |
| 4 | DESIGN-SYSTEM.md | How it looks | delete | before code; delete if no UI |
| 5 | ROADMAP.md | Build order and task status | before the first batch | before the first batch |
| 6 | TESTING.md | What proves it works | delete | before the first batch |
| 7 | SECURITY.md | What keeps it safe | delete | before the first batch |
| 8 | DEPLOYMENT.md | How it ships | delete | Environment variables table in B1; rest before the first deploy |

In Lite, also delete the sections marked "(Standard)" in the docs you keep.

Working files, not planning docs: DECISIONS.md (why), SESSIONS.md (build sessions), PROGRESS.md (percentages, evidence, blockers).

Reference for UI work: [UI-SKILLS.md](UI-SKILLS.md) (ranked tools); delete if no UI.

## Move from Lite to Standard

1. Restore the deleted docs and sections from the project's first commit (`git show <commit>:docs/SECURITY.md`) or from the template repository.
2. Change the Mode line in PRD.md and record the change in DECISIONS.md.
3. Fill in the restored parts before writing more code.
