---
title: SkillTotal AI Component Security Scan
date: 2026-12-10 07:24:38 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.32.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action checks packages before they are installed by a coding agent, helping to identify potential security vulnerabilities. It runs on the user's machine and does not rely on AI or LLMs. Each finding is linked directly to the file and line where it was detected, ensuring transparency in findings.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.32.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

This GitHub Action checks packages before they are installed by a coding agent, helping to identify potential security vulnerabilities. It runs on the user's machine and does not rely on AI or LLMs. Each finding is linked directly to the file and line where it was detected, ensuring transparency in findings.

## What's Changed

### Changed
- Post-exploitation rules (ruleset 129, see `RULES_CHANGELOG.md`): a reverse shell kept in a list of commands and run by index, a scheduled-task name joined from string pieces, a Startup file named after more system processes, and a cron boot entry that pipes a download into `python`/`perl`/`ruby`/`node` are now reported.

### Install

```
pipx install skilltotal==1.32.0
npx -y --package=skilltotal@1.32.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.32.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.32.0/RULES_CHANGELOG.md).

