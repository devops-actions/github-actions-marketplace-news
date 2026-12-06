---
title: agentfile-lint
date: 2026-12-06 22:26:03 +00:00
tags:
  - Will413028
  - GitHub Actions
draft: false
repo: https://github.com/Will413028/agentfile-lint
marketplace: https://github.com/marketplace/actions/agentfile-lint
version: v0.16.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The agentfile-lint GitHub Action checks and enforces consistent formatting and structure in documentation files used by a team, ensuring adherence to predefined rules and limits. It automates code review tasks, providing immediate feedback on style violations and enforcing clear guidelines across repositories. The action supports YAML configuration for customizing rules, debt exceptions, and reference document settings.
---


Version updated for **https://github.com/Will413028/agentfile-lint** to version **v0.16.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentfile-lint) to find the latest changes.

## Action Summary

The agentfile-lint GitHub Action checks and enforces consistent formatting and structure in documentation files used by a team, ensuring adherence to predefined rules and limits. It automates code review tasks, providing immediate feedback on style violations and enforcing clear guidelines across repositories. The action supports YAML configuration for customizing rules, debt exceptions, and reference document settings.

## What's Changed

### Changed

- `R1c` (`path-bytes`) limit entries now accept an ordered `globs` list (alongside `glob`), where earlier globs shadow later ones in the same directory; `preset:default` shares one 32 KiB Codex budget across `["**/AGENTS.override.md", "**/AGENTS.md"]`.
