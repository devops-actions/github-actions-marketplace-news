---
title: SkillTotal AI Component Security Scan
date: 2026-12-13 06:56:36 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.36.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action is designed to scan npm packages before they are installed by Claude Code. It checks for vulnerabilities, outdated versions, and other security issues in packages used by coding agents, helping to prevent the installation of potentially harmful or insecure packages. The action runs locally on the user's machine, ensuring that no code is executed during scanning, and provides detailed reports with file and line references for each finding.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.36.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

This GitHub Action is designed to scan npm packages before they are installed by Claude Code. It checks for vulnerabilities, outdated versions, and other security issues in packages used by coding agents, helping to prevent the installation of potentially harmful or insecure packages. The action runs locally on the user's machine, ensuring that no code is executed during scanning, and provides detailed reports with file and line references for each finding.

## What's Changed

### Added
- Four rules (ruleset 133, see `RULES_CHANGELOG.md`): `ST-PY-STAGE-ONCE-DROPPER`, `ST-NODE-UNDECLARED-FEED-EXEC`, `ST-GEM-EXTCONF-CRED-EXFIL` and `ST-STEALER-STORE-WEBHOOK-SINK`.

### Install

```
pipx install skilltotal==1.36.0
npx -y --package=skilltotal@1.36.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.36.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.36.0/RULES_CHANGELOG.md).

