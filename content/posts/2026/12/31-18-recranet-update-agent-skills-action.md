---
title: Update Agent Skills from skills-lock.json
date: 2026-12-31 18:30:26 +00:00
tags:
  - recranet
  - GitHub Actions
draft: false
repo: https://github.com/recranet/update-agent-skills-action
marketplace: https://github.com/marketplace/actions/update-agent-skills-from-skills-lock-json
version: v1.0.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `recranet/update-agent-skills-action` automates the process of keeping agent skills up to date by reading a `skills-lock.json` file, checking for newer versions of source files, and creating pull requests with updated skill files and lock files. It supports grouping sources into different pull requests, setting cooldown periods for version releases, and includes options for commit message prefixes and labels. The action ensures that only relevant skills are offered for updates based on specified patterns and limits the number of days a version can be public before being considered for update.
---


Version updated for **https://github.com/recranet/update-agent-skills-action** to version **v1.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/update-agent-skills-from-skills-lock-json) to find the latest changes.

## Action Summary

The GitHub Action `recranet/update-agent-skills-action` automates the process of keeping agent skills up to date by reading a `skills-lock.json` file, checking for newer versions of source files, and creating pull requests with updated skill files and lock files. It supports grouping sources into different pull requests, setting cooldown periods for version releases, and includes options for commit message prefixes and labels. The action ensures that only relevant skills are offered for updates based on specified patterns and limits the number of days a version can be public before being considered for update.

## What's Changed

The run fails for a source when one of its skills was edited by hand, instead of overwriting the edits.
