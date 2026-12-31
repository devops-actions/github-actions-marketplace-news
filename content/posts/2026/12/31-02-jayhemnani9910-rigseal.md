---
title: rigseal check
date: 2026-12-31 02:58:48 +00:00
tags:
  - jayhemnani9910
  - GitHub Actions
draft: false
repo: https://github.com/jayhemnani9910/rigseal
marketplace: https://github.com/marketplace/actions/rigseal-check
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:**
  
  Rigseal is an AI agent setup lockfile that helps manage and secure the configuration of agents by tracking changes, blocking unauthorized MCP server updates, and enforcing approval processes. It ensures that agents remain in a known state without relying on external dependencies or manual intervention, providing a robust mechanism for maintaining consistency across development environments.
---


Version updated for **https://github.com/jayhemnani9910/rigseal** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rigseal-check) to find the latest changes.

## Action Summary

**Summary:**

Rigseal is an AI agent setup lockfile that helps manage and secure the configuration of agents by tracking changes, blocking unauthorized MCP server updates, and enforcing approval processes. It ensures that agents remain in a known state without relying on external dependencies or manual intervention, providing a robust mechanism for maintaining consistency across development environments.

## What's Changed

**Upgrade everyone on a team and the Action's tag together.** 0.2.0 reports the new lock entries as changed. After upgrading, run `rigseal setup` once (in Codex, trust the changed hook again in `/hooks`), then `rigseal approve`, and commit `rigseal.lock`.

New
- Gemini CLI, Copilot CLI and VS Code: config is read, and `rigseal setup` adds a hook that denies calls to a changed MCP server
- Devin (once Windsurf): servers, hooks, skills, rules and workflows are tracked, without a gate
- Local scripts that servers, hooks and helpers name are locked: editing one is drift
- A repo's own `rigseal.lock` counts only after you approve it on your machine. A teammate's signature doesn't replace that
- A server that is in no config file gives a warning, or is denied with one setting (`unknown_servers`)
- `setup` no longer stops for every agent when one settings file has an odd shape

Better
- Theme, model and similar settings are no longer drift; settings are compared key by key
- `diff` and `approve` show what a server runs, before and after
- One agent's broken config no longer stops the others
- The check before a call stops after 20 seconds and denies

Fixed
- Many places where a changed server, hook or script got through or was not shown, and false alarms. All of them are in CHANGELOG.md

Not tried in a live session: the Codex, Gemini CLI, Copilot CLI and VS Code gates follow the documentation and source. Windows was played on Linux.

Everything: [CHANGELOG.md](https://github.com/jayhemnani9910/rigseal/blob/v0.3.0/CHANGELOG.md)

