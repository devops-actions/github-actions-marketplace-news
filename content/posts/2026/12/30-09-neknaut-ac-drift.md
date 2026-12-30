---
title: Acceptance Criteria Drift
date: 2026-12-30 09:52:28 +00:00
tags:
  - neknaut
  - GitHub Actions
draft: false
repo: https://github.com/neknaut/ac-drift
marketplace: https://github.com/marketplace/actions/acceptance-criteria-drift
version: v0.6.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action, `ac-drift`, compares two versions of acceptance criteria and identifies which tests are still asserting the old behavior. It helps developers catch stale or misaligned test assertions by highlighting tests that have changed but not been updated accordingly. The action provides a clear output indicating which tests to review and which findings should be prioritized based on severity, making it easier to maintain test coverage and alignment with changing requirements.
---


Version updated for **https://github.com/neknaut/ac-drift** to version **v0.6.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/acceptance-criteria-drift) to find the latest changes.

## Action Summary

This GitHub Action, `ac-drift`, compares two versions of acceptance criteria and identifies which tests are still asserting the old behavior. It helps developers catch stale or misaligned test assertions by highlighting tests that have changed but not been updated accordingly. The action provides a clear output indicating which tests to review and which findings should be prioritized based on severity, making it easier to maintain test coverage and alignment with changing requirements.

## What's Changed

### Added

- `ac-drift: ignore` comments: on a test's first line, its decorator or annotation, or a comment
  line above it, the test is skipped; on another line that line is (one table row, one
  constant). `ac-drift: ignore-file` skips a file. The summary counts skipped tests
  ("2 tests (1 ignored)"), and the JSON has `summary.ignored_tests`.
- The GitHub Action marks each flagged test on its line (`::warning`, `::notice` for low
  findings), so it shows in the pull request's changed files. Turn it off with
  `annotations: false`.
- Action inputs `include`, `exclude` and `glossary`, as on the command line.
- Jest/Vitest `describe.each` tables (arrays and templates): the rows count at every test inside.
- A small number set to or compared with a name from the criterion counts in full:
  `MIN_PASSWORD_LENGTH == 8` for "at least 8 characters" is a medium finding, not a hidden low.
- An amount of money has boundary values one cent away: `Decimal("1000.01")` and `999.99` for
  "orders over $1,000".
- Setup code is followed: a value set in `setUp`/`setup_method`, Jest/Mocha `beforeEach`,
  JUnit `@BeforeEach`, NUnit `[SetUp]`, RSpec `before` or `let` (also `let(:cart) { Cart.new(total: 50) }`)
  counts at the tests that use that variable, together with later setup lines such as
  `self.cart.add(Item(price=50))`.
- Helper functions are followed: the values in `def make_cart(total=50)`, a JavaScript
  function or arrow function, a Java/C#/Dart method or a Go `func` outside the tests count at
  the tests that call it, also when the helper is imported from another test file.
- Jest/Vitest `it.each` template tables are one test, with their rows as test data.
- More test files: Elixir `*_test.exs`, Groovy/Spock, C/C++ with GoogleTest and Catch2,
  `.mts`/`.cts`, and Rust `#[cfg(test)]` modules inside source files.
- Test data files: JSON, YAML, CSV, TSV and TOML in `fixtures/`, `testdata/` or `cases/`
  folders, and Jest snapshots, each reported as "(data) file".
- Sizes (`5 MB` = `5_242_880`, `5_000_000` or `5120` KB), times of day (`6 pm` = `time(18, 0)`)
  and products of literals in code (`30 * 60`, `5 * 1024 * 1024`, kept in that form when
  suggesting a new value).
- A unit in a name is evidence: `RETURN_DAYS == 14` for "2 weeks" is found, `TTL_SECONDS == 30`
  for "30 minutes" is not.
- A warning when no test file was found, instead of "no test seems to assert the old wording".
- In a shallow clone (the default of `actions/checkout`) the old version's commit is fetched
  when it is missing, so `fetch-depth: 0` is no longer needed.
- pytest fixtures are followed: a value in a `@pytest.fixture` (its body or `params=[…]`)
  counts at the tests that take the fixture, in the same file or below its `conftest.py`.
  `conftest.py` files are scanned wherever they are.
- `-` reads the old or new criteria from standard input:
  `git show main:docs/checkout.md | ac-drift - docs/checkout.md`.
- The text report is coloured in a terminal: HIGH in red, MEDIUM in yellow, the old criterion
  in red and the new one in green, suggested values in green, untested values in yellow.
  `--color auto|always|never` (default `auto`) controls it; `auto` colours only a terminal and
  follows `NO_COLOR`, `FORCE_COLOR` and `TERM=dumb`. On Windows the console is switched to ANSI
  mode first. Plain, Markdown and JSON output are unchanged.
- `docs/demo.svg` is drawn from the real coloured output, so the picture in the README shows
  what the terminal shows.

### Changed

- More stale tests are found at the default confidence (setup code, helpers, fixtures, tables,
  units). A workflow with `fail-on` may now flag tests it passed before; mark the ones that
  check the old rule on purpose with `ac-drift: ignore`.
- The GitHub Action writes annotations by default (see Added); set `annotations: false` to keep
  only the job summary and the comment.
- A repository with thousands of test files is scanned several times faster: files that import
  from another test file were found by joining every file's text again for each helper file.
  3,000 files with 36,000 tests took 47 s, now 7 s.

### Fixed

- `1_000.01` keeps its underscore in suggestions: `2_000.01`, not `2000.01`.
- `find_order(order_id=3)` is no longer a medium finding for "orders ship within 3 days": the
  last word of a name says what it holds, and an id is not a number of days.
- In a shallow clone without the base commit, every criterion was reported as "added" and no
  test was flagged: git reports a missing commit like a missing file. Now the commit is fetched,
  or the run stops with an error that says so.
- A number bound to a name that cannot hold the criterion's value (`User(age=50)` for "orders
  from $50", `timeout=50`, `pageSize: 50`) is no longer reported.
- A unit that changes with its number ("2 weeks" → "30 days") is no longer listed as a removed word.
- A time such as `23:50` in a test string is read as a time of day, not as the numbers 23 and
  50: "orders from $50" no longer flags a test of an RSS date.
- Rows of a table-driven test (`{50, 0},` in Go, `(50, 0),` in Python, `[50, 0],` in
  JavaScript) count as test data. Before, a Go table test that still listed the old value
  was only a low finding and hidden by default.
- A test whose `true`/`false` assertion already follows the new limit is not reported. With
  "at least 10 characters" changed to "at least 11", `valid('a'.repeat(10))` being `false` is
  the new rule's boundary test, not a stale one. This was the benchmark's only wrong report.
- Numbers written without grouping keep it in reports: a year is `2026`, not `2,026`.
