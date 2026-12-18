---
name: spec
description: Interview the user with multiple-choice questions and write SPEC.md with acceptance criteria before building a new feature or product. Use when the user wants something built but the details are vague.
argument-hint: "[feature]"
---

Write a spec for `$ARGUMENTS`.

1. First ask who wants this and why. If nobody has asked for it, add it to IDEAS.md and stop.
2. Interview me one question at a time, multiple choice where you can, until you could build it without guessing: who uses it, the main flow step by step, what's out of scope, data it stores, paid services it needs (price, worst-case month).
3. Write SPEC.md: one-sentence goal, user flow, out of scope, and acceptance criteria I can check myself in the browser (each one a thing I do and what I should see).
4. Save it in the repo (or project files if there is no repo), link it from brief.md in project memory, then suggest a fresh thread to build it.
