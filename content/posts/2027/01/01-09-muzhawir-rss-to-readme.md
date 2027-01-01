---
title: RSS to README
date: 2027-01-01 09:09:55 +00:00
tags:
  - muzhawir
  - GitHub Actions
draft: false
repo: https://github.com/muzhawir/rss-to-readme
marketplace: https://github.com/marketplace/actions/rss-to-readme
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action, RSS to README, automates the process of updating a README file with the latest posts from RSS/Atom feeds. It allows users to add specific markers in their README files where they want the post list to appear, and then configures the action to fetch and display the latest blog posts using provided feed URLs and names. The action supports various configurations such as retries, timeouts, and sorting of posts before updating the README.
---


Version updated for **https://github.com/muzhawir/rss-to-readme** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rss-to-readme) to find the latest changes.

## Action Summary

The GitHub Action, RSS to README, automates the process of updating a README file with the latest posts from RSS/Atom feeds. It allows users to add specific markers in their README files where they want the post list to appear, and then configures the action to fetch and display the latest blog posts using provided feed URLs and names. The action supports various configurations such as retries, timeouts, and sorting of posts before updating the README.

## What's Changed

## Changes

- Rename the action and repository to RSS to README.
- Require Elixir ~> 1.20.5.
- Validate feed hosts and redirects, follow up to five hops, cap responses and XML at 10 MiB, and limit XML nesting to 256 levels.
- Bound inputs, reject invalid UTF-8 and newlines, and confine README paths and resolved symlinks to the workspace.
- Run feed fetches under a supervised task with bounded concurrency and timeouts.
- Update documentation and tests.

**Full Changelog**: https://github.com/muzhawir/rss-to-readme/compare/v1.0.0...v1.1.0
