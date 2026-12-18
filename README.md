# Playbook

Luke's playbook for Claude: one portable instruction text plus a plugin of skills and safety hooks.
This repository is also a Claude plugin marketplace, so claude.ai installs the plugin straight from here
and picks up new versions without re-uploading a zip.

## What's here
| Path | What it is |
|---|---|
| `PLAYBOOK.md` | The portable base plus the `<project_layer>` block. Paste it into a project's instructions. |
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

## How updates reach you
- Changes come in as pull requests. You review and merge; nothing changes for you until you do.
- claude.ai only pulls a new plugin version when `version` in `plugins/playbook/.claude-plugin/plugin.json` goes up, so every change under `plugins/` bumps it.
- With **Sync automatically** on, the new version arrives by itself. Otherwise open the marketplace and select **Check for updates**.
- `PLAYBOOK.md` is not part of the plugin. When it changes, paste the new text into each project's instructions (it only reaches new threads).

## Versions
- 7.0.1 (2026-12-18): moved into this repo as a marketplace; tidy-playbook now works by PR and bumps the plugin version.
- 7.0.0 (2026-12-18): Playbook v7.
