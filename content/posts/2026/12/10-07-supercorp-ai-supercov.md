---
title: Supercov Coverage Comment
date: 2026-12-10 07:10:18 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v5.0.2
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Supercov automates code quality, security testing, and refactoring for coding agents by providing real-time feedback on uncovered test cases, code paths, and potential security vulnerabilities. It scores code quality using the TypeSafe AI API and flags areas needing improvements, helping coding agents focus their efforts on optimizing their projects.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v5.0.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

Supercov automates code quality, security testing, and refactoring for coding agents by providing real-time feedback on uncovered test cases, code paths, and potential security vulnerabilities. It scores code quality using the TypeSafe AI API and flags areas needing improvements, helping coding agents focus their efforts on optimizing their projects.

## What's Changed

**Added**

- `unplaceable`, a strong verdict for a mutant no switch could be placed for
  (one inside a `with` statement, say): not run, counted apart, left out of
  the score, and no longer an `error` for `--fail-on error`. `--status
  unplaceable` lists them; StrykerJS's report has them `Ignored`.

**Fixed**

- `runs <run-id> mutants` reads `supercov.accepted.json`, so acceptance
  survives `supercov merge`: `--json` gives an accepted verdict its reason
  (`strong.accepted`), `--format markdown` folds the accepted survivors apart
  from those the tests leave alive, and the text names it. The gate's stale
  entries now say which name no mutant of the run at all (`goneAccepted`),
  such as an id written against other source, apart from those killed now.
- A strong pass of JavaScript or TypeScript now runs the mutant that empties
  a function body declaring a function of its own (a server's start function
  with a nested `stop`): its switch goes ahead of the body's statements.
  Before, it had no switch and was an `error`, which failed a gate on
  `--fail-on error`.

