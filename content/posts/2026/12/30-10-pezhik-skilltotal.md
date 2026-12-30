---
title: SkillTotal AI Component Security Scan
date: 2026-12-30 10:36:28 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.77.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action scans npm and PyPI packages, MCP servers, agent skills, and repositories to detect malicious indicators before a coding agent installs them, ensuring that sensitive information is not sent off the machine. It runs on the user's machine without executing any code or relying on large language models, providing detailed findings with file and line references.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.77.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

This GitHub Action scans npm and PyPI packages, MCP servers, agent skills, and repositories to detect malicious indicators before a coding agent installs them, ensuring that sensitive information is not sent off the machine. It runs on the user's machine without executing any code or relying on large language models, providing detailed findings with file and line references.

## What's Changed

### Added
- `ST-SECRET-EXFIL` knows the API secrets of crypto exchanges (Bybit, Binance, OKX, Coinbase, Kraken, KuCoin, Bitget, Gate, HTX, Hyperliquid) and the files their own command-line tools keep keys in, such as `BYBIT_API_SECRET` and `~/.bybit/oauth_token.json`. The rule reports a command in a skill, hook or install script that sends one of them to a host that does not belong to the exchange. The same command sent to the exchange itself has no finding. The rule does not cover text that asks the agent to send such a file.
- `skilltotal inventory --snapshot` prints, as JSON, what a machine can share with an IT team: the installed components, their versions, a hash of their content, and the findings with file and line. It leaves out the paths to the components, project names, server commands, secrets in configs, and code lines in which it recognizes a secret. It does not recognize every password in a command. Use `--no-code-lines` to leave out all code lines. The command only prints the snapshot.
- `skilltotal machine join` connects a machine to its company's server. It sends the join code and the machine's name, and stores the key it gets back. Only `skilltotal inventory --send` sends the snapshot there, always without code lines. `skilltotal machine leave` deletes the key.
- `skilltotal inventory --send` shortens a snapshot over 2 MiB before sending it. It drops the lists of findings first and then, if needed, components, starting with the least risky. The command says so, and the snapshot says it in `left_out`. When the server has too many requests, the command waits as long as the server asks, about a minute at most, and tries once more. The docs show [how to run it every day](docs/installed-components.md#reporting-every-day) with Task Scheduler, launchd or systemd.
- Two corpus samples for exchange secrets: one is sent to a foreign host, the other to the exchange.

### Changed
- Files over the size limit (2 MiB for most files) are not scanned. The report names them as not checked and lists them with their size, up to 100 per note. Before, it gave five names without a size. In the JSON report the list is the new optional field `large_files` of a `needs_review` note (report schema 1.16), and the note's text is the same as before. SARIF has these notes too, as `toolExecutionNotifications`. The score and the decisions of `guard`, `diff` and the plugin are unchanged.

### Fixed
- `ST-SECRET-EXFIL` reports a token sent to a host whose name only ends like the name of the token's service (`evilgithub.com`). It also reports one sent to an address with a backslash inside the host (`https://a.example\.github.com`), because some clients connect to the first name in it.

### Security
- A JavaScript file with many `/` and `[` characters could make a scan take very long, because the time to read a regular expression literal grew with the square of the file's size. It now grows in proportion to the size.

### Install

```
pipx install skilltotal==1.77.0
npx -y --package=skilltotal@1.77.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.77.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.77.0/RULES_CHANGELOG.md).

