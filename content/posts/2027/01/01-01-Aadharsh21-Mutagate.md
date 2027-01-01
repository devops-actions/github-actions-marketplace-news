---
title: Mutagate
date: 2027-01-01 01:59:45 +00:00
tags:
  - Aadharsh21
  - GitHub Actions
draft: false
repo: https://github.com/Aadharsh21/Mutagate
marketplace: https://github.com/marketplace/actions/mutagate
version: v0.1.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Mutagate GitHub Action automates code coverage and mutation testing to identify potential bugs in pull requests. It plants small mutants (errors) in the changed lines of the pull request, runs tests against each mutant, and generates new tests that catch the bugs. The action provides insights on proven gaps and suspected gaps, helping developers understand which changes introduce bugs and how to address them.
---


Version updated for **https://github.com/Aadharsh21/Mutagate** to version **v0.1.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mutagate) to find the latest changes.

## Action Summary

The Mutagate GitHub Action automates code coverage and mutation testing to identify potential bugs in pull requests. It plants small mutants (errors) in the changed lines of the pull request, runs tests against each mutant, and generates new tests that catch the bugs. The action provides insights on proven gaps and suspected gaps, helping developers understand which changes introduce bugs and how to address them.

## What's Changed


### Fixed

- A changed test file is no longer reported as one that "never runs" when another script in
  package.json runs it, with a second Vitest or Jest config or with another runner such as
  `node --test`. The report names that script, and says that planted bugs the file would catch
  are counted as missed, because Mutagate runs only the setup in the `test` script. The JSON
  report has the script in `uncollectedTests[].runBy`. When a script starts a runner that finds
  its own files, such as Playwright or Cypress, the report says that script may run the test
  (`uncollectedTests[].mayBeRunBy`).
- Mutagate now runs in one package of a monorepo whose tests need something outside that
  package: a runner or dependency installed only at the root (npm, Yarn and hoisted pnpm
  workspaces), a shared `tsconfig.json`, or a relative import of a sibling folder. It used to copy
  the package alone, so such runs stopped with "No supported test runner found" or "No tests were
  found". The files around the package are now copied too and the folders linked. In a monorepo
  package, the result cache is dropped when any file outside the package changes.
- When every related test file fails to load, the message says so and names the files, instead of
  "No tests were found".
- When the test runner stops without a report, the message names the error it printed. It used to
  show the last lines of the output, which for Vitest can be the end of a dumped source file.
- `timeBudgetSeconds` now also stops planted bugs that are still running when their share of the
  budget ends. It was only checked before each one started, so with a slow test suite a planted
  bug that never ends could keep a run going long past the budget: a 25-minute budget became a
  45-minute job that was cancelled without a report. A planted bug that is cut off counts as not
  run, like those the budget never reached.
- Mutagate now finds the related tests when the Vitest config sets `root` to a subfolder. It used to
  find none, say that no test file imports the changed file, and count every planted bug as missed.


