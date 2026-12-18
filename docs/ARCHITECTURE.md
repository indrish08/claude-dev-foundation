# Architecture

Record project-specific stack, layout, boundaries, contracts and constraints. `project-init` fills this file.

## Principles and gates

Check every batch plan against these gates before delegating it. A plan that fails a gate needs a row in "Exceptions" first.

1. **Simplest design that meets PLAN.md.** No features, options or extension points for imagined future needs.
2. **Use the framework and libraries directly.** No wrapper layers or custom abstractions without a second real use.
3. **One representation per concept.** One type, store or table for each domain concept; no parallel copies to keep in sync.
4. **Core logic is pure and tested.** Business rules and calculations live outside UI and I/O code and have unit tests.
5. **Clear ownership.** Shared files have one owner per batch; workers stay inside their assigned folders.
6. <project-specific principle, e.g. local-first, accessibility level, performance budget>

### Exceptions

| Date | Gate | What and why | Simpler option rejected because |
|---|---|---|---|

## Stack

<languages, frameworks, libraries, storage>

## Layout

<shallow folder tree with one line per folder>

## Contracts and shared files

<data model, APIs, shared files and their single owner>

## Commands

<build, lint, test, e2e, dev>
