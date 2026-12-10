# Development policy

Quality, correctness, security and maintainability are mandatory. Prefer efficient resource use over speed. Reuse existing code and mature libraries; avoid redundant exploration, implementation and reviews.

- Inspect existing work and relevant contracts before changing code. Preserve uncommitted work.
- Plan only as much as needed; execute bounded, dependency-ordered batches.
- Delegate only when useful. Default to one worker; never exceed two active workers without explicit user approval. No nested delegation. Maximum-resource mode requires explicit approval.
- Give workers focused scope, relevant paths, acceptance criteria and ownership. Request concise results, not transcripts.
- Run targeted tests first and comprehensive verification at integration milestones. Never claim unrun checks passed.
- Record meaningful progress, decisions, blockers and next steps in docs/PROGRESS.md and docs/DECISIONS.md. Keep documentation concise.
- Compact context only when necessary and supported; preserve critical state first. Never compact on a fixed schedule.
- Stop after a meaningful batch for a usage checkpoint unless the user authorizes continued batches. Never invent remaining quota.
- Do not push, deploy, or perform destructive operations without authorization.
