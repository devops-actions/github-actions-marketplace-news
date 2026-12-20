---
title: Skillland skill check
date: 2026-12-20 06:51:51 +00:00
tags:
  - skillland-io
  - GitHub Actions
draft: false
repo: https://github.com/skillland-io/check-action
marketplace: https://github.com/marketplace/actions/skillland-skill-check
version: v1.0.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  A GitHub Action that lints Agent skills (`SKILL.md` folders) by running open [`@skillland/validator`](https://github.com/skillland-io/skill-validator), which scores them according to the Agent Skills specification, Anthropic's, OpenAI's and Grok Build's docs. The action annotates findings in pull requests with links to rule explanations and provides job summaries with each skill's score, grade, and area grades. It fails on errors or skills that fall below specified minimum scores or grades.
---


Version updated for **https://github.com/skillland-io/check-action** to version **v1.0.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillland-skill-check) to find the latest changes.

## Action Summary

A GitHub Action that lints Agent skills (`SKILL.md` folders) by running open [`@skillland/validator`](https://github.com/skillland-io/skill-validator), which scores them according to the Agent Skills specification, Anthropic's, OpenAI's and Grok Build's docs. The action annotates findings in pull requests with links to rule explanations and provides job summaries with each skill's score, grade, and area grades. It fails on errors or skills that fall below specified minimum scores or grades.

## What's Changed

Runs @skillland/validator 0.12.0 by default. New warning misspelled-field (a field one or two letters off a documented one, such as allowedTools). Fewer false hits in description-no-trigger, long-body-no-references and windows-paths; metadata-format is now a suggestion. Cursor is now Grok Build.
