---
title: ChangedOn public facts
date: 2026-12-29 17:18:41 +00:00
tags:
  - changedon
  - GitHub Actions
draft: false
repo: https://github.com/changedon/changedon
marketplace: https://github.com/marketplace/actions/changedon-public-facts
version: v1.0.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  ChangedOn provides a GitHub Action that monitors changes in public registers, official values, and AI models. It alerts users when their code uses outdated or changing information. The action checks and verifies references in code against current data sources. Users can set up the action to run automatically at regular intervals through GitHub Actions schedules.
---


Version updated for **https://github.com/changedon/changedon** to version **v1.0.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/changedon-public-facts) to find the latest changes.

## Action Summary

ChangedOn provides a GitHub Action that monitors changes in public registers, official values, and AI models. It alerts users when their code uses outdated or changing information. The action checks and verifies references in code against current data sources. Users can set up the action to run automatically at regular intervals through GitHub Actions schedules.

## What's Changed

### Fixed

- An OpenAI or Claude model that ends on a day to come is told again. Since 28 December 2026, ChangedOn gives these days as read at the publisher, under another list than the one the action read, and versions up to 1.0.3 say "Nothing to tell". `gpt-4o` and `gpt-4o-mini`, for example, end on 14 January 2027.

Nothing else changes since 1.0.3. An issue already open is recognised.

Run again on the three public repositories of the last measure: the same 11 facts are told.

