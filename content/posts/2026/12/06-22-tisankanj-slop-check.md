---
title: slop-check
date: 2026-12-06 22:35:01 +00:00
tags:
  - tisankanj
  - GitHub Actions
draft: false
repo: https://github.com/tisankanj/slop-check
marketplace: https://github.com/marketplace/actions/slop-check
version: v1.3.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  slop-check is a linter that identifies and flags AI-generated leftovers such as swallowed errors, pasted code, and debug logs in your git diff. It helps catch potential issues before they are reviewed by your team members. The tool provides a slop score to quantify the amount of AI-generated content, making it easier to track improvements over time. Users can run the linter locally, within a GitHub Actions workflow, or as a pre-commit hook.
---


Version updated for **https://github.com/tisankanj/slop-check** to version **v1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slop-check) to find the latest changes.

## Action Summary

slop-check is a linter that identifies and flags AI-generated leftovers such as swallowed errors, pasted code, and debug logs in your git diff. It helps catch potential issues before they are reviewed by your team members. The tool provides a slop score to quantify the amount of AI-generated content, making it easier to track improvements over time. Users can run the linter locally, within a GitHub Actions workflow, or as a pre-commit hook.

## What's Changed

```bash
npx @tisankan/slop-check@1.3.0
```

## New

- **`--ignore <glob>`.** A repeatable flag that skips matching paths on top of the config's `ignore` list. (#56, by @90053Ayush2007)
- **Python print debugging.** `debug-leftover` flags `print(f"{x=}")` and `print` calls whose text says `debug`, `here`, `test` or `>>>`. (#57, by @hasan2733)
- **Rust, Ruby and PHP debugging calls.** `debug-leftover` flags `dbg!`, `binding.pry`, `binding.irb`, `byebug`, `var_dump`, `dd` and `dump`, each only in its own language. (#28, by @Tejaa11)
- **Action outputs.** `findings` and `label` sit next to `score`, so later workflow steps can use them. (#64, by @kalongol)

## Fixes

- A change with at least one finding scores at least 1, so `--max-score 0` catches it. (#60, by @Dani-Google)
- `--max-score` accepts only digits. Values such as `0x1e` and `1e1` are rejected in the CLI and the Action, and the CLI also rejects an empty value. (#58, by @hasan2733)
- Folder patterns such as `docs`, `docs/`, `./docs/**` and `/docs/**` in `ignore` match the folder. (#65, by @viditsharma1405)
- `placeholder-code` reads JSX comments such as `{/* ... existing code ... */}`. (#61, by @s1reyash)
- Files under a capitalized test folder, such as Symfony's `Tests/`, count as test code. (#63, by @kalongol)
- The Action turns the PR comment off for `comment: False` and `comment: FALSE`, not only `comment: false`. (#59, by @hasan2733)
- The CLI rejects a base ref given with `--staged` or `--all` and exits with code 2. (#27, by @rishav-raj-genx)

## Package and project

- The npm package leaves out the GitHub Action files the CLI never loads, so it ships 14 files instead of 17. (#66, by @AmmarBasha2011)
- Tests remove their temporary repositories, and `CHANGELOG.md` records every release. (#26 and #29, by @chenxiaokeng666-prog)

## Upgrading

No breaking changes, but two gates can now stop a run that used to pass:

- When a run has any finding, the score is at least 1. With `--max-score 0` or `max-score: 0`, a single low finding that used to round down to 0 now fails the check.
- A `--max-score` value that is not plain digits now stops with exit code 2 instead of being read as a number.

Workflows on `tisankanj/slop-check@v1` get this release automatically. The pre-commit example now uses `rev: v1.3.0`.

## Thanks

Thank you to @90053Ayush2007, @AmmarBasha2011, @chenxiaokeng666-prog, @Dani-Google, @hasan2733, @kalongol, @rishav-raj-genx, @s1reyash, @Tejaa11 and @viditsharma1405. Every CLI and Action change in this release came from contributors.

Ideas and feature requests are welcome in [Discussions](https://github.com/tisankanj/slop-check/discussions/categories/ideas).

