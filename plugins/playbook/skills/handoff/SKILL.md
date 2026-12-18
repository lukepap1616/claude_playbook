---
name: handoff
description: Save a thread's state so a fresh thread can pick up - handoff note, status board line, decisions, project lessons, pushed branch, and a starter prompt. Use when a thread finishes or stops, the work changes direction, context is long, or the user says they're stopping.
---

1. Write `handoffs/<task>.md` in project memory from the handoff template: goal, done (with evidence), not verified, the single next step with "done when", open questions, branch/PR/file links, decision ids. Replace the old note for this task.
2. Update your own line on `status.md`.
3. Append any decision to `decisions.md` (new entry; mark what it supersedes).
4. Add lasting lessons about this project to `project-playbook.md` (edit an existing line if one covers it). Add anything that would help other projects to `findings.md` marked [promote?].
5. Propose up to 3 items for mindcorpus (a decision with its reason, a rule the user stated, an outcome) in their exact words. Save them only on their yes, from a thread on their Mac; if this thread can't reach mindcorpus, add them to the "for mindcorpus" list in findings.md.
6. Run `git status`, commit work in progress on the branch (never main) with a message a stranger could follow, and push it.
7. Reply with two lines on what's next, then a one-paragraph starter prompt in a code block for the next thread: the goal, the handoff note to read, and the check that proves it's done.
