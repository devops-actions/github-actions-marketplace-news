---
title: Link Hovercard
date: 2027-01-01 17:42:01 +00:00
tags:
  - neilotoole
  - GitHub Actions
draft: false
repo: https://github.com/neilotoole/link-hovercard
marketplace: https://github.com/marketplace/actions/link-hovercard
version: v0.0.8
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This JavaScript widget provides a hovercard feature for links in web pages, showing details like the title, status, and author of GitHub issues or pull requests. It supports integration with multiple platforms including GitHub, GitLab, Gitea, Bitbucket, and Jira, automatically fetching metadata without leaving the page. Users can customize options such as caching to manage requests efficiently.
---


Version updated for **https://github.com/neilotoole/link-hovercard** to version **v0.0.8**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/link-hovercard) to find the latest changes.

## Action Summary

This JavaScript widget provides a hovercard feature for links in web pages, showing details like the title, status, and author of GitHub issues or pull requests. It supports integration with multiple platforms including GitHub, GitLab, Gitea, Bitbucket, and Jira, automatically fetching metadata without leaving the page. Users can customize options such as caching to manage requests efficiently.

## What's Changed

### Added

- A promise about the data file: new versions of the widget will always read version 1 files, which is today's format. The Action and the command won't write another format unless you ask them to. ([#18](https://github.com/neilotoole/link-hovercard/pull/18))

### Changed

- **Breaking:** the data file is now `cards.json`, in a directory of its own. If there are ever more files, they can go next to it, without a change to your site's redirects. ([#18](https://github.com/neilotoole/link-hovercard/pull/18))
  - With `branch`, the Action writes `cards.json` instead of `link-hovercard-data.json`. Set `branch` to a new name, because the Action doesn't replace a branch that has the old file. Run the workflow, then change your site's redirect and `sources`. Delete the old branch after that's live, because your site uses it until then.
  - `out`, and the command's `--out` and `--previous`, are directories instead of files.
  - The Action's `file` output is replaced by `dir`.

