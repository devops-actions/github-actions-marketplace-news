---
title: agentfile-lint
date: 2026-12-06 14:33:11 +00:00
tags:
  - Will413028
  - GitHub Actions
draft: false
repo: https://github.com/Will413028/agentfile-lint
marketplace: https://github.com/marketplace/actions/agentfile-lint
version: v0.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary**: This GitHub Action, `agentfile-lint`, checks and lints agent instruction files (`AGENTS.md`) in a repository to ensure they adhere to predefined rules. It detects various issues such as file size, line count, test definitions, path existence, references, dates, duplicate lines, and Claude Code settings. The action supports preset configurations that add heuristic rules for guessing content, but it's best used with a custom configuration file if precise rules are needed.
---


Version updated for **https://github.com/Will413028/agentfile-lint** to version **v0.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentfile-lint) to find the latest changes.

## Action Summary

**Summary**: This GitHub Action, `agentfile-lint`, checks and lints agent instruction files (`AGENTS.md`) in a repository to ensure they adhere to predefined rules. It detects various issues such as file size, line count, test definitions, path existence, references, dates, duplicate lines, and Claude Code settings. The action supports preset configurations that add heuristic rules for guessing content, but it's best used with a custom configuration file if precise rules are needed.

## What's Changed


### Changed

- H2 knows the `PreSkillShellCommand` hook event; `[shared.agents] tools` adds `ListPlugins`, `ListSkills`,
  `propose_skills`, `REPL`, `SearchPlugins`, `SearchSkills`, `SuggestPluginInstall` and `SuggestSkills`
  (Claude Code docs read 2026-12-06).

### Removed

- R4b (`narrative-words`): a fixed word list cannot distinguish history from valid current rules. The
  retired `R4`/`rot` error now names R4a only (docs/adr/0010).

### Changed (breaking)

- R4b and `narrative-words` are retired ids: a config table, override, allowlist entry or disable
  directive that names them fails with a message to delete it, as do `narrative_level` and
  `narrative_words` under `[rules.R4a]`. A disable directive that names R4b next to other rules is
  rejected as a whole, so those rules stop being suppressed until R4b is deleted from it. `preset:strict`
  no longer enables R4b.


