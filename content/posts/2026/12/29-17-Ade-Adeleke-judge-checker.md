---
title: judge-checker
date: 2026-12-29 17:27:20 +00:00
tags:
  - Ade-Adeleke
  - GitHub Actions
draft: false
repo: https://github.com/Ade-Adeleke/judge-checker
marketplace: https://github.com/marketplace/actions/judge-checker
version: v0.7.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, judge-checker, automates the validation and correction of LLM judges. It checks whether an LLM can be trusted by comparing its scores against human labels on various scales such as pass/fail, ordinal, nominal, and pairwise. The action calculates metrics like agreement, consistency, sensitivity, specificity, false-pass rate, and false-fail rate to evaluate the judge's performance.
---


Version updated for **https://github.com/Ade-Adeleke/judge-checker** to version **v0.7.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/judge-checker) to find the latest changes.

## Action Summary

This GitHub Action, judge-checker, automates the validation and correction of LLM judges. It checks whether an LLM can be trusted by comparing its scores against human labels on various scales such as pass/fail, ordinal, nominal, and pairwise. The action calculates metrics like agreement, consistency, sensitivity, specificity, false-pass rate, and false-fail rate to evaluate the judge's performance.

## What's Changed

Install with `pip install judge-checker==0.7.0`, or `pip install "judge-checker[llm]==0.7.0"` to run LLM judges.

Nothing changes unless you use the new `human` option, so there is no need to rerun your judges. See [the Promptfoo guide](https://github.com/Ade-Adeleke/judge-checker/blob/v0.7.0/docs/integrations/promptfoo.md) for an example.

### Added

- `load_promptfoo(..., human="expected_label")` reads human labels from each test's metadata, the way
  Promptfoo's LLM-as-a-judge guide stores them. It stops with an error when one label would cover
  different outputs of the same test (#101).

**Full changelog:** https://github.com/Ade-Adeleke/judge-checker/compare/v0.6.1...v0.7.0

