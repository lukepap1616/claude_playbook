---
name: kickoff
description: Set up a new project or chat for the playbook - create the project memory layout (brief, status, decisions, project-playbook, glossary, findings, handoffs) and a repo CLAUDE.md. Use when a project has no memory layout yet or the user says to set up or bootstrap a project.
---

1. Make the playbook load by itself: if `lukepap1616/claude_playbook` isn't in the project's repositories, add it to the project (the owner approves the card). Its CLAUDE.md carries the full playbook into every new thread. If the project instructions don't start with the playbook stub, show the owner INSTRUCTIONS.md from that repo to paste once.
2. Connect the project to the owner's MacBook, so mindcorpus (their second brain, which runs on the Mac) is reachable:
   - Answer "can I see mindcorpus?" first: tool search "mindcorpus lab_search" in this thread. Report yes or no.
   - Ask them to open Project settings, Environment, and add their Mac folder (usually `/Users/lukepapson/Claude Code`) to "Folders Claude can use without asking". Only they can change project settings.
   - Ask them to check, once per Mac, that the Claude desktop app's Remote Control dropdown is set to "Continue and start new sessions", that the same folder is in its Folders list, and that the app stays open while they work.
   - Test it: start a thread on the Mac in that folder whose only job is a read-only mindcorpus call (`lab_status`, runs "anthropic", show false) that reports the item count. If it works, also pull the project's past decisions from mindcorpus in the same thread (3 to 6 word `lab_search`es on the project's name and topics, at most 3 calls) and put a few lines plus entry ids into brief.md and decisions.md. If it fails, tell them which step to fix and carry on with the rest of kickoff.
   - Write the folder into project-playbook.md under "How to check work" and suggest they add it to the `<project_layer>` line "Mac folder for mindcorpus threads".
3. Check project memory. Keep anything already there; never overwrite a document, only add what's missing.
4. Interview the user one multiple-choice question at a time: what the project is and who it's for, what "done" looks like, constraints (budget, stack, deadlines), repos, and anything that needs their go-ahead beyond the base playbook.
5. Create the missing documents from the templates in this skill's folder (`templates/`): MEMORY.md (index with read order), brief.md, status.md, decisions.md, project-playbook.md, glossary.md, findings.md. Fill brief.md and project-playbook.md from the answers. Add pointers to MEMORY.md.
6. If a repo is attached and has no CLAUDE.md, propose one from `templates/repo-CLAUDE.md` with the real check commands (run them first to confirm they work). Open it as a PR; don't merge.
7. Suggest the short project-specific lines the user could paste into the end of the project instructions (the `<project_layer>` block), and stop.
