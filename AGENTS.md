# Development policy

Quality, correctness, security and maintainability are mandatory. Prefer efficient resource use over speed. Reuse existing code and mature libraries; avoid redundant exploration, implementation and reviews.

- Inspect existing work and relevant contracts before changing code. Preserve uncommitted work.
- Plan only as much as needed; execute bounded, dependency-ordered batches.
- Delegate only when useful. Default to one worker; never exceed two active workers without explicit user approval. No nested delegation. Maximum-resource mode requires explicit approval.
- Give workers focused scope, relevant paths, acceptance criteria and ownership. Request concise results, not transcripts.
- Run targeted tests first and comprehensive verification at integration milestones. Never claim unrun checks passed.
- docs/PROGRESS.md is the single canonical progress file; record significant decisions in docs/DECISIONS.md. Keep documentation concise.
- Update PROGRESS.md continuously: at session start (after reading it), after significant tasks, after integrating worker results, at phase transitions, on significant blockers, after important verification, before compaction and before ending a session. Never defer updates to a final report; sessions can end unexpectedly.
- Only the primary agent edits PROGRESS.md. Workers report results to the primary agent instead.
- Progress uses weighted phases totalling 100%, including testing and verification. Separate implemented from verified work, count placeholders as 0, allow progress to decrease, label estimates separately from measured results, and never report 100% while required implementation or verification remains.
- Compact context only when necessary and supported; preserve critical state first. Never compact on a fixed schedule.
- Stop after a meaningful batch for a usage checkpoint unless the user authorizes continued batches. Never invent remaining quota.
- Do not push, deploy, or perform destructive operations without authorization.
- Commits, tags, PRs and release notes use only the repository owner's configured git identity. Never add AI co-author trailers, "Generated with" lines or AI-assistance mentions.
- Use Conventional Commits (`type(scope): summary`) and descriptive `type/short-kebab-description` branch names; never random or generated names.
