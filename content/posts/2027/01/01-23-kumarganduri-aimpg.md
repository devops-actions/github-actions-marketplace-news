---
title: "AI Coding MPG"
date: 2027-01-01 23:08:03 +00:00
tags:
  - "kumarganduri"
  - GitHub Actions
draft: false
repo: "https://github.com/kumarganduri/aimpg"
marketplace: "https://github.com/marketplace/actions/ai-coding-mpg"
version: "v0.17.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "aimpg is a GitHub Action designed to help developers understand the value of their AI coding by providing insights into spending, productivity, and code quality. It automates tasks such as calculating costs, identifying working changes, and comparing different model choices or setups. The tool uses Git history and logs from Claude Code, Codex, or Cursor to provide detailed reports on AI usage and its impact on the project."
---


Version updated for **https://github.com/kumarganduri/aimpg** to version **v0.17.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-coding-mpg) to find the latest changes.

## Action Summary

aimpg is a GitHub Action designed to help developers understand the value of their AI coding by providing insights into spending, productivity, and code quality. It automates tasks such as calculating costs, identifying working changes, and comparing different model choices or setups. The tool uses Git history and logs from Claude Code, Codex, or Cursor to provide detailed reports on AI usage and its impact on the project.

## What's Changed

**Security fix. Please update if you use the live status line.**

aimpg's live status line updates your usual cost in the background. It started that process inside the project you had open, and Python looks for modules in the current folder first. So a file such as `statistics.py` in a project you downloaded could run on your computer as part of aimpg.

**Who is affected:** versions 0.3.0 to 0.17.0, if you ran `aimpg live install` and open projects you don't trust.

**To update:** `uv tool upgrade aimpg`. If your settings call it as `uvx aimpg@…`, run `uvx aimpg@0.17.1 live install` once.

The background process now starts in aimpg's own folder, and a new test fails without the fix. Nothing else changes. This was found in a review of aimpg's own code. I know of no case where it was used.

