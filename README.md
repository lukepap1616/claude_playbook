# Playbook

Luke's playbook for Claude: one portable instruction text plus a plugin of skills and safety hooks.
This repository is also a Claude plugin marketplace, so claude.ai installs the plugin straight from here
and picks up new versions without re-uploading a zip.

## What's here
| Path | What it is |
|---|---|
| `INSTRUCTIONS.md` | The short stub you paste once into each project's instructions. It rarely changes. |
| `PLAYBOOK.md` | The full playbook. It reaches projects by itself (see below); paste it only into a single chat outside Projects. |
| `CLAUDE.md` | Loads PLAYBOOK.md into every thread of a project that has this repo attached. |
| `plugins/playbook/` | The plugin: skills (kickoff, handoff, spec, verify, ship, launch-check, explain, cost-check, backup, tidy-playbook) and safety hooks. |
| `.claude-plugin/marketplace.json` | Tells claude.ai this repo is a marketplace named `luke-playbook` holding the `playbook` plugin. |
| `LEARNINGS.md` | The findings log. Threads add lessons by pull request; `tidy-playbook` folds them in monthly. |
| `repo-layer/CLAUDE.md` | Template for a repo's own CLAUDE.md (code facts only). |

## Connect it to your claude.ai account (once)
1. If you uploaded `playbook-plugin.zip` earlier, remove that copy first in Customize, Plugins, so you don't have two plugins called `playbook`.
2. Go to claude.ai/customize, open **Plugins**, select **Add**, then **Add marketplace**.
3. Choose **Add from a repository** and enter `lukepap1616/claude_playbook`.
4. Open the new marketplace and turn on **Sync automatically**.
5. Find the `playbook` plugin there and select **Add** (turn it on).

## Set up a project (once per project, then nothing to re-paste)
1. Paste `INSTRUCTIONS.md` into Project settings, General, Project instructions, and fill in its `<project_layer>` lines.
2. Say "run kickoff". It adds this repo to the project (approve the card), connects the project to your Mac for mindcorpus, and sets up project memory.
That's it. When the playbook changes, you merge the pull request here and every project gets it in new threads: through this repo's `CLAUDE.md` (attached repos' CLAUDE.md files load into every cloud thread) and through the `playbook-base` skill in the plugin (synced to your account). You only re-paste if `INSTRUCTIONS.md` itself changes, which should be rare; its version number is at the top.

What can't be automatic: adding this repo and the Mac folder to each project's settings (kickoff asks you to approve them once), and threads that are already running, which keep the version they started with.

## Connect every project to your MacBook (for mindcorpus)
mindcorpus runs on your Mac, and project threads run on cloud machines, so a project only sees it through a thread running on your Mac. Set this up once per Mac, then once per project:
- **Once per Mac:** in the Claude desktop app, Settings, Claude Code, Remote Control: turn it on, set the dropdown to **Continue and start new sessions**, and add the folder `/Users/lukepapson/Claude Code` under Folders. Keep the app open while you work. In Terminal, `claude mcp list` should show the mindcorpus servers (that's what a Mac thread loads).
- **Once per project:** Project settings, Environment, add `/Users/lukepapson/Claude Code` to **Folders Claude can use without asking**. Then say "run kickoff": it tests the link with a read-only mindcorpus call and pulls the project's past decisions.
- Optional. You can also just do mindcorpus work from your Mac at home: when a task needs mindcorpus and a thread can't reach it, it says so once ("This needs mindcorpus: do it from your Mac, or I'll queue it"), queues the lookup in project memory and keeps working. When you're at your Mac, say so and it works through the queue.
- There's no account-wide switch that links every new project to your Mac; the per-project folder setting above is the closest thing, and it takes a few seconds.

## How updates reach you
- Changes come in as pull requests. You review and merge; nothing changes for you until you do.
- claude.ai only pulls a new plugin version when `version` in `plugins/playbook/.claude-plugin/plugin.json` goes up, so every change under `plugins/` bumps it.
- With **Sync automatically** on, the new version arrives by itself. Otherwise open the marketplace and select **Check for updates**.
- `PLAYBOOK.md` updates reach projects by themselves (this repo's CLAUDE.md and the playbook-base skill). Only `INSTRUCTIONS.md` changes need a re-paste.

## Versions
- 7.3.0 (2026-12-18): mindcorpus is for when you're at your Mac. Threads say once per task when it's needed ("This needs mindcorpus: do it from your Mac, or I'll queue it"), queue the lookup in project memory and keep working; no more repeated "not reachable" lines. Instructions stub is now version 2.
- 7.2.0 (2026-12-18): no more re-pasting. Projects get a short stable stub (INSTRUCTIONS.md); the full playbook loads by itself from this repo's CLAUDE.md and the new playbook-base skill; kickoff attaches this repo.
- 7.1.0 (2026-12-18): mindcorpus is used on every task (checked before planning, saved back at the end with your yes, status stated in every thread's first reply); mindcorpus work goes to threads on your Mac; kickoff starts by connecting the project to your MacBook and testing mindcorpus; new project-layer line for the Mac folder.
- 7.0.1 (2026-12-18): moved into this repo as a marketplace; tidy-playbook now works by PR and bumps the plugin version.
- 7.0.0 (2026-12-18): Playbook v7.
