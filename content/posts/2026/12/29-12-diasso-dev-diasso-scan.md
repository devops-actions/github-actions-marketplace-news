---
title: Diasso Scan
date: 2026-12-29 12:07:03 +00:00
tags:
  - diasso-dev
  - GitHub Actions
draft: false
repo: https://github.com/diasso-dev/diasso-scan
marketplace: https://github.com/marketplace/actions/diasso-scan
version: v0.5.30
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Diasso Scan is a tool that identifies AI vendors and models used in a codebase. It lists the files and lines where these AI calls are made, helping organizations assess their reliance on AI services and manage potential security risks. The action solves problems related to identifying AI usage within projects, automating the process of scanning for AI dependencies, and providing detailed reports on the types of AI models used.
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.30**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

Diasso Scan is a tool that identifies AI vendors and models used in a codebase. It lists the files and lines where these AI calls are made, helping organizations assess their reliance on AI services and manage potential security risks. The action solves problems related to identifying AI usage within projects, automating the process of scanning for AI dependencies, and providing detailed reports on the types of AI models used.

## What's Changed


- `LANGSMITH_HIDE_INPUTS=True` gives you a warning in env files too now. I mean the ones you commit, like `.env.production`. LangSmith ignores that spelling, so your prompts still go out. We only read that one setting there and not your keys.



