---
name: kickoff
description: Set up a new project or chat for the playbook - create the project memory layout (brief, status, decisions, project-playbook, glossary, findings, handoffs) and a repo CLAUDE.md. Use when a project has no memory layout yet or the user says to set up or bootstrap a project.
---

1. Check project memory. Keep anything already there; never overwrite a document, only add what's missing.
2. Interview the user one multiple-choice question at a time: what the project is and who it's for, what "done" looks like, constraints (budget, stack, deadlines), repos, and anything that needs their go-ahead beyond the base playbook.
3. Create the missing documents from the templates in this skill's folder (`templates/`): MEMORY.md (index with read order), brief.md, status.md, decisions.md, project-playbook.md, glossary.md, findings.md. Fill brief.md and project-playbook.md from the answers. Add pointers to MEMORY.md.
4. If a repo is attached and has no CLAUDE.md, propose one from `templates/repo-CLAUDE.md` with the real check commands (run them first to confirm they work). Open it as a PR; don't merge.
5. Suggest the short project-specific lines the user could paste into the end of the project instructions (the `<project_layer>` block), and stop.
