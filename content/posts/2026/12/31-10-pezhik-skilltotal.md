---
title: SkillTotal AI Component Security Scan
date: 2026-12-31 10:33:44 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.77.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action analyzes and scans npm packages, Python packages, MCP servers, agent skills, and repositories to detect security vulnerabilities before they are installed by coding agents. It ensures that malicious or sensitive information is not transmitted from the machine during installation, providing a static security scanner solution.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.77.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

The GitHub Action analyzes and scans npm packages, Python packages, MCP servers, agent skills, and repositories to detect security vulnerabilities before they are installed by coding agents. It ensures that malicious or sensitive information is not transmitted from the machine during installation, providing a static security scanner solution.

## What's Changed

### Fixed
- `skilltotal inventory --send` asks a busy server again up to three times. Before, it asked again only once. It now also does so after a 503 answer that has a `Retry-After` header. Each wait is about half a minute at most, and the command stops after two and a half minutes in all. If no answer comes in time, the message says that the report may have arrived all the same.

### Install

```
pipx install skilltotal==1.77.1
npx -y --package=skilltotal@1.77.1 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.77.1`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.77.1/RULES_CHANGELOG.md).

