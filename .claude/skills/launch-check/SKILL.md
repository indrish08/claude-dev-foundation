---
name: launch-check
description: "Use in the release phase, before the first production deploy or a release: check the whole project against its docs and report a readiness verdict, without fixing anything."
---
1. Report only: never fix anything during the check. Delegate to one sonnet-worker with this brief: the commit to check, these steps, docs/PRD.md, docs/ARCHITECTURE.md, docs/TESTING.md, docs/SECURITY.md, docs/DEPLOYMENT.md, and the latest `ui-review` findings. Run the commands in docs/ARCHITECTURE.md with the `test-runner` agent.
2. Check the product: every must-have acceptance criterion and core journey (docs/PRD.md; "Must never break" in docs/TESTING.md); full build, lint, test and end to end.
3. Check the code across the whole project: every item in the docs/SECURITY.md vulnerability checklist; the gates and dependency rules in docs/ARCHITECTURE.md; dead or duplicate code and unused dependencies.
4. Check behaviour: each external service failing; empty, loading and error states, narrow and wide layouts, and accessibility, from `ui-review` evidence (rerun it if stale); performance against any docs/PRD.md target. Check docs/DEPLOYMENT.md: environment variables, migrations, backup, rollback and monitoring.
5. Mark each check pass, fail, unverified or n/a, with the command or file:line. Code existing is not proof it works. A check that cannot run here is unverified, never passed. Items that only exist after the first deploy (e.g. live HTTPS and headers) are "after deploy": check their configuration now and add them to the smoke test in docs/DEPLOYMENT.md; they do not block the verdict.
6. Rate each finding blocker, high, medium or low. Verdict:
   - NOT READY: any blocker or high finding, or a must-have criterion, build, test or security item failed or is unverified.
   - READY WITH WARNINGS: only medium or low findings, or other unverified checks, remain.
   - READY: otherwise.
7. The primary agent turns findings into docs/ROADMAP.md tasks (fixed and verified as a normal batch), records blockers and the verdict with date and commit in docs/PROGRESS.md, and reruns affected checks after fixes. The verdict applies to the commit checked; later commits that change only documentation keep it, any other change needs the affected checks rerun.
8. Lite: skip checks whose doc or section was deleted (docs/README.md lists them) and say which; still check for secrets in code and git, and audit dependencies.
9. The verdict does not authorise a deploy; the user decides. End the report with the verdict, findings by severity, unverified checks, and manual checks for the user.
