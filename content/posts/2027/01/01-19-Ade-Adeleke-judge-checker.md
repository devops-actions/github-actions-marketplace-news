---
title: judge-checker
date: 2027-01-01 19:10:04 +00:00
tags:
  - Ade-Adeleke
  - GitHub Actions
draft: false
repo: https://github.com/Ade-Adeleke/judge-checker
marketplace: https://github.com/marketplace/actions/judge-checker
version: v0.7.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **judge-checker is a tool that checks the reliability of LLM judges by comparing their scores with human labels or other metrics, and provides reports on agreement, consistency, and error rates. It supports various scoring scales such as ordinal and nominal, and can be used to validate existing judges or estimate their performance from repeated trials.**
---


Version updated for **https://github.com/Ade-Adeleke/judge-checker** to version **v0.7.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/judge-checker) to find the latest changes.

## Action Summary

**judge-checker is a tool that checks the reliability of LLM judges by comparing their scores with human labels or other metrics, and provides reports on agreement, consistency, and error rates. It supports various scoring scales such as ordinal and nominal, and can be used to validate existing judges or estimate their performance from repeated trials.**

## What's Changed

Install with `pip install judge-checker==0.7.1`, or `pip install "judge-checker[llm]==0.7.1"` to run LLM judges.

This release fixes how LLM judges' replies are read.

**Before you upgrade**

- **Some judges that work today may stop with an error.** If `max_tokens` is very low, such as 1, replies are cut off and are no longer read. Raise `max_tokens` to fix it.
- **Saved verdicts are not read again.** If your judge's replies may have been cut off, or you use nominal labels, rerun with `--no-cache` or a new `--cache-dir`.
- **Nominal labels:** a reply whose label is joined to another word by a hyphen, such as "Verdict-correct", is now refused. So are labels that differ only in spaces or hyphens.

### Fixed

- A judge's reply cut off at `max_tokens` is now unreadable (asked once more, then the run stops
  with an error that says to raise `max_tokens`). Before, "Let me check. A weak answer would fail",
  cut off there, was read as a fail. Verdicts already in the cache keep the label they were read
  with, so rerun with `--no-cache` or a new `--cache-dir` if your judge's replies may have been cut
  off (#107). Contributed by @tundelayi.
- A nominal judge reply naming a label that contains another label, such as "partially correct"
  when "correct" is also a label, is now read as the longer label. Before, it was rejected as
  naming several labels. Contributed by @Nafay-0.
- A nominal judge reply that writes a label with a hyphen or a different space, such as
  "partially-correct" for "partially correct", is now read as that label. A label joined to
  another word by a hyphen, such as "non-compliant" when "compliant" is a label, is unreadable
  rather than guessed. Labels that differ only in spaces or hyphens are refused. Verdicts
  already in the cache keep the label they were read with, so rerun with `--no-cache` or a new
  `--cache-dir` if your judge's replies may have used hyphens or extra spaces (#110).
  Contributed by @fanxing1936.

**Full changelog:** https://github.com/Ade-Adeleke/judge-checker/compare/v0.7.0...v0.7.1

