---
title: Publish Wiki with Badges
date: 2026-12-07 06:48:27 +00:00
tags:
  - wunditta
  - GitHub Actions
draft: false
repo: https://github.com/wunditta/publish-wiki-badges-action
marketplace: https://github.com/marketplace/actions/publish-wiki-with-badges
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the publishing of Markdown files from a specified folder to a repository's wiki, with options for overwriting, guarding against edits, or syncing changes between the repo and wiki. It also provides an optional feature to convert text tokens into graphical badges. The action does not require dependencies and runs on GitHub runners with Python 3 and git installed.
---


Version updated for **https://github.com/wunditta/publish-wiki-badges-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/publish-wiki-with-badges) to find the latest changes.

## Action Summary

This GitHub Action automates the publishing of Markdown files from a specified folder to a repository's wiki, with options for overwriting, guarding against edits, or syncing changes between the repo and wiki. It also provides an optional feature to convert text tokens into graphical badges. The action does not require dependencies and runs on GitHub runners with Python 3 and git installed.

## What's Changed

### Added

- Input `mode`: `overwrite` (online edits are overwritten), `guard` (default: an online edit blocks the publish), `sync` (publish on a push, reverse update on the `gollum` event - one workflow for both directions)
- Input `first-run`: `reverse` imports a wiki written online into the pages folder on the first run (the folder is created when missing); `publish` (default) replaces the wiki
- Template `copy/workflows/wiki.yml` for all three modes (the `mode` line decides); its `paths` filter runs on any Markdown file, and it runs on the `gollum` event, so an online edit is overwritten, reported or brought back at once

### Fixed

- Badges with an icon were invalid SVG when the icon file carried `<metadata>` (an editor's content credentials) and showed as their alt text; metadata, comments, title and description of an icon are dropped when it is inlined

### Changed

- `font`, `fontSize`, `baseline`, `radius` and `padding` belong to `defaults` and can be set per type in `type_specs` (their old place in `global` is still read)
- The default pages folder is `docs` (was `wiki`)
- The first publish into a wiki this action never wrote to needs no `force`: the wiki is replaced without a word (an online edit is only one after a publish)
- `check-edits` is deprecated in favour of `mode` (still read); `reverse` is the manual reverse update (a checkbox of the manual run in the template) for mode `guard`

### Removed

- Templates `copy/workflows/wiki_badges.yml` and `wiki_reverse.yml` (`wiki.yml` with its `mode` line replaces them)
