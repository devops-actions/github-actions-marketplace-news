---
title: Setup rshellcheck
date: 2026-12-31 02:27:54 +00:00
tags:
  - kjanat
  - GitHub Actions
draft: false
repo: https://github.com/kjanat/shellcheck-rs
marketplace: https://github.com/marketplace/actions/setup-rshellcheck
version: rshellcheck-v3.1.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  `rshellcheck` is a Rust implementation of ShellCheck, which finds and reports syntax errors and potential issues in shell scripts. It's faster than the original ShellCheck by up to 33 times and provides fewer false positives. The action runs up to four files at once, making it efficient for large repositories.
---


Version updated for **https://github.com/kjanat/shellcheck-rs** to version **rshellcheck-v3.1.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-rshellcheck) to find the latest changes.

## Action Summary

`rshellcheck` is a Rust implementation of ShellCheck, which finds and reports syntax errors and potential issues in shell scripts. It's faster than the original ShellCheck by up to 33 times and provides fewer false positives. The action runs up to four files at once, making it efficient for large repositories.

## What's Changed

### Changed

- SC2153 looks for a typo in a name instead of counting the letters that differ. It now reports `$VERSOIN` where the script sets `VERSION`, and no longer takes `$GIT_AUTHOR_NAME` for a misspelling of `GIT_AUTHOR_DATE`.
- `rshellcheck_core::checks` no longer exports single checks and parts of them, such as `check_unchecked_cd_pushd_popd` and `arrays_by_order`. They only serve the comparison with ShellCheck and are now in `checks::conformance`, behind the feature `conformance`, which is off by default.

### Fixed

- A test with a quoted closing bracket, such as `[ "$a" = b "]"`, is no longer refused. `[` is a command, and the shell removes the quotes before it runs one.
- A test with a plain `]` before the last word, such as `[ "$a" = ] ]`, is no longer refused. Only the last word closes the test.

## What's Changed
* Build the macOS binaries on Ubuntu by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/312
* Publish the GitHub release with Beepboop's action by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/317
* Accept a quoted closing bracket in a `[` test by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/316
* SC2153: detect typos instead of counting letters by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/318
* Publish signed upstream Git aliases after full registry promotion by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/319
* Split the Rust workflow by what it checks by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/321
* Feature-gate exports of ShellCheck comparison by @kjanat in https://github.com/kjanat/shellcheck-rs/pull/322
* chore(release): prepare 3.1.0 by @beepboop-by-kjanat[bot] in https://github.com/kjanat/shellcheck-rs/pull/323


**Full Changelog**: https://github.com/kjanat/shellcheck-rs/compare/rshellcheck-v3.0.0...rshellcheck-v3.1.0
