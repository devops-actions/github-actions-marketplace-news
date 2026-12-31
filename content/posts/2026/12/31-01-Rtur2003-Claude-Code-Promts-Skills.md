---
title: AI diff integrity
date: 2026-12-31 01:24:40 +00:00
tags:
  - Rtur2003
  - GitHub Actions
draft: false
repo: https://github.com/Rtur2003/Claude-Code-Promts-Skills
marketplace: https://github.com/marketplace/actions/ai-diff-integrity
version: v4.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is designed to automate quality assurance checks for AI-generated content, including code, data, and documents. It uses a set of small scripts that run without needing a model, ensuring consistent results across runs. The action can identify issues such as failed tests, changes in file sizes, disabled tests, and empty assertions. It also provides feedback on dependencies and code quality, helping to maintain the integrity and reliability of AI-generated work.
---


Version updated for **https://github.com/Rtur2003/Claude-Code-Promts-Skills** to version **v4.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-diff-integrity) to find the latest changes.

## Action Summary

This GitHub Action is designed to automate quality assurance checks for AI-generated content, including code, data, and documents. It uses a set of small scripts that run without needing a model, ensuring consistent results across runs. The action can identify issues such as failed tests, changes in file sizes, disabled tests, and empty assertions. It also provides feedback on dependencies and code quality, helping to maintain the integrity and reliability of AI-generated work.

## What's Changed

Fixes for two checks that were tried under real conditions.

**The integrity gate** could be off without a word on Windows when the path to the plugin was long, for example with a long user name. It works there now. When a change is too large to judge in time, it says so once, because silence reads as "nothing found".

**`reference-check`** ran against the live registries for the first time, on the bibliographies of 40 software papers. That showed false alarms that are now gone:

- real DOIs with angle brackets, as older journals have them
- an ISSN in the ISBN field, as Mendeley exports it
- a chapter with the DOI or ISBN of its book: the chapter itself is now searched
- software at Zenodo, groups of authors, and `\textit` in titles
- arXiv answers that took longer than 30 seconds

On the 12 bibliographies kept for last (130 references), the first run gave one serious finding, and it was right.

**`reuse-check`** is faster on Windows: 5.8 instead of 9.3 seconds for a change with 300 new files.

## Update

```
claude plugin marketplace update claude-code-prompts
claude plugin update apei@claude-code-prompts
```

Do the same for each pack you use, such as `apei-research@claude-code-prompts`, then restart Claude Code. Workflows: `Rtur2003/Claude-Code-Promts-Skills@v4.0.2`.

[All changes](https://github.com/Rtur2003/Claude-Code-Promts-Skills/blob/v4.0.2/CHANGELOG.md)

