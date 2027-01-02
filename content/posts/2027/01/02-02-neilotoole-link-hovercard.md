---
title: "Link Hovercard"
date: 2027-01-02 02:23:38 +00:00
tags:
  - "neilotoole"
  - GitHub Actions
draft: false
repo: "https://github.com/neilotoole/link-hovercard"
marketplace: "https://github.com/marketplace/actions/link-hovercard"
version: "v0.0.10"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "A JavaScript widget that displays hovercards with issue and pull request details on web pages, supporting GitHub, GitLab, Gitea, Forgejo, Bitbucket, and Jira. The widget is lightweight and works without dependencies, automatically showing cards when hovering over links to public issues or PRs. It includes options for caching card data to improve performance and privacy settings for self-hosted sites."
---


Version updated for **https://github.com/neilotoole/link-hovercard** to version **v0.0.10**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/link-hovercard) to find the latest changes.

## Action Summary

A JavaScript widget that displays hovercards with issue and pull request details on web pages, supporting GitHub, GitLab, Gitea, Forgejo, Bitbucket, and Jira. The widget is lightweight and works without dependencies, automatically showing cards when hovering over links to public issues or PRs. It includes options for caching card data to improve performance and privacy settings for self-hosted sites.

## What's Changed

### Changed

- If a service other than GitHub doesn't answer, the data file keeps its items' last cards for 8 days at most. Before, there was no limit, so the title of an item that was no longer public could stay in the file. The guide says [when an old title can still stay](https://github.com/neilotoole/link-hovercard/blob/v0.0.10/docs/data-file.md#use-the-github-action), and how to remove it. ([#22](https://github.com/neilotoole/link-hovercard/pull/22)) ([#23](https://github.com/neilotoole/link-hovercard/pull/23))
- If a service has a rate limit, its items are looked up in a random order, so that it isn't always the same ones that miss out. ([#22](https://github.com/neilotoole/link-hovercard/pull/22))
- A job no longer fails when no service answers, as long as the last file has cards that are no more than 8 days old. If it does fail because there are no cards, it says why. ([#22](https://github.com/neilotoole/link-hovercard/pull/22)) ([#23](https://github.com/neilotoole/link-hovercard/pull/23))

### Fixed

- The data file keeps the last card for an item if a firewall or bot check in front of its service blocks the lookup. Before, the card was removed until a later lookup worked. ([#22](https://github.com/neilotoole/link-hovercard/pull/22))
- If a service doesn't answer about an item that had no card, the item is left out of the file, so that `"live"` can look it up. ([#22](https://github.com/neilotoole/link-hovercard/pull/22))
- The README's example for dark pages sets every color. If you copied both of its examples before, copy the second one again, because your dark cards have dark text. ([#22](https://github.com/neilotoole/link-hovercard/pull/22))

