---
title: mcp-proof
date: 2026-12-30 00:22:37 +00:00
tags:
  - voyageurworks
  - GitHub Actions
draft: false
repo: https://github.com/voyageurworks/mcp-proof
marketplace: https://github.com/marketplace/actions/mcp-proof
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mcp-proof is a GitHub Action that automates the process of proving that an MCP (Multi-Client Protocol) server starts in real clients by running it in throwaway home folders and recording detailed logs. It checks various client configurations, system requirements, and verifies successful handshakes to provide evidence of server startup. The action helps in understanding why a server might not start correctly in different client environments, providing verifiable claims and data for documentation.
---


Version updated for **https://github.com/voyageurworks/mcp-proof** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-proof) to find the latest changes.

## Action Summary

mcp-proof is a GitHub Action that automates the process of proving that an MCP (Multi-Client Protocol) server starts in real clients by running it in throwaway home folders and recording detailed logs. It checks various client configurations, system requirements, and verifies successful handshakes to provide evidence of server startup. The action helps in understanding why a server might not start correctly in different client environments, providing verifiable claims and data for documentation.

## What's Changed

**Read this before you update: a script that passed with 0.1.7 can fail with 0.2.0.** `mcp-proof run` without `--client` now also tests Grok Build when it is installed, and the exit code is 1 when any client that ran does not verify. To test only what 0.1.7 tested: `--client claude-code --client standin`. The GitHub Action runs the newest 0.x by default; set its `version` input to `0.1.7` to stay on the old one.

**Security and privacy fixes** (these affect 0.1.7 and earlier)
- Windows: a `claude.cmd`, `npx.cmd` or `cmd.exe` in the current folder was started instead of the real one. No longer. A server in the current folder now needs `.\server.cmd`.
- Windows: `%NAME%` in an argument now reaches the server as text; before, a value with a quote and an `&` could run a second command.
- `compat.json` could keep secrets and your user name from the server's command line. They are now replaced. **If you published a `compat.json` made by an older version, look at its `server.args`.** No rule finds every secret; the README says what is and is not replaced.

**New**
- A second real client: Grok Build (`--client grok-build`).
- `mcp-proof tools --save` and `--compare`: see what an update changed in what a server tells the model.
- `run --show-stderr`: the last lines a failing server wrote, cleaned.
- `npx` servers start much faster on a second run.

The full list is in [CHANGELOG.md](https://github.com/voyageurworks/mcp-proof/blob/v0.2.0/CHANGELOG.md).

Checked on commit 62e6356 (same files as this release): CI on Ubuntu and Windows (Node 22 and 24), Claude Code on both, and macOS on Intel (Node 22). macOS on Apple silicon was not run on this commit, because GitHub had no Mac free; it last passed on 143dab0 (2026-12-29), before the final fixes. Grok Build was run on Windows only.

