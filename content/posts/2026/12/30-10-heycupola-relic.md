---
title: Setup Relic
date: 2026-12-30 10:29:05 +00:00
tags:
  - heycupola
  - GitHub Actions
draft: false
repo: https://github.com/heycupola/relic
marketplace: https://github.com/marketplace/actions/setup-relic
version: v0.20.0
dependentsNumber: "14"
actionType: Composite
actionSummary: |
  Relic is an open-source end-to-end encrypted secret manager designed to help developers protect their secrets by encrypting them on their device. It automates tasks such as managing, sharing, and securing secrets in a secure manner. The action provides features like encryption, decryption, and direct platform sync, ensuring that sensitive information remains protected throughout its lifecycle.
---


Version updated for **https://github.com/heycupola/relic** to version **v0.20.0**.

- This action is used across all versions by **14** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-relic) to find the latest changes.

## Action Summary

Relic is an open-source end-to-end encrypted secret manager designed to help developers protect their secrets by encrypting them on their device. It automates tasks such as managing, sharing, and securing secrets in a secure manner. The action provides features like encryption, decryption, and direct platform sync, ensuring that sensitive information remains protected throughout its lifecycle.

## What's Changed

### Minor Changes

- 4d7a931: Two new settings for an `[[agent.commands]]` entry in `relic.toml`. `lease = "15m"` gives the command a temporary PostgreSQL role instead of the project's password, and drops it when the command ends. `output = "redacted-tail"` returns the last lines of a failed command without the values Relic knows. The approval prompt shows both. Older CLI versions refuse a policy with these fields, so update everyone in the project first. Database leases, also from the personal vault, now work on PostgreSQL 16 and later without a superuser when there is one group role to grant.
- 4d7a931: Relic now records what coding agents ask to run: the key names, the policy entry, the answer and the result, never the command or a value. `relic agent log` lists the runs, `m` opens them in the terminal app, and the dashboard shows them under Activity. The refusal of a command outside the agent policy no longer repeats the command.
- 4d7a931: `relic scan --agents` lists the `.env` and key files a coding agent could open from the current directory, without printing values or variable names. A new Claude Code plugin adds the MCP server in check mode, the Relic skill, and a hook (`relic agent guard`) that stops known reads of those files.
