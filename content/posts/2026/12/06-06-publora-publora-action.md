---
title: Publora Social Posts
date: 2026-12-06 06:42:45 +00:00
tags:
  - publora
  - GitHub Actions
draft: false
repo: https://github.com/publora/publora-action
marketplace: https://github.com/marketplace/actions/publora-social-posts
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Publora Social Posts GitHub Action automates social post publishing from a repository's `social/` directory to multiple social networks using the Publora API. It supports writing posts in markdown and setting specific publishing modes (draft, scheduled, or published) directly within the file metadata. The action handles new files added to the `social/` directory on push events, ensuring only unique posts are sent.
---


Version updated for **https://github.com/publora/publora-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/publora-social-posts) to find the latest changes.

## Action Summary

The Publora Social Posts GitHub Action automates social post publishing from a repository's `social/` directory to multiple social networks using the Publora API. It supports writing posts in markdown and setting specific publishing modes (draft, scheduled, or published) directly within the file metadata. The action handles new files added to the `social/` directory on push events, ensuring only unique posts are sent.

## What's Changed

- Add posts source: one folder per post in social/, per-network files (a5177fc)
- Validate before SHA, exclude dist from CodeQL (219fbaa)
- Drop blank line after section headings in posts (df6beab)
- Use workspace-relative action reference in CI (efb51d6)
- Fix zizmor findings, add bun audit (c94cb71)
- Publora Changelog Poster v1.0.0 (29be18c)
