---
title: skillchecker
date: 2026-12-09 06:48:35 +00:00
tags:
  - yaooqinn
  - GitHub Actions
draft: false
repo: https://github.com/yaooqinn/skillchecker
marketplace: https://github.com/marketplace/actions/skillchecker
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `skillchecker`, is a linter designed to validate agent skill files against the Agent Skills specification and rules specific to targeted hosts. It helps ensure that skills are correctly formatted and compliant with the specifications, ensuring consistency across different environments and repositories. The action can run on both local machines and CI/CD pipelines like GitHub Actions and Azure Pipelines, providing robust tooling for managing agent skills.
---


Version updated for **https://github.com/yaooqinn/skillchecker** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillchecker) to find the latest changes.

## Action Summary

This GitHub Action, `skillchecker`, is a linter designed to validate agent skill files against the Agent Skills specification and rules specific to targeted hosts. It helps ensure that skills are correctly formatted and compliant with the specifications, ensuring consistency across different environments and repositories. The action can run on both local machines and CI/CD pipelines like GitHub Actions and Azure Pipelines, providing robust tooling for managing agent skills.

## What's Changed

## What's Changed
* Design security --judge by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/66
* Share the model-call run machinery (judge 1 of 5) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/67
* Add security --judge as a preview (judge 2 of 5) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/68
* Add the judge measurement scripts (judge 3 of 5) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/69
* Parse each file once per YAML parser and build schema validators once by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/83
* Find the lines of baseline entries in one pass by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/86
* Add a --version flag by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/71
* Tests: skip symlink tests only where links cannot be created by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/70
* Tests: apply the network guard in the Python processes a test starts by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/76
* Tests: time the long-line lint in CPU seconds against a plain line by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/92
* Mask the frontmatter text a finding quotes by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/81
* Decide invisible-unicode joiner exemptions from Unicode properties by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/78
* Read pipe arguments that take a value or do not run the input by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/89
* links-exist: scan link text and titles in linear time by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/95
* links-exist: read more link and code forms as CommonMark does by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/84
* strictyaml mode: model strictyaml's remaining load-time checks by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/82
* Design: files read in more than one role (#32) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/72
* Revise the judge rubric from validation errors (judge 4 of 5, part 1) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/97
* Let a kind exclude paths; match globs without backtracking (#32, step 1) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/79
* vscode host: check the VS Code and Claude agent formats separately by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/77
* vscode host: report every field an explicit target's schema rejects by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/80
* Add an instructions file kind and vscode rules for it by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/73
* Load skills that a VS Code extension lists in chatSkills by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/75
* Accept the plugin skills that a Claude Code plugin manifest loads by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/74
* Check Claude Code plugin subagents with the plugin rules by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/85
* Require a rule source to cite a URL or a file by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/88
* links-exist: check only links inside the lint root by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/96
* vscode host: check inside an agent's mcp-servers and hooks by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/87
* tests: make the frontmatter key-line timing test independent of clock resolution by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/99
* Give Azure issues a line and a column, and the rule id once by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/102
* Let a config declare more in-root roots for a host by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/103
* Freeze the judge configuration for the test run (judge 4 of 5, part 2) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/104
* llm: let an endpoint send extra headers (header=NAME:VALUE) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/109
* llm: a provider's 422 for flagged content is a refusal, not a run error by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/110
* Two judge tracks: add a hosted-model freeze and enforce controls before test (judge 4 of 5, part 3) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/111
* Release 0.7.0 by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/115


**Full Changelog**: https://github.com/yaooqinn/skillchecker/compare/v0.6.0...v0.7.0
