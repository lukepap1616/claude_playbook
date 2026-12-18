---
name: backup
description: Confirm the project's database has a working, restorable backup and do a restore drill into a dev database. Run only when the user asks for it by name.
---

1. Find the database and host from CLAUDE.md and .env.example. Report whether automatic backups or point-in-time recovery are on, how far back they go, and how you know (dashboard screenshot from me, CLI output, or docs).
2. Propose a restore drill into a dev or scratch database only, never production. **Stop for my yes.**
3. Run it, then count rows in the main tables in both and report the difference.
4. Write the restore steps and the date of this drill into project memory (or docs/runbook.md if it exists).
