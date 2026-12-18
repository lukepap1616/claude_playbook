---
name: ship
description: Deploy the current branch safely, preview first, with a change summary, rollback plan and database backup. Stops for approval before anything goes live. Run only when the user asks for it by name.
---

Deploy safely. Stop and wait for my yes at each marked point.

1. Run the repo's check command (from CLAUDE.md). If it fails, stop and report.
2. Run `/code-review` on the diff since the last deploy, and `/security-review` if auth, payments, data access or secrets changed. Report correctness and security findings; fix them only with my yes.
3. Summarise what changes for users since the last deploy, in plain words, from `git log` and the diff.
4. List anything risky: database migrations, new environment variables, new paid services (price per use, worst-case month, where the spending cap is), changed auth or payment code.
5. If a migration deletes or rewrites data, confirm a restorable backup exists and say how to restore it. **Stop for my yes.**
6. Deploy to a preview or staging environment. Open it, use the changed feature as a user would, and take a screenshot.
7. Tell me the preview URL, what you checked, what you didn't, and the exact rollback step. **Stop for my yes before production.**
8. Deploy to production (bash-guard will ask; that prompt is expected), open it, and check the changed feature once more. If this is the first public launch, ask me to run `/launch-check` before this step.
9. Append to decisions.md in project memory: date, what shipped, the URL, the rollback step.
