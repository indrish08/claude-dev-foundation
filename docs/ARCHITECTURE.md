# Architecture

Significant choices and their reasons go in DECISIONS.md, not here.

## Principles and gates

Check every batch plan against these gates before delegating it. A plan that fails a gate needs a row in "Exceptions" first.

1. **Simplest design that meets PRD.md.** No features, options or extension points for imagined future needs.
2. **Use the framework and libraries directly.** No wrapper layers or custom abstractions without a second real use.
3. **One representation per concept.** One type, store or table for each domain concept; no parallel copies to keep in sync.
4. **Core logic is pure and tested.** Business rules and calculations live outside UI and I/O code and have unit tests.
5. **Clear ownership.** Shared files have one owner per batch; workers stay inside their assigned folders.
6. [project-specific principle, e.g. local-first or a performance budget, or none]

### Exceptions

| Date | Gate | What and why | Simpler option rejected because |
|---|---|---|---|

## System overview (Standard)

[2-3 sentences: the main parts and how they connect, e.g. client -> API -> services -> database]

## Stack

| Layer | Technology |
|---|---|
| Frontend | [technology or none] |
| Backend | [technology or none] |
| Database | [technology or none] |
| Auth | [technology or none] |
| Hosting | [technology or none] |

## Request lifecycle (Standard)

Trace one typical action, e.g. "create project":

1. UI: [what triggers it]
2. API: [route, validation, auth check]
3. Service: [business rule applied]
4. Database: [read or write]
5. Response: [success and error shape]

## Data model (Standard)

| Entity | Key fields | Relationships | Constraints |
|---|---|---|---|
| [entity] | [field: type] | [e.g. one user has many projects] | [unique, required, indexed] |

Schema changes: [migration tool and rule]

## External services (Standard)

| Service | Purpose | Auth | Timeout and retry | When it fails |
|---|---|---|---|---|
| [service or none] | [purpose] | [method] | [timeout, retry rule] | [what the user sees and what happens] |

Retry only operations that are safe to repeat. Credentials stay server-side; variable names are in DEPLOYMENT.md.

## Layout

[shallow folder tree with one line per folder]

## Dependency rules (Standard)

- [which layer may call which, e.g. UI calls only the API; business rules live in services]
- Shared files and their single owner: [file: owner]

## Conventions (Standard)

- Formatter and linter: [tools; their config is the style guide]
- Naming and patterns the linter cannot check: [rules or none]

## Commands

| Task | Command |
|---|---|
| Dev | [command] |
| Build | [command] |
| Lint | [command] |
| Test | [command] |
| End to end | [command or none] |
