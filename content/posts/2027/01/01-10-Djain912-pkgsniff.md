---
title: pkgsniff
date: 2027-01-01 10:20:34 +00:00
tags:
  - Djain912
  - GitHub Actions
draft: false
repo: https://github.com/Djain912/pkgsniff
marketplace: https://github.com/marketplace/actions/pkgsniff
version: v0.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  pkgsniff checks packages before they are installed to prevent malfeasance such as typosquatting and malicious code injections. It supports various package managers like npm, pip, and Maven, with 23 customizable checks to ensure the integrity of the software being installed.
---


Version updated for **https://github.com/Djain912/pkgsniff** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pkgsniff) to find the latest changes.

## Action Summary

pkgsniff checks packages before they are installed to prevent malfeasance such as typosquatting and malicious code injections. It supports various package managers like npm, pip, and Maven, with 23 customizable checks to ensure the integrity of the software being installed.

## What's Changed


### Added

- Go modules: `pkgsniff go get <module>` and `pkgsniff go install <pkg>@<version>` check the modules on proxy.golang.org, then run go with the exact versions checked; `pkgsniff go run <pkg>@<version>` checks, then runs it; `pkgsniff go check` checks only. The checks: existence (a module the proxy refuses to serve, as it does for removed malware, is blocked), age from the GitHub repository's creation date, lookalikes of about 520 popular modules (another owner or host with the same repository name), retracted versions, `// Deprecated:` comments, the cooldown, and OSV.dev. The agent hooks catch `go get`, `go install`, `go run` and edits to `go.mod` and `go.work` (also through `go mod edit`), and stop the agent from setting `GOPROXY`, `GOPRIVATE`, `GONOSUMDB` or `GOSUMDB` (also with `go env -w`) or rewriting Go's settings files. `pkgsniff audit` reads `go.sum`; `pkgsniff ci` and the GitHub Action check what a change adds to `go.mod` and `go.sum`. Modules matching `GOPRIVATE` or `GONOSUMDB` are left alone and never sent to OSV.dev.
- Behind a company proxy, pkgsniff's requests go through `HTTPS_PROXY` or `HTTP_PROXY`, except to the hosts `NO_PROXY` lists (Node.js 22.21+ or 24.5+). Before, it connected directly, so every package was blocked as unreachable. A proxy that inspects HTTPS also needs Node's `NODE_EXTRA_CA_CERTS` or `NODE_USE_SYSTEM_CA=1`.
- A new check, `hook-hidden-text` (on): the agent hooks block an edit that adds characters people can't see (zero-width characters, Unicode tag characters, bidirectional controls, variation selectors that hide bytes) to an agent's instruction files (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, Cursor and Windsurf rules, Copilot instructions, `SKILL.md`), and `pkgsniff ci` blocks a change that adds them. AI agents read that text and people don't: the TrapDoor packages (May 2026) planted instruction files hidden this way. Emoji, flags, right-to-left text and the scripts that need joiners pass.
- `pkgsniff mcp check` checks the MCP servers, hook commands and OpenCode plugins the AI agents on this machine start: the current folder's configs and the user's (Claude Code, Claude Desktop, Cursor, VS Code, Windsurf, Codex, Gemini CLI, Copilot CLI, Cline, OpenCode, Zed). Each package gets the checks the hook gives one an agent adds, and must name an exact version; the report shows the config to write. The hook only sees servers added from now on, so ones set up before it, or by hand, were never checked, and one with no exact version runs whatever release is newest at every start.
- `pkgsniff ci` (and the GitHub Action) checks the MCP servers, hook commands and OpenCode plugins a change adds to an agent's config (`.mcp.json`, `.cursor/mcp.json`, `.vscode/mcp.json`, `claude_desktop_config.json`, `.claude/settings.json` and the other files the hook reads), as the hook checks an agent's edit: the package each starts gets the project's checks at its exact version, a launch with no exact version or one that starts a git or URL source is blocked, and the line is marked. A cloned repository's or a pull request's MCP servers were checked only when an agent edited them. It follows `hook-extensions`.

### Security

- The agent hooks block a shell command that writes a package manifest or build file (`echo x >> requirements.txt`, `sed -i ... package.json`, `cat > Cargo.toml`, `cp`, `mv`, `tee`, `curl -o`, `Set-Content`, a `node -e`, `python -c`, `ruby -e` or heredoc script that writes it, `bash -c`, `npm pkg set dependencies.x=1`), whose added dependencies went unchecked and were then installed by a restore such as `pip install -r requirements.txt`. The agent is told to use the Edit or Write tool, which pkgsniff checks. The hook works out which file each command writes, so commands that only read a manifest (`jq . package.json > out.json`, `cp package.json dist/`) pass, and so do `pip freeze > requirements.txt` and `uv export`. It follows `hook-manifest-edits`.
- They block uninstalling pkgsniff with npm, pnpm, yarn or bun, after which the hook `pkgsniff init` sets up fails and the agent's commands run unchecked.
- `--strict` blocks a package when OSV.dev can't be asked about known malware, instead of letting the other checks decide.
- The agent hooks block an install fed by `xargs` (`cat list | xargs pip install`, `xargs -I {} npx {}`): the packages came from its input, which pkgsniff never saw. Before, `xargs` was dropped and the bare `pip install` passed as a restore.

### Fixed

- A shell write to an MCP config is judged per command, so `cp .env.example .env && cat .mcp.json` is no longer blocked.


