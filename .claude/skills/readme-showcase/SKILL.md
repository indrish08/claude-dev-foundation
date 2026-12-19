---
name: readme-showcase
description: "Use whenever creating, rewriting or polishing a README, or preparing a release: produces a clean, informative showcase README with meaningful visuals."
---
1. Read docs/PLAN.md, docs/ARCHITECTURE.md and the actual scripts and config. Describe only what exists; never invent features, numbers or commands.
2. Structure, in this order (skip sections that do not apply):
   - Header, centred: logo or wordmark, name, one-line tagline, badges.
   - Hero visual. For UIs, a screenshot that switches with the GitHub theme via `<picture>` and `prefers-color-scheme`.
   - Table of contents (when the README has more than about 5 sections).
   - Demo: a short GIF, or for non-UI projects a terminal session or code example.
   - Features grouped by the product's core ideas, each with 1-2 sentences, visuals placed only where they help.
   - Quick start (copy-paste commands), a scripts table, tech stack, a shallow project structure.
   - How it works: the core logic or calculations in plain words.
   - Roadmap, then privacy or usage notes.
   - No LICENSE, CONTRIBUTING or CHANGELOG sections; those have their own files. Link the licence in one line at most.
3. Visuals: only 2-4 meaningful screenshots. Capture them with a committed, repeatable script using realistic seeded data and a fixed clock; never show empty states. Optimise images (about 1600px wide or less) and keep the GIF small.
4. Use GitHub admonitions (`> [!NOTE]`, `> [!TIP]`, `> [!WARNING]`) only for points readers must not miss, such as prerequisites or destructive commands; at most about 3 per README.
5. Badges must be live (CI status, package version) or omitted. Never hand-write results such as "tests passing" or test counts.
6. Done when: every link and image resolves on GitHub, it reads well in light and dark themes, commands work from a clean clone, and the prose is brief.
