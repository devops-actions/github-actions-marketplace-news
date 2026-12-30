---
title: RepoPulse Guard
date: 2026-12-30 00:37:49 +00:00
tags:
  - amytuzzaki
  - GitHub Actions
draft: false
repo: https://github.com/amytuzzaki/repopulse-guard
marketplace: https://github.com/marketplace/actions/repopulse-guard
version: v0.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  RepoPulse Guard automates the detection of broken Markdown links and undocumented environment variables in Git commits. It helps prevent deployment issues by ensuring all references are valid and up-to-date. The action can be installed locally or integrated into GitHub Actions to monitor changes across repositories, providing a comprehensive check for documentation and configuration completeness.
---


Version updated for **https://github.com/amytuzzaki/repopulse-guard** to version **v0.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repopulse-guard) to find the latest changes.

## Action Summary

RepoPulse Guard automates the detection of broken Markdown links and undocumented environment variables in Git commits. It helps prevent deployment issues by ensuring all references are valid and up-to-date. The action can be installed locally or integrated into GitHub Actions to monitor changes across repositories, providing a comprehensive check for documentation and configuration completeness.

## What's Changed

Catch broken local Markdown links and undocumented Node.js environment variables in pull requests. Compare the entire checkout with the base commit, including links in unchanged files.

### GitHub Actions

Use this step after `actions/checkout@v4` with `fetch-depth: 0` in a pull request workflow.

```yaml
- uses: amytuzzaki/repopulse-guard@v0.1.0
  with:
    base: ${{ github.event.pull_request.base.sha }}
```

Omit `base` to report all findings. The action sets up Node.js 24.

[Installation and CLI examples](https://github.com/amytuzzaki/repopulse-guard#readme) · [Português](https://github.com/amytuzzaki/repopulse-guard/blob/v0.1.0/LEIAME.md)
