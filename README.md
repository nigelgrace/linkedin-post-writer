# LinkedIn Post Writer

A Claude plugin that helps you post on LinkedIn regularly, in your own voice, towards a goal you set: finding a new role, getting known in your field or winning clients.

By Mark Gipson and Nige Grace, with Claude.

## What it does
- Brainstorms five distinct angles on a topic and recommends one.
- Writes posts in plain-text UK English with no emojis, dashes or "fancy font" formatting, and strips out common AI writing patterns.
- Never invents facts. Facts come from you or from verified sources, which are listed under the draft rather than in the post.
- Gives a posting plan: when to post, the format, hashtags and a follow-up routine.
- Makes carousels and short animations.
- Keeps an optional post log in Google Sheets and offers a LinkedIn best-practice check every 90 days.

Cadence beats perfection: you get one draft and up to two rounds of changes, then "This is good enough. Post it."

## Requirements
- Claude with plugin or skill support.
- The Google Drive, Google Docs and Google Sheets connectors. Your profile and log are stored privately in your own Drive.

## Install
In Claude Code:

```
/plugin marketplace add nigelgrace/linkedin-post-writer
/plugin install linkedin-post-writer@linkedin-post-writer
```

Or download a release zip (or build one, below) and upload it as a plugin or skill in Claude.

If you have an earlier version installed, remove it first. Both versions use the same name.

Then say: "Help me with my next LinkedIn post." The skill runs setup the first time.

## Layout
| Path | What it covers |
| --- | --- |
| `.claude-plugin/plugin.json` | Version, description, authors |
| `skills/linkedin-post-writer/SKILL.md` | Core rules, session start, brainstorm, formats, writing rules, presentation |
| `references/humanising-text.md` | Human-writing rules and "humanise my draft" |
| `references/profile-and-setup.md` | Setup, profile template, goal questions, house style, voice profile |
| `references/post-log.md` | Log set-up, statistics, show and edit the log |
| `references/best-practice-check.md` | 90-day check and process updates |
| `references/graphics-design.md` | Carousels and animations |

## Building a zip
```powershell
./build.ps1
```
This checks `plugin.json` and writes `dist/linkedin-post-writer-v<version>.zip`, with the plugin files at the root.

## Releasing a new version
1. Make the changes.
2. Bump `version` in `.claude-plugin/plugin.json` and add an entry to `CHANGELOG.md`.
3. Run `./build.ps1`, test the zip, then commit and push.

## Licence
MIT. See `LICENSE`. Third-party credits are in `NOTICE.txt` and `third-party-licenses/`.
