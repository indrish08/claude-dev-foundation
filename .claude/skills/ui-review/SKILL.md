---
name: ui-review
description: "Use at the end of every batch that changes UI, before committing: screenshot the changed screens and check them against docs/DESIGN-SYSTEM.md."
---
1. Delegate to one sonnet-worker with this brief: the screens changed in this batch, docs/DESIGN-SYSTEM.md, and any reference images.
2. The worker captures screenshots of each changed screen with Playwright (or the project's browser tool): 375px and 1440px wide, light and dark theme, and the empty and filled states. Save them outside the repository (temporary folder) unless the plan asks for them.
3. The worker checks each screenshot against docs/DESIGN-SYSTEM.md: tokens and spacing used consistently, text not clipped or wrapping badly, nothing overflowing, alignment, visible focus, contrast, all screen states present, and the direction in DESIGN-SYSTEM.md.
4. The worker returns a short list of findings, each with screen, size, theme, problem and suggested fix, rated high, medium or low. No transcript.
5. Fix high and medium findings within the batch's fix rounds; record low findings in docs/PROGRESS.md under Known issues.
6. If a browser cannot run in this environment, record the review as a blocker in docs/PROGRESS.md; never mark it as done.
7. If docs/DESIGN-SYSTEM.md does not exist (Lite), skip the token and direction checks and do the rest.
