---
title: ghglance
date: 2027-01-01 02:37:42 +00:00
tags:
  - tiennm99
  - GitHub Actions
draft: false
repo: https://github.com/tiennm99/ghglance
marketplace: https://github.com/marketplace/actions/ghglance
version: v4.1.0
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  This GitHub Action generates 14 SVG cards for a GitHub profile's README using the Dracula theme, supporting both light and dark modes. It retrieves user statistics and contributions and outputs them in SVG format. The action is triggered on scheduled events or manually and uses a personal access token (if provided) to access private data.
---


Version updated for **https://github.com/tiennm99/ghglance** to version **v4.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ghglance) to find the latest changes.

## Action Summary

This GitHub Action generates 14 SVG cards for a GitHub profile's README using the Dracula theme, supporting both light and dark modes. It retrieves user statistics and contributions and outputs them in SVG format. The action is triggered on scheduled events or manually and uses a personal access token (if provided) to access private data.

## What's Changed

No input changes: callers on `@v4` get this on their next run.

**Cards**
- Language donuts keep their ring when one language holds almost everything.
- A streak that crosses New Year shows its days (`Dec 30–Jan 2`), not `2025–2026`.
- Recent Focus shortens the owner before the repo name, and `Jupyter Notebook` prints in full.
- Contributions by Year labels no longer overlap past 39 years.

**Action**
- Two overlapping runs no longer end in a rebase conflict: the later cards win.
- With `out: .`, only SVG files one folder down are committed, never other files left in the checkout.
- The token is no longer on the process command line, and error messages no longer name an org or repo GitHub refuses access to.
- A bad theme, timezone or `start_of_week`, a missing checkout and an unknown `commit_changes` value now explain themselves on the run page.
- GitHub server errors (500, and "Something went wrong" replies) are retried, and a lasting rate limit stops the run at once.
- Accounts with more than 100 repos fetch faster. Past 1,000 repos, the run warns that the counts are partial.

**Image**
- Alpine 3.25 and Go 1.26.12, replacing an end-of-life Alpine 3.21.

**Full changelog:** https://github.com/tiennm99/ghglance/compare/v4.0.1...v4.1.0

