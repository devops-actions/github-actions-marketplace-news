---
title: specjutsu gate
date: 2026-12-31 01:29:11 +00:00
tags:
  - nabour-labs
  - GitHub Actions
draft: false
repo: https://github.com/nabour-labs/specjutsu
marketplace: https://github.com/marketplace/actions/specjutsu-gate
version: v0.11.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the quality gate for AI-generated code by ensuring that every spec scenario gets tested before it exists in a pull request. It prevents the pull request from being merged until both scenarios and tests pass. The action uses a binary to decide what a program can do and hands an agent a few lines of instructions, making it efficient with minimal token usage.
---


Version updated for **https://github.com/nabour-labs/specjutsu** to version **v0.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specjutsu-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the quality gate for AI-generated code by ensuring that every spec scenario gets tested before it exists in a pull request. It prevents the pull request from being merged until both scenarios and tests pass. The action uses a binary to decide what a program can do and hands an agent a few lines of instructions, making it efficient with minimal token usage.

## What's Changed


### Added
- `sj demo` writes a small project with one change of two scenarios into a new temporary
  folder, or into `--dir`, and runs the loop on it with the installed binary: a failing test,
  the code that passes it, a passing gate, then a gate that refuses a deleted test. It uses
  cargo, or Node 22 or later without it (`--runner cargo|node` picks one), needs git, and
  leaves the project in place.

### Changed
- **Breaking:** `sj ids reserve <change> <PREFIX> <n>` now gives the change `n` numbers that no
  scenario uses yet. It prints the unused numbers the change already holds and reserves only the
  shortfall, so a second run, for example from another session, no longer holds `n` more. It can
  print several `reserved` lines.
- **Breaking:** the edit hooks judge an edit by the branch's own open change, the one whose folder
  differs from the merge-base, instead of the first by name. Among several, a matching `Files:`
  line decides. When the branch's changes have no open task, or it has commits and no open change
  is its own, the edit is allowed with a `no active task` warning. `sj next` and the
  session-start line take the branch's change first. With two or more open changes, a refusal
  asking for a red run of the active task ends `, for change <name>`.
- **Breaking:** on a branch with commits of its own where no folder under `changes/` differs, an
  open change holds the files of each group whose `Files:` line names them while an open task of
  that group names a scenario waiting for its code, not `[keep]`. The edit hooks then refuse the
  edit without a red run, where the rule above would warn. The refusal ends `, for change <name>,
  whose Files: line covers this file; other work needs its own change (sj spec new)`.
- **Breaking:** a scenario merged to the default branch ahead of its code, in an open change whose
  task for it is unchecked, is now waiting for that code. The edit hooks and `sj task done` require
  a red run for it, so an edit or a task that passed before can be refused.
- **Breaking:** `sj gate` and `sj verify` classify a waiting scenario as added or modified once the
  branch takes it on: it checks a task naming it, archives its change (even with `--force`), or
  adds or edits a test for it. Its tests must then fail on base; one that passes there is
  `green-on-base`, no longer `green:linked`, except an old test of a modified one that the change
  left untouched, when another of its tests is red on base. `sj drift` reports a taken-on modified
  one whose tests didn't change as `stale-test`.
- **Breaking:** a task left unchecked when its code merged can no longer just be checked in a
  later pull request: that takes the scenario on. Mark the scenario `[keep]`, and approve the
  change again if it was approved.

### Fixed
- A change whose specs were merged before its code no longer lets source be edited with no failing
  test, or a task close on a test written after the code.
- Another open change on the default branch no longer makes the edit hook ask for its test,
  unless it is waiting for its code and its `Files:` line covers the edited file. Nor
  does it let a branch with commits edit source with no red run of its own change.
- `sj ids reserve`, `sj spec new` and `sj instructions` now number after the IDs that task lines
  in open changes' `tasks.md` name, so numbers planned for scenarios that haven't reached this
  checkout aren't handed to another change.
- A file name in a Vitest, Jest, Playwright or `junit` report, or the module a pytest classname
  starts with, is now read against all the test files of its suite, so a result or load error of
  another file with the same name is no longer recorded for a traced test, by `sj test`,
  `sj verify` or `sj gate`; nor is another file's hook failure by `sj test` or `sj verify`. A
  name longer than a suite file no longer joins it when it is another file on disk. When nothing
  else in the report or the run tells several files apart, the one nearest the package folder
  takes the name, and files equally near each take it. So if a runner is rooted below the package
  and the suite's `tests` globs also take a same-named file it never runs, an unscoped run may
  record no result for the test it did run: narrow the globs.


