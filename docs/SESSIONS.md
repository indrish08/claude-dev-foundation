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
1. Run `session-resume`. Read docs/PROGRESS.md first, then only the parts of docs/PLAN.md, docs/ARCHITECTURE.md and docs/DECISIONS.md the current batch needs.
2. Check the branch. If it has a generated name, do not commit to it or push it; switch to the main branch and create the batch branch.
3. Set the git identity: `git config user.name "<owner name>"` and `git config user.email "<owner email>"`.

**For each batch**
1. Create `<type>/bn-<short-name>` from the latest main branch.
2. Implement it with at most 2 workers, as the PLAN.md batch table assigns.
3. Verify the combined result: `<build command>`, `<lint command>`, `<test command>`. Send only failures back to a worker; at most 2 fix rounds.
4. Update docs/PROGRESS.md, with Next action set to the next batch.
5. Commit with Conventional Commits under the owner's identity only.
6. Push the branch, merge it into main and push main, or open a pull request if the user prefers review. Never force-push.

**Stop early** if a batch still fails after 2 fix rounds, a blocker needs the user's decision, or usage or context runs low. Commit, push and record the exact state in docs/PROGRESS.md first.

**Never** fake results for checks the environment cannot run; record them as blockers in docs/PROGRESS.md.

**End-of-session report:** batches completed, commands run and results, progress % and bar, blockers, manual checks for the user, next action.

## Session notes

### S1
- <notes specific to this session>

### Last session
- README: follow the `readme-showcase` skill.
