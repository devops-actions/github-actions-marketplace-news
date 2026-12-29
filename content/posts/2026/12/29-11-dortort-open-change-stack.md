---
title: Open Change Stack
date: 2026-12-29 11:02:28 +00:00
tags:
  - dortort
  - GitHub Actions
draft: false
repo: https://github.com/dortort/open-change-stack
marketplace: https://github.com/marketplace/actions/open-change-stack
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action analyzes pull requests in your repository by leveraging a language model to identify code changes and their potential impact, providing a detailed walkthrough comment on the pull request page. The extension then facilitates review and approval based on this analysis. The action is designed to be hosted within the repository's CI workflow, minimizing external dependencies and costs.
---


Version updated for **https://github.com/dortort/open-change-stack** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/open-change-stack) to find the latest changes.

## Action Summary

This GitHub Action analyzes pull requests in your repository by leveraging a language model to identify code changes and their potential impact, providing a detailed walkthrough comment on the pull request page. The extension then facilitates review and approval based on this analysis. The action is designed to be hosted within the repository's CI workflow, minimizing external dependencies and costs.

## What's Changed

Inline code in model-written text now shows as code.

- **GitHub Action**: backtick code spans in the headline, narrative, layer titles, rationale and findings render as code in the walkthrough comment. All other text is escaped as before, so mentions, links, HTML and fences stay inert (#30).
- **Chrome extension** (`open-change-stack-extension-v1.0.1.zip`): the workspace renders the same code spans as `<code>` and everything else as plain text (#30). The extension has been submitted to the Chrome Web Store; until it is listed, load the zip unpacked.

Usage: `uses: dortort/open-change-stack@v1`, which now points at this release.

**Full Changelog**: https://github.com/dortort/open-change-stack/compare/v1.0.0...v1.0.1

