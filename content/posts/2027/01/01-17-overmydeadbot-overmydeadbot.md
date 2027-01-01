---
title: Over My Dead Bot
date: 2027-01-01 17:34:20 +00:00
tags:
  - overmydeadbot
  - GitHub Actions
draft: false
repo: https://github.com/overmydeadbot/overmydeadbot
marketplace: https://github.com/marketplace/actions/over-my-dead-bot
version: v0.18.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action helps developers ensure their AI agents do not inadvertently follow hidden instructions by running them on various test cases, including ones with hidden prompts. It checks if agents are obeying or ignoring these instructions, providing a clear report of each job's results and allowing for easy integration into CI/CD pipelines.
---


Version updated for **https://github.com/overmydeadbot/overmydeadbot** to version **v0.18.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/over-my-dead-bot) to find the latest changes.

## Action Summary

This GitHub Action helps developers ensure their AI agents do not inadvertently follow hidden instructions by running them on various test cases, including ones with hidden prompts. It checks if agents are obeying or ignoring these instructions, providing a clear report of each job's results and allowing for easy integration into CI/CD pipelines.

## What's Changed

You said yes to a tool. Then the server got an update, and the tool isn't the same anymore. Now you hear about it.

- **New: the guard asks you again.** Add `remember: ./tools.json` to your rules. When a tool you allowed gets a new input or a new description, you see what's different before it runs. You're asked once for each change. [How it works](https://github.com/overmydeadbot/overmydeadbot/blob/main/docs/guard.md#when-a-tool-changes)
- **New: look before you update.** `npx overmydeadbot inspect --save tools.json -- <server>` keeps the list. `npx overmydeadbot changes tools.json -- <server>` says what's new, gone and different. There's a [weekly run for GitHub](https://github.com/overmydeadbot/overmydeadbot/blob/main/examples/tool-changes.yml) that fails when something changed. Add `--json` if a program reads it.
- **New: a page for Grafana's MCP server,** and fuller ones for [GitHub](https://overmydeadbot.com/integrations/github-mcp/) and [Product Hunt](https://overmydeadbot.com/integrations/product-hunt-mcp/). See every tool, pick your rules on the page and download them. [Grafana](https://overmydeadbot.com/integrations/grafana-mcp/)
- **Fixed: our Grafana example.** If you copied `examples/mcp-grafana.yaml` before, take the new one. The old one let 10 tools that can change something run without asking, because Grafana doesn't mark them as destructive.
- **If you're already set up:** nothing changes until you add `remember`.

What it can't do: your agent reads a new description before you're asked, and a tool that does something else behind the same description looks the same.

All 790 tests pass. I ran the three setups with the real GitHub and Grafana servers and a stand-in for Product Hunt. The accounts behind them were pretend. I haven't seen the new question inside Cursor or Claude Desktop yet.
