---
title: MCP Master Tester
date: 2026-12-06 22:41:02 +00:00
tags:
  - simplymanas
  - GitHub Actions
draft: false
repo: https://github.com/simplymanas/mcp-master-tester
marketplace: https://github.com/marketplace/actions/mcp-master-tester
version: v1.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action allows you to test any MCP (Model Context Protocol) server in a local web UI, automate linting and smoke testing, check for breaking changes, evaluate tool selection, and validate registry entries. It supports various transports including stdio, Streamable HTTP, and SSE, and provides features like recording real sessions and checking the 2026-07-28 rules.
---


Version updated for **https://github.com/simplymanas/mcp-master-tester** to version **v1.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-master-tester) to find the latest changes.

## Action Summary

This GitHub Action allows you to test any MCP (Model Context Protocol) server in a local web UI, automate linting and smoke testing, check for breaking changes, evaluate tool selection, and validate registry entries. It supports various transports including stdio, Streamable HTTP, and SSE, and provides features like recording real sessions and checking the 2026-07-28 rules.

## What's Changed


### Added

- **`lint --format prompt`: the findings as a prompt for a coding agent.** It groups the findings by tool, errors first, shows each tool's definition as the server sent it so the agent can find the code that builds it, asks it not to rename tools, and ends with the lint command that checks again, with the same options. Header values and environment variables are left out of that command, because they often hold tokens. Info findings are included with `--show-info`. The definitions are marked as data to fix, not instructions to follow, and every invisible or control character in them is written as a `\u` escape, so a hidden message can't reach the agent unseen. The web UI's Lint tab has the same prompt on a **Copy as fix prompt** button, with all findings, including those from calls made in the page. See "Hand the findings to a coding agent" in the README.
- **Text aimed at the model.** Lint now reads every string in a tool definition (name, title, description, annotation title, and the descriptions, titles, enum values, defaults, examples and property names of the input and output schemas) for what a person reviewing it wouldn't see, or wouldn't expect a tool to say. Invisible Unicode tag characters that spell out a message are an error, and the finding quotes what they say. Bidirectional controls, zero-width characters, runs of variation selectors, control characters such as terminal escape codes, "ignore previous instructions", "don't tell the user", `<IMPORTANT>`-style tags, rules for other tools, HTML comments and mentions of SSH keys or cloud credentials files are warnings, and a long encoded string is info. Tool results get the same checks except control characters and the last four: `smoke` warns about a result that carries such text, and in the web UI the result gets a badge and the lint report a warning. Quoted text leaves invisible characters out. The checks are plain text patterns, kept narrow so false alarms stay rare: none of the 335 tools in the survey's 28 servers trips one. The ordinary uses of these characters (flag and family emoji, joiners in Persian and Hindi, a leading byte order mark) don't count.

- **`record` and `stats`: how a real session used the tools.** `record` sits between a client such as Claude Code, Cursor or Claude Desktop and a stdio server: put `npx -y mcp-master-tester record --` in front of the server's command in the client's config. Every message passes through unchanged, and each is saved to a new file in `~/.mcp-master-tester/recordings/` (or `--out`), readable by you only, with secret-looking argument values masked. With `--out`, sessions are added to one file and `stats` counts them. A recording is read as untrusted input, by `stats` and the web UI alike. `stats <file>` then shows calls, failures, median and 95th-percentile time and result tokens per tool, what the definitions cost on every request, the tools never called, and lines a server printed to stdout that weren't JSON-RPC; `--format json` for scripts. Nothing is sent anywhere. See "Record a real session" in the README.
- **Session stats in the web UI.** A new **Stats** tab shows how the session used the tools, from the traffic the protocol log already sees: calls, failures and request-to-response time per tool (median and 95th percentile), the tokens each tool's results add to the context (on average and at most) next to what the tool definitions cost on every request, the tools never called and what their definitions cost, and every request by method. On 2026-07-28 connections, a round where the server asks for input first is counted apart from the finished call. The tab's count is the number of tool calls, red when one failed. Nothing is stored or sent anywhere; **Reset** starts counting again. **Open a recording** shows a file from `record` the same way, read in the browser only.

### Changed

- **One runtime dependency instead of two.** The web UI's server now uses Node's own `http` module instead of Express, so installing MCP Master Tester adds 14 packages instead of 79 and takes 18 MB instead of 22 MB (1.14.0, measured the same way). Supply-chain scanners such as Socket flagged most of their alerts on Express's dependency tree (small, finished packages with no recent release, a dynamic `new Function` in `depd`, a minified copy in `ipaddr.js`); those packages are gone. The page and the API behave as before: the same Host and Origin checks and Content-Security-Policy, and only the files in `public/` are served, looked up by name in a fixed list, so a crafted path can't reach any other file. A request body that isn't valid JSON, isn't a JSON object, or is over 10 MB now gets a JSON error (400 or 413) instead of an HTML page.
- **The command line drops control characters from what it prints**, except its own colours. Tool names, server messages and a server's stderr were printed as sent, so a server could clear the screen, rewrite a line or set the window title in your terminal or CI log. JSON output was never affected.
- `spec` on a server that only speaks 2025 versions now says it gave no sign of supporting 2026-07-28 when asked with `server/discover`, instead of "answered server/discover with no answer" (over stdio the question goes to a separate copy of the server, so there is no answer to quote).
- `--protocol` with a version the server doesn't support now says so first ("the server doesn't support protocol version 2026-07-28, which --protocol asks for"), followed by the SDK's message.


Full changelog: https://github.com/simplymanas/mcp-master-tester/compare/v1.14.0...v1.15.0

