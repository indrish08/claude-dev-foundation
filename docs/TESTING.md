# Testing

Commands are in ARCHITECTURE.md; results go in PROGRESS.md.

## Strategy

- Approach: [e.g. many unit tests, some integration tests, a few end-to-end tests]
- Tools: [test runner, end-to-end tool]
- Test data: [fixtures, factories, seeded database]
- Must never break: [the 2-3 flows that matter most]

## What to test per layer

| Layer | Test | Do not test |
|---|---|---|
| Core logic | [rules, calculations, edge cases] | [framework behaviour] |
| API and services | [valid, invalid and unauthorised requests] | [third-party internals] |
| Data | [constraints, migrations] | [the database engine] |
| UI | [key interactions; visuals are covered by `ui-review`] | [static markup] |
| End to end | [the flows listed above] | [every variation] |

## Definition of done

A task is `[x]` in ROADMAP.md only when all of these hold:

- [ ] Its acceptance criteria in PRD.md are met
- [ ] New logic has tests, and a bug fix has a test that failed before the fix
- [ ] Build, lint and all affected tests pass, with results recorded
- [ ] The SECURITY.md checklist passes for the code it touches
- [ ] UI changes passed `ui-review`
- [ ] Docs match the new behaviour
