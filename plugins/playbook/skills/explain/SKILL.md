---
name: explain
description: Plain-language walkthrough of what changed in the code and why, for a non-engineer. Run only when the user asks for it by name.
argument-hint: "[commit, branch or file; default: changes since main]"
---

Explain `$ARGUMENTS` (or `git diff main...HEAD` if empty) to someone who doesn't read code.

1. Read the actual diff and files first.
2. In under 15 lines: what a user will notice, what changed behind the scenes (named by what it does, not file names), what could break, and how we'd notice.
3. Define every technical term you use in a few words. No code blocks unless I ask.
