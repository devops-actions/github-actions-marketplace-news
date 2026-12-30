---
title: mcpgawk — MCP hygiene gate
date: 2026-12-30 00:46:07 +00:00
tags:
  - gawk-dev
  - GitHub Actions
draft: false
repo: https://github.com/gawk-dev/mcpgawk
marketplace: https://github.com/marketplace/actions/mcpgawk-mcp-hygiene-gate
version: v0.1.112
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **mcpgawk** is an open-source tool that monitors and enforces policies for Model Context Protocol servers. It checks every call against approved baseline configurations and blocks changes that deviate from them, ensuring consistent behavior across your fleet. The tool runs on your machine, keeping server approvals, logs, and calls local to prevent data exfiltration. It supports agent-based approval processes and offers a free layer with a subscription-based platform for more advanced features like endpoint enforcement and real-time monitoring.
---


Version updated for **https://github.com/gawk-dev/mcpgawk** to version **v0.1.112**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpgawk-mcp-hygiene-gate) to find the latest changes.

## Action Summary

**mcpgawk** is an open-source tool that monitors and enforces policies for Model Context Protocol servers. It checks every call against approved baseline configurations and blocks changes that deviate from them, ensuring consistent behavior across your fleet. The tool runs on your machine, keeping server approvals, logs, and calls local to prevent data exfiltration. It supports agent-based approval processes and offers a free layer with a subscription-based platform for more advanced features like endpoint enforcement and real-time monitoring.

## What's Changed

No change to the VS Code extension itself; everything below is in the `mcpgawk` CLI.

**On Windows, do not run `mcpgawk login` on 0.1.111 or older.** It cannot replace the install it runs
from. On an install made with `uv tool`, `uv venv` or pipx it leaves no working mcpgawk; with pip it
fails and keeps the free build. Upgrade to 0.1.112 first, then run `mcpgawk login`. If it has already
left you without mcpgawk, install mcpgawk again, then log in.

### Fixed

- **`mcpgawk login` works on Windows.** It now replaces mcpgawk alone, not the packages it is running
  on. With `uv tool install` it finishes by itself.
- **With pip, `uv venv` or pipx on Windows, `login` stops before it changes anything** and prints the
  command to run instead. Windows cannot replace `mcpgawk.exe` while it is running.
- **When another copy of mcpgawk is running from the same install, `login` on Windows names the other
  copies to close**, and changes nothing.
- **Stored sign-ins refresh again.** With version 2.4 of the MCP library, released on 18 Dec 2026,
  sign-ins stored by an earlier version stopped refreshing. They refresh on 2.2, 2.3 and 2.4 now.
- **A running gateway carries on after you sign in again**, without a restart.
- **The panel's re-scan reads its results as UTF-8**, whatever the machine's own encoding is.

### Changed

- **A refresh token is sent only to the server your stored sign-in points to.** When nothing in the
  store says which server that is, mcpgawk asks you to sign in again and sends nothing.
- **A client secret stays with the sign-in server it was used at.** If the MCP server stops naming
  that sign-in server, mcpgawk stops, says so, and tells you how to move the client on purpose.
- **mcpgawk now asks for the MCP library below 2.5.** It takes a new minor version only after we have
  tested it.
- **`mcpgawk org managed-files --print` refuses, on Windows, an install inside one user's profile**,
  because other accounts normally cannot open it. Do not use what 0.1.111 or older printed on Windows
  from such an install: it names one user's folder for every account.
- **An out-of-date Platform build prints short numbered steps** in `mcpgawk --version`. On a plane's
  host the steps include disabling the scheduled task that starts the plane and installing from the
  wheel file.
- **The free build says when a plane's data is on the machine but the Platform build is not**, and
  how to put it back.

### Who must sign in again, once

- Sign-ins at a server that publishes no sign-in details, if last used with the MCP library 2.2 or
  2.3. A token with no stated lifetime goes on working until the server refuses it.
- Sign-ins with no record of which server issued them.
- Sign-ins whose server has since moved its sign-in or stopped publishing its details.
- Sign-ins where the client was replaced, or given a new secret, and the new sign-in was not finished.

### Known limits

- **On Windows, `uv tool upgrade` and `pipx upgrade` can put the free build back** after
  `mcpgawk login`, once a newer free version is on PyPI, and say nothing. Run `mcpgawk login` again.
  On Linux that upgrade fails and the Platform build stays.
- **The Windows refusal in `org managed-files` goes by where the install is.** It does not read
  permissions.
- **A first sign-in is refused when the server's sign-in details always answer with an error 500.**
- **`login` was tested on Windows and Linux with a stand-in licence server**, not the live one.

