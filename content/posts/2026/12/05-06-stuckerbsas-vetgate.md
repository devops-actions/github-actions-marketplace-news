---
title: vetgate security gate for AI-written code
date: 2026-12-05 06:45:35 +00:00
tags:
  - stuckerbsas
  - GitHub Actions
draft: false
repo: https://github.com/stuckerbsas/vetgate
marketplace: https://github.com/marketplace/actions/vetgate-security-gate-for-ai-written-code
version: v0.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The vetgate GitHub Action is designed to perform a local security and quality gate on code written or changed by LLM coding agents. It checks for various security vulnerabilities, SQL injection risks, configuration issues, billing problems, code quality practices, performance bottlenecks, dependency vulnerabilities, and more. The tool uses taint analysis to identify potential security flaws in the codebase and provides detailed reports on each finding. The action is fast and low-noise, with a focus on accuracy and efficiency. It also allows post-edit hooks for feedback from coding agents.
---


Version updated for **https://github.com/stuckerbsas/vetgate** to version **v0.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vetgate-security-gate-for-ai-written-code) to find the latest changes.

## Action Summary

The vetgate GitHub Action is designed to perform a local security and quality gate on code written or changed by LLM coding agents. It checks for various security vulnerabilities, SQL injection risks, configuration issues, billing problems, code quality practices, performance bottlenecks, dependency vulnerabilities, and more. The tool uses taint analysis to identify potential security flaws in the codebase and provides detailed reports on each finding. The action is fast and low-noise, with a focus on accuracy and efficiency. It also allows post-edit hooks for feedback from coding agents.

## What's Changed

Recall pass on single-file gaps, measured against CodeQL's test cases: C# 72% -> 93% recall and 86% -> 90% precision; JS 58% -> 70% recall at 92% precision. Calibration over 35 real repositories: 686 -> 699 findings; 12 of the new ones are in deliberately vulnerable applications and 1 is a reviewed Zip Slip in a build script.
- C#: Zip Slip (under `PATH_TRAVERSAL`), new sinks for `OPEN_REDIRECT` (`Server.Transfer`, `RedirectToPage`, low), `XSS_RAW_HTML`, `LDAP_INJ`, `XPATH_INJ`, `CODE_INJECTION`; hard-coded key bytes and `Membership.GeneratePassword` (low); database-reader values reaching XSS / LDAP / XPath sinks (low); `LOG_SENSITIVE_DATA` through getters. WebForms `.aspx` / `.ascx` / `.master`: `<%= Request... %>` is `XSS_RAW_HTML`.
- C# precision: `SQL_INJ` skips an unused `CommandDefinition`, `HARDCODED_SECRET` skips test classes, `INSECURE_DESERIALIZATION` skips a literal `Type.GetType`.
- Node.js: position-aware path guards and Zip Slip for `PATH_TRAVERSAL` (one finding per archive-entry flow); command libraries, promisified `child_process`, `shell -c` and args / options locals for `CMD_INJ`; templates and AngularJS for `CODE_INJECTION`; GraphQL and AWS query builders for `SQL_INJ`; client URL sinks for `OPEN_REDIRECT`; Content-Type and URL guards judged per branch for `XSS_RAW_HTML` / `SSRF`.
- Node.js propagation: `JSON.parse` and URL / query-string parsers, callbacks, catch variables (low), module-level scope, helpers that return a source.
- Node.js: `DOMParser.parseFromString` is a low `XSS_RAW_HTML` sink (the parsed document is inert); pasted / dropped HTML is a source for XSS only.
- New `benchmark/`: 842 tool-neutral cases (476 vulnerable, 366 safe, 48 CWE ids) with a scorer that reads SARIF from any tool (`python benchmark/score.py --sarif results.sarif`) or runs vetgate (`--run-vetgate`). vetgate 0.12.0: 72% detection and 2% false alarms at medium and above, 93% at any level. Read the limitations in `benchmark/README.md`: the cases were written by this project.
- New `benchmark/apps/`: 174 known vulnerabilities and documented fixes in six deliberately vulnerable applications (40 cross-file), built from their own documentation without running any scanner. Ground truth only; the scorer does not read them yet.
- New `training/`: `build_dataset.py` collects labeled examples for the future learned layer (CodeQL cases, calibration, the local case log). Data and models stay out of git.


