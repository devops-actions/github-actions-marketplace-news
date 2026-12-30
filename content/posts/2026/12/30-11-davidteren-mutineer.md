---
title: Mutineer Ruby
date: 2026-12-30 11:22:15 +00:00
tags:
  - davidteren
  - GitHub Actions
draft: false
repo: https://github.com/davidteren/mutineer
marketplace: https://github.com/marketplace/actions/mutineer-ruby
version: v1.15.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  This GitHub Action, Mutineer, automates mutation testing for Ruby applications. It changes code and runs tests to find potential bugs missed by traditional unit tests. Key capabilities include support for Minitest and RSpec, Rails integration with a daemon, focused test execution, PR checks using `--since` or baseline comparison, CI and agent support, versioned JSON reports, stable mutant IDs, clear exit codes, and minimal runtime dependencies.
---


Version updated for **https://github.com/davidteren/mutineer** to version **v1.15.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mutineer-ruby) to find the latest changes.

## Action Summary

This GitHub Action, Mutineer, automates mutation testing for Ruby applications. It changes code and runs tests to find potential bugs missed by traditional unit tests. Key capabilities include support for Minitest and RSpec, Rails integration with a daemon, focused test execution, PR checks using `--since` or baseline comparison, CI and agent support, versioned JSON reports, stable mutant IDs, clear exit codes, and minimal runtime dependencies.

## What's Changed


### Changed

- **RSpec with `--daemon` is now tested on SQLite files, MySQL 8 and more than one database (#744).**
  The support matrix lists these cases as supported. Mutineer itself does not change.
- **`--baseline` with `--fail-fast` now warns: 2.0 refuses the pair.**
  A fail-fast run stops at the first survivor, so it can miss a new one. The warning also prints for `fail_fast: true` in `.mutineer.yml` and with `--dry-run`. The run and its exit code do not change. In 2.0 the run exits 2 before it starts.
- **A run whose mutants are all in sources with no paired test now names 2.0.**
  The warning "no mutant ran" adds that the run becomes an error in 2.0 (exit 3) without `--allow-empty` or `allow_empty: true`. In 1.x the run still exits 0.
- **The `--rails` notice about the 2.0 daemon default now covers a written `timeout`.**
  When `--timeout` or `timeout:` is set on a Minitest `--rails` run with no `daemon` value written, the notice says that the daemon times each mutant itself. It links to "2.0 changes" in `STABILITY.md`.
- **The `--rails` notice about the 2.0 daemon default prints for the runs that 2.0 changes.**
  It now prints with `--fail-fast`, which 2.0 runs in the daemon with one worker. It no longer prints with `--coverage-from` or a written `redefine` strategy, which 2.0 keeps in-process.
- **A `--since` run says that 2.0 turns `since_paired_tests` on by default.**
  The notice prints when the run has no `--threshold` above 0, no `--baseline`, no `--test`, and no written `since_paired_tests`. It does not print with `--test-command`, with `--dry-run`, or when the run reuses a `--coverage-from` capture. Pass `--no-since-paired-tests` to keep the run as it is, or `--since-paired-tests` to get the 2.0 run now.
- **A `.mutineer.yml` that is not a YAML mapping now names 2.0 in its warning.**
  1.x ignores such a file. In 2.0 it is a config error (exit 2). A file that holds only `false` now gets the warning too; before, it was read as an empty file.

### Fixed

- **With `--daemon`, a test file whose coverage capture failed no longer kills every mutant (#758).**
  When no test recorded coverage and a capture failed, every mutant ran every `--test` file, but the clean check had left out the files whose capture failed. A test that ended its process with status 1 then killed every mutant: the run printed 100% and exited 0. Now the first worker daemon runs every `--test` file the run kept together, unmutated, before any mutant. A red test, a timeout or a check that cannot run stops the run with exit 1. In that case, a test file that cannot load a file also stops the run; before, each mutant was an error. The line before the check names the files whose capture failed. A run that `since_paired_tests` narrowed stops without this check, as before.
- **The v1 Action runs the 1.x gem that satisfies its `version` input, also beside a 2.x gem (#693).**
  On a self-hosted runner with a Mutineer 2.x gem installed, the step ran the newest gem and stopped with an error. Without `use-bundler`, the Action now runs the newest installed 1.x gem that satisfies `version`. When it cannot select that gem, a 2.x gem stops the step as before, and the error says what to do. With `use-bundler: "true"`, the version still comes from the Gemfile.
- **Five docs pages say what 1.x does.**
  `docs/cli.md` keeps `.mutineer/baseline.json` out of the `.gitignore` example, `docs/ci.md` says what the Action runs when it cannot resolve the PR base, `docs/json-schema.md` describes `token` as the report writes it, `docs/comparison.md` names the RSpec daemon, and `SECURITY.md` gives an email route.
- **A test can set `DATABASE_URL` inside a Ractor, and a URL set in a signal handler keeps its password hidden (#727).**
  Under Mutineer, setting `DATABASE_URL` in a Ractor other than the main one raised `Ractor::IsolationError`, so the clean check failed. A URL set there is not recorded for the redaction. A URL that a signal handler set while the main thread set another one could get lost, and its password was then not hidden.
- **A bare `exit!` under the output filter now exits with status 1, and `Kernel.exit!` and `Process.exit!` flush buffered output before exiting.**
  The output filter's `exit!` hook defaulted the status argument to `true` (status 0) instead of Ruby's `false` (status 1), and wrapped only `Kernel#exit!`. The hook now forwards arguments unchanged and wraps `Kernel#exit!`, `Kernel.exit!`, and `Process.exit!`. A mutant that ends its test process with a bare `exit!` no longer counts as survived, so a score can rise.
- **`mutineer triage --version` and `mutineer init --version` print the version and exit 0 (#796).**
  Both commands stopped with exit 1 and no version. They now match `mutineer run --version`.
- **The reach probe now uses the coverage cache folder (#781).**
  With both in-process strategies and `--daemon`, a test that checks for leftover temp files could kill a mutant just because Mutineer put its probe in the temp folder. A mutant that needs the probe scores `error` if Mutineer cannot create it in the cache folder or check it for a survivor.


