# Build sessions

The build runs as numbered sessions. Start each one in a fresh session with:

```
Run session <n> from docs/SESSIONS.md
```

(or `/run-session <n>`). If a session stops early, start a fresh session with the same line; `session-resume` continues from the repository.

<!-- project-init fills the table and placeholders below. -->

| Session | Batches | Focus | Read first | Stop when |
|---|---|---|---|---|
| S1 | B1 | <focus> | <doc sections> | B1 is on main |

## Rules for every session

**Start**
1. Run `session-resume`. Read docs/PROGRESS.md first, then the docs CLAUDE.md requires before coding, and only the parts of docs/ROADMAP.md, docs/DECISIONS.md and other docs the current batch needs.
2. Check the branch. If it has a generated name, do not commit to it or push it; switch to the main branch and create the batch branch.
3. Set the git identity: `git config user.name "<owner name>"` and `git config user.email "<owner email>"`.
4. If any batch in the session changes UI, do the mockup stage now (CLAUDE.md): share the mockups for all of them together and wait for approval, or 30 minutes without a reply. No development before that. Save the approved mockups on the first batch branch.

**For each batch**
1. Create `<type>/bn-<short-name>` from the latest main branch.
2. Check the batch: no `[NEEDS CLARIFICATION]` markers in its scope, and its plan passes the gates in docs/ARCHITECTURE.md.
3. Implement it with at most 2 workers, as the docs/ROADMAP.md batch table assigns, each with a brief (goal, owned files, exact files and doc sections to read, acceptance criteria, checks; about 3 tasks).
4. Verify the combined result with the `test-runner` agent: `<build command>`, `<lint command>`, `<test command>`. Send only failures back to a worker; at most 2 fix rounds.
5. If the batch changed UI, run `ui-review`; its high and medium findings use the same fix rounds.
6. Check the definition of done in docs/TESTING.md (Standard). Update task status in docs/ROADMAP.md, then docs/PROGRESS.md with Next action set to the next batch.
7. Commit with Conventional Commits under the owner's identity only.
8. Push the branch, merge it into main and push main, or open a pull request if the user prefers review. Never force-push.

**End of session: consistency check.** One sonnet-worker compares the docs/PRD.md acceptance criteria for this session's batches with what was built and returns deviations only. Each deviation is either scheduled as a task in the next batch or recorded with a reason in docs/DECISIONS.md, never left only in Known issues.

**Release batch:** run `launch-check` before release or deploy; its findings become tasks in docs/ROADMAP.md.

**Stop early** if a batch still fails after 2 fix rounds, a blocker needs the user's decision, or usage or context runs low. Commit, push and record the exact state in docs/PROGRESS.md first.

**Never** fake results for checks the environment cannot run; record them as blockers in docs/PROGRESS.md.

**End-of-session report:** batches completed, commands run and results, progress % and bar, blockers, manual checks for the user, next action.

## Session notes

### S1
- <notes specific to this session>

### Last session
- README: follow the `readme-showcase` skill.
