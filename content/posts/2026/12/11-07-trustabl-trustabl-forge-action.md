---
title: Trustabl Forge - Pre-coding reliability skill
date: 2026-12-11 07:00:28 +00:00
tags:
  - trustabl
  - GitHub Actions
draft: false
repo: https://github.com/trustabl/trustabl-forge-action
marketplace: https://github.com/marketplace/actions/trustabl-forge-pre-coding-reliability-skill
version: v0.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Trustabl Forge action automates the generation of pre-coding reliability skills, which are essential for ensuring code written by Claude Code or other agents adheres to Trustabl's rules. The action reads dependency manifests and generates a `SKILL.md` file based on supported agent SDKs. It also supports customizing the skill's contents and output path, with options to fail if no supported SDK is found or to update the skill periodically.
---


Version updated for **https://github.com/trustabl/trustabl-forge-action** to version **v0.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/trustabl-forge-pre-coding-reliability-skill) to find the latest changes.

## Action Summary

The Trustabl Forge action automates the generation of pre-coding reliability skills, which are essential for ensuring code written by Claude Code or other agents adheres to Trustabl's rules. The action reads dependency manifests and generates a `SKILL.md` file based on supported agent SDKs. It also supports customizing the skill's contents and output path, with options to fail if no supported SDK is found or to update the skill periodically.

## What's Changed

Runs Trustabl analyzer 0.1.18 by default (was 0.1.17).

Use `trustabl/trustabl-forge-action@v0.1.2`.
