---
title: Is This Skill Safe
date: 2026-12-31 18:31:30 +00:00
tags:
  - 9bzero
  - GitHub Actions
draft: false
repo: https://github.com/9bzero/is-this-skill-safe
marketplace: https://github.com/marketplace/actions/is-this-skill-safe
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action checks an agent skill to detect potential security vulnerabilities such as secret harvesting, command injection, hidden Unicode, and Arabic RTL/BiDi deception in the `SKILL.md` files of skill repos. It provides a clear verdict with file, line, fix, and fingerprint for every finding, ensuring that only safe skills are allowed to run. The action is node.js-based and runs locally without network requests.
---


Version updated for **https://github.com/9bzero/is-this-skill-safe** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/is-this-skill-safe) to find the latest changes.

## Action Summary

The GitHub Action checks an agent skill to detect potential security vulnerabilities such as secret harvesting, command injection, hidden Unicode, and Arabic RTL/BiDi deception in the `SKILL.md` files of skill repos. It provides a clear verdict with file, line, fix, and fingerprint for every finding, ensuring that only safe skills are allowed to run. The action is node.js-based and runs locally without network requests.

## What's Changed

First release published to the GitHub Marketplace.

Is This Skill Safe scans agent skills and MCP/A2A listings for prompt injection, secret harvesting, exfiltration, and hidden Unicode before you install them.

Use it in your workflow:

```yaml
- uses: 9bzero/is-this-skill-safe@v0.6.0
  with:
    path: .
    fail-on: high
```

The scan fails the job when it finds issues at or above the severity you choose.
