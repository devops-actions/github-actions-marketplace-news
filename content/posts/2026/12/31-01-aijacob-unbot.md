---
title: unbot AI writing lint
date: 2026-12-31 01:26:53 +00:00
tags:
  - aijacob
  - GitHub Actions
draft: false
repo: https://github.com/aijacob/unbot
marketplace: https://github.com/marketplace/actions/unbot-ai-writing-lint
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  unbot is a tool that audits and corrects text to ensure it sounds natural and human-like, helping to identify and fix patterns associated with generated content. It can be used as an Agent Skill for Claude Code, Codex, Cursor, Gemini CLI, Copilot, claude.ai, and other agents, as a CLI for auditing, fixing, and generating human-readable content, or as a GitHub Action to flag and correct text in pull requests.
---


Version updated for **https://github.com/aijacob/unbot** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/unbot-ai-writing-lint) to find the latest changes.

## Action Summary

unbot is a tool that audits and corrects text to ensure it sounds natural and human-like, helping to identify and fix patterns associated with generated content. It can be used as an Agent Skill for Claude Code, Codex, Cursor, Gemini CLI, Copilot, claude.ai, and other agents, as a CLI for auditing, fixing, and generating human-readable content, or as a GitHub Action to flag and correct text in pull requests.

## What's Changed

unbot 1.2 gave an A to 59% of raw texts from 2026 models, because those models rarely use the stock phrases it looked for. This release checks how the prose is written as well, and changes how the skill rewrites.

**New**

- `unbot style` says whether a text reads the way assistants write, even with no stock phrase in it, and lists the habits behind the reading. `audit` shows it too. On texts it hadn't seen, it flagged 77% of those by 2026 models and 3% of those by people.
- The skill rebuilds AI drafts from notes, and makes only small edits to text a person wrote.
- `unbot notes` pulls the facts, limits and repeats out of a draft without its wording.
- `verify` shows style before and after, and how much of the draft's phrasing is left.
- `--fail-style` for `audit`, and `fail-style` and `assistant-files` for the Action.
- Four new rules for 2026 phrasing (64 in all): `PHR015`, `PHR016`, `PHR017` and `STR012`.

**Changed**

- A file that scores A or B but reads like an assistant no longer gets the verdict "Reads human". Scores are calculated as before, but the new rules can lower a file that uses those phrases.

**Fixed**

- `verify` counted "I’m" with a curly apostrophe as a dropped name, and failed when "Carle's" became "Carle".

**What it can't do**

- Style needs at least 100 words of English prose, and it gets some people wrong. On a second set, where people and models wrote on the same subjects, it flagged 66% of the AI texts and 7% of the human ones, rising to 11% for academic writing. Flask's README is flagged too. Don't use it to accuse anyone.
- In a test on five drafts, two open detectors flagged 4 after the old method and 1 after the new one. That's a small test, and ZeroGPT, GPTZero and Pangram weren't part of it.

**Upgrade**

- Action: `uses: aijacob/unbot@v1.3.0`
- Plugin: `claude plugin marketplace update unbot`
- claude.ai: upload `unbot.skill` from this release
- If you installed the guard rules, run `unbot guard --write` again

Full notes in [CHANGELOG.md](https://github.com/aijacob/unbot/blob/main/CHANGELOG.md).
