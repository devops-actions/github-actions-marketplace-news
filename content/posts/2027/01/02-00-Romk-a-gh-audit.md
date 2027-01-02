---
title: "gh-audit release review"
date: 2027-01-02 00:25:09 +00:00
tags:
  - "Romk-a"
  - GitHub Actions
draft: false
repo: "https://github.com/Romk-a/gh-audit"
marketplace: "https://github.com/marketplace/actions/gh-audit-release-review"
version: "v1.4.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action **gh-audit** helps developers review GitHub updates by pinning commits and auditing changes. It provides a CLI tool for inspecting what has changed in releases, along with relevant metadata and files, making it easier to decide when to move the pin."
---


Version updated for **https://github.com/Romk-a/gh-audit** to version **v1.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gh-audit-release-review) to find the latest changes.

## Action Summary

The GitHub Action **gh-audit** helps developers review GitHub updates by pinning commits and auditing changes. It provides a CLI tool for inspecting what has changed in releases, along with relevant metadata and files, making it easier to decide when to move the pin.

## What's Changed

## 1.4.0

- Filter `get_changed_files` and `get_diffs` by author or unique commit SHA prefix using the local Git cache. Each selected file lists matching commits. Patches and scores still cover the full audit, including changes by other authors.
- Follow Git-detected renames and preserve whitespace in paths. Report ambiguous commit prefixes and incomplete commit lists.
- Show audited versions for unchanged projects in `check_updates(only_actionable=true)`. Include the latest tag when it differs from the audited tag at the same SHA.
- Group repeated commit origin warnings by author and flag. Reduce false alarms from UI variables, keyword lists and version comments while retaining authentication and network signals.
- Lower rollback removal severity only for a likely renamed call with the same receiver and arguments in the same change block.


