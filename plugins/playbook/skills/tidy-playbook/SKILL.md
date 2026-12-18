---
name: tidy-playbook
description: Monthly upkeep of the shared playbook - collect merged or reported findings, propose where each belongs, update the playbook files after the owner's OK, bump the version, archive. Run only when the user asks for it by name, in the Playbook project.
---

1. Gather findings: LEARNINGS.md in the playbook repo (merged entries), plus any "Playbook finding:" entries the user pastes in.
2. For each, decide: drop (generic, one-off, or already covered), edit an existing line, or add a line. Add only what's non-obvious, recurring and actionable. Prefer editing to adding; keep PLAYBOOK.md under about 12,000 characters.
3. Show the user the proposed changes as a short list (finding, change, which file). **Stop for their yes.**
4. Apply them on a branch of the playbook repo (`lukepap1616/claude_playbook`): bump the version in PLAYBOOK.md and in `plugins/playbook/.claude-plugin/plugin.json` (patch for wording, minor for new rules, major for changed precedence or safety), add a changelog line, copy PLAYBOOK.md over `plugins/playbook/skills/playbook-base/PLAYBOOK.md` so the skill matches, and move the handled findings to the Archive section of LEARNINGS.md. Open a PR; never merge it yourself.
5. Always bump plugin.json when anything under `plugins/` changes: claude.ai only pulls a plugin update when that version changes. Tell the user that once they merge the PR, their account picks up the plugin by itself (or via "Check for updates" on the marketplace in Customize, Plugins), and that a changed PLAYBOOK.md still has to be pasted into each project's instructions.
