---
title: "SkillTotal AI Component Security Scan"
date: 2027-01-02 09:45:49 +00:00
tags:
  - "pezhik"
  - GitHub Actions
draft: false
repo: "https://github.com/pezhik/skilltotal"
marketplace: "https://github.com/marketplace/actions/skilltotal-ai-component-security-scan"
version: "v1.79.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action performs a static security scan of npm and PyPI packages, MCP servers, agent skills, and repositories before they are installed by coding agents. It helps identify and prevent malicious or risky components from being installed on machines. The action runs locally without executing the code it scans, ensuring no LLM is involved, and provides detailed findings with file and line references."
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.79.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

This GitHub Action performs a static security scan of npm and PyPI packages, MCP servers, agent skills, and repositories before they are installed by coding agents. It helps identify and prevent malicious or risky components from being installed on machines. The action runs locally without executing the code it scans, ensuring no LLM is involved, and provides detailed findings with file and line references.

## What's Changed

### Added
- Detection: a decode that a helper function keeps in a local and returns, or an arrow function's body, is followed to the code sink that runs its result (ruleset 171).

### Install

```
pipx install skilltotal==1.79.0
npx -y --package=skilltotal@1.79.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.79.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.79.0/RULES_CHANGELOG.md).

