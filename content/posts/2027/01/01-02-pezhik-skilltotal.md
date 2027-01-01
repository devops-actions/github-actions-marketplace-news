---
title: SkillTotal AI Component Security Scan
date: 2027-01-01 02:57:37 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.78.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates static security scanning of npm, PyPI packages, MCP servers, and agent skills to detect malicious indicators before a coding agent installs them. It provides detailed findings with file and line references and is designed to run locally without using LLMs. The action helps prevent the execution of potentially harmful components by identifying and flagging credentials or environment exposures in code.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.78.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

This GitHub Action automates static security scanning of npm, PyPI packages, MCP servers, and agent skills to detect malicious indicators before a coding agent installs them. It provides detailed findings with file and line references and is designed to run locally without using LLMs. The action helps prevent the execution of potentially harmful components by identifying and flagging credentials or environment exposures in code.

## What's Changed

### Added
- Four rules: `ST-JS-SECRET-ENV-FILTER-SEND` (secret-named environment values sent to a remote address), `ST-NPM-JSFUCK-ENTRY` (an install or entry file written only with `[]()!+`), `ST-NPM-CRYPTO-WRAPPER-LEAK` (a `randomBytes`-style wrapper that sends the key material it makes) and `ST-GEM-YARDOPTS-LOAD-NET` (a gem's `.yardopts` `--load` file that reaches the network).
- `ST-OBF-DECODE-EXEC` and `ST-OBF-DECODE-SPAWN` follow more ways of hiding the decode: code-point escapes, `(1, eval)`, `deno eval`, `String.fromCharCode` and `TextDecoder` helpers, reshaped copies, and in Python `int(...).to_bytes(...)` and `str.translate`. Ruleset 170.

### Install

```
pipx install skilltotal==1.78.0
npx -y --package=skilltotal@1.78.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.78.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.78.0/RULES_CHANGELOG.md).

