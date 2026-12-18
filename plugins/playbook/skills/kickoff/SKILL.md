---
name: kickoff
description: Set up a new project or chat for the playbook - create the project memory layout (brief, status, decisions, project-playbook, glossary, findings, handoffs) and a repo CLAUDE.md. Use when a project has no memory layout yet or the user says to set up or bootstrap a project.
---

1. Make the playbook load by itself: if `lukepap1616/claude_playbook` isn't in the project's repositories, add it to the project (the owner approves the card). Its CLAUDE.md carries the full playbook into every new thread. If the project instructions don't start with the playbook stub, show the owner INSTRUCTIONS.md from that repo to paste once.
2. mindcorpus (the owner's second brain on their Mac): ask "can I see mindcorpus?" by tool search "mindcorpus lab_search" in this thread.
   - If yes, or the owner says they're at their Mac: pull the project's past decisions (3 to 6 word `lab_search`es on the project's name and topics, at most 3 calls) into brief.md and decisions.md with entry ids.
   - If no: say once that the past-decisions lookup is queued for when they're at their Mac, add it to the "for mindcorpus" list in findings.md, and carry on. Optionally mention that adding their Mac folder (usually `/Users/lukepapson/Claude Code`) under Project settings, Environment, Folders Claude can use without asking lets the project run mindcorpus threads on the Mac when it's on.
3. Check project memory. Keep anything already there; never overwrite a document, only add what's missing.
4. Interview the user one multiple-choice question at a time: what the project is and who it's for, what "done" looks like, constraints (budget, stack, deadlines), repos, and anything that needs their go-ahead beyond the base playbook.
5. Create the missing documents from the templates in this skill's folder (`templates/`): MEMORY.md (index with read order), brief.md, status.md, decisions.md, project-playbook.md, glossary.md, findings.md. Fill brief.md and project-playbook.md from the answers. Add pointers to MEMORY.md.
6. If a repo is attached and has no CLAUDE.md, propose one from `templates/repo-CLAUDE.md` with the real check commands (run them first to confirm they work). Open it as a PR; don't merge.
7. Suggest the short project-specific lines the user could paste into the end of the project instructions (the `<project_layer>` block), and stop.
