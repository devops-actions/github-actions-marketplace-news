---
title: aria-reach — ARIA anti-pattern scan
date: 2026-12-29 11:09:43 +00:00
tags:
  - manichandra
  - GitHub Actions
draft: false
repo: https://github.com/manichandra/aria-reach
marketplace: https://github.com/marketplace/actions/aria-reach-aria-anti-pattern-scan
version: v0.3.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `aria-reach` is a static analysis tool that detects ARIA anti-patterns in shared component libraries, focusing on improving accessibility for assistive technologies. It provides a way to scan templates for ARIA defects and prioritizes fixes based on the reach scoring of issues. The action can be used in CI pipelines to ensure that only critical issues are reported, helping maintain high-quality accessible component libraries.
---


Version updated for **https://github.com/manichandra/aria-reach** to version **v0.3.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aria-reach-aria-anti-pattern-scan) to find the latest changes.

## Action Summary

`aria-reach` is a static analysis tool that detects ARIA anti-patterns in shared component libraries, focusing on improving accessibility for assistive technologies. It provides a way to scan templates for ARIA defects and prioritizes fixes based on the reach scoring of issues. The action can be used in CI pipelines to ensure that only critical issues are reported, helping maintain high-quality accessible component libraries.

## What's Changed

## Fixed

- **Line numbers in Vue and Svelte files.** Findings could point at the wrong line after a multi-line self-closing tag, or after an attribute value with `&&` at the end of a line. The findings were right; only their locations were off. This affects the CLI, JSON, SARIF and GitHub annotations.

Angular, React and HTML scans of the libraries we tested were not affected. Lines now come from source offsets, checked against 101,304 elements in Angular, Vue and Svelte sources.
- **False alarms on live pages.** `<` and `>` inside code samples are no longer reported as decorative separators.
- **Hidden content.** Rules no longer fire inside `aria-hidden="true"`, except the one that checks whether keyboard focus can land there.

