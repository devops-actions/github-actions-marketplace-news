---
title: slop-check
date: 2027-01-01 02:49:50 +00:00
tags:
  - tisankanj
  - GitHub Actions
draft: false
repo: https://github.com/tisankanj/slop-check
marketplace: https://github.com/marketplace/actions/slop-check
version: v1.12.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  slop-check is a zero-dependency linter that automatically identifies AI-generated code leftovers in git diffs. It analyzes added lines to detect and flag unwanted elements such as swallowed errors, comments narrating edits, `// ... existing code ...`, and more. The action provides a simple way to automate the process of catching these "slops" before they are reviewed, helping maintain clean and maintainable codebases.
---


Version updated for **https://github.com/tisankanj/slop-check** to version **v1.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slop-check) to find the latest changes.

## Action Summary

slop-check is a zero-dependency linter that automatically identifies AI-generated code leftovers in git diffs. It analyzes added lines to detect and flag unwanted elements such as swallowed errors, comments narrating edits, `// ... existing code ...`, and more. The action provides a simple way to automate the process of catching these "slops" before they are reviewed, helping maintain clean and maintainable codebases.

## What's Changed

```bash
npx @tisankan/slop-check@1.12.0
```

This is the largest release so far: 170 pull requests from 50 contributors in two days. Thank you all.

**Scores can go up.** Eight new rules are on by default and many rules find more. On four pinned open source projects (express, requests, cobra and ky) the scores are the same as with v1.11.0. See [Upgrading](#upgrading) before you update a pinned version.

## New

- **Your own rules.** `customRules` in `.slopcheckrc.json` adds rules from regular expressions, with ignore markers, `overrides` and every report format. (#796, by @monchorox) `--explain` describes them. (#1047, by @Sumit-tech01) They can ignore case (#1010, by @viditjain25) and carry help text and a link for your team. (#1057, by @DonFazen)
- **A limit on the number of findings.** `--max-findings <n>` fails the run whatever the score. It works in the config and the Action too. (#1043, by @DonFazen)
- **Turn a rule off for one run** with `--skip-rule <id>`. (#865, by @omerdeb)
- **Skip whitespace-only edits** with `--ignore-whitespace`. (#841, by @aprasad-atlassian)
- **Skip commit messages** with `--no-commits`. (#784, by @omerdeb)
- **Stricter runs.** `--strict-config` stops on any config warning. (#1006, by @viditjain25) `--fail-on-unused-ignores` finds ignore markers that hide nothing. (#1004, by @viditjain25)
- **A baseline that shrinks.** `--prune-baseline <file>` removes fixed entries and adds no new ones. (#1007, by @viditjain25) A renamed file keeps its hidden findings. (#836, by @thisha-me, and #844, by @omerdeb)
- **Name your base branch** with `base` in the config. (#787, by @omerdeb)
- **TypeScript declarations** for the Node API. (#1025, by @Enrilefty)
- **Help with mistakes.** An unknown option gets a hint (#998, by @binaryguru101), an empty range gives a warning (#1003, by @viditjain25), and so does a config in a subfolder that is not read (#1005, by @viditjain25).

## GitHub Action

- New input `stats` shows the findings by rule and by file. (#866, by @9jaDevo)
- New outputs `suppressed`, `suppressed-files` and `baselined` tell you when a pull request silences findings. (#757, by @cxi09l)
- The comment names the checked paths, the folder and the config file. (#871, by @aprasad-atlassian)
- `pull-request-text` skips the release notes that Renovate and Dependabot paste. (#867, by @omerdeb)
- You get a warning when no comment is posted because `github-token` is empty. (#778, by @Saty077)

## New rules, all on by default

- `source-code-fence`: a Markdown code fence left at the start or end of a code file. High. (#823, by @senarais, #831, by @j-w-i, and #1060, by @Rockdrigo0806)
- `chat-tracking-link`: a link with the tracking tag of a chat tool. High. (#860, by @omerdeb)
- `model-control-tag`: a model tag such as `</thinking>` alone on a line. High. (#843, by @j-w-i)
- `pointer-comment`: `// <-- add this line`. Medium. (#838, by @j-w-i)
- `filepath-comment`: `// filepath: src/cart/total.js`. Medium. (#863, by @omerdeb)
- `sandbox-path`: a link or path into a chat sandbox. Medium. (#747, by @delinquentq)
- `home-path`: a path into one person's home folder. Medium. (#842, by @j-w-i)
- `missing-npm-script`: an `npm run` command in Markdown that no `package.json` has. Medium. (#1044, by @flipcyde101)

## More is found

- New file types: ERB and EJS (#833, by @j-w-i), Blade comments (#792, by @j-w-i), Bazel and Starlark (#780, by @omerdeb), scripts that only have a `#!` line (#795, by @omerdeb), and R Markdown, Quarto, `.mdc`, reStructuredText and AsciiDoc (#1026, by @senarais).
- Notebooks: Markdown cells (#832, by @SatyaA27), C#, F#, PowerShell and C++ kernels (#804, by @crick137), and cell magics such as `%%bash` (#726, by @ayushkli86).
- UTF-16 files are checked with `--all`. (#587, by @surya57596)
- `secret-fallback` reads shell, YAML and Dockerfiles (#850, by @omerdeb), Deno and Bun (#775, by @omerdeb), Django settings (#786, by @omerdeb) and fallbacks on the next line (#827, by @cxi09l, and #1020, by @Michelle632).
- `debug-leftover` knows debuggers in C#, Go, Dart and PowerShell (#706, by @binaryguru101) and more in Python (#1054, by @cxi09l), and debug prints in Swift, Dart, Scala and PowerShell (#657, by @volkan-creator).
- `placeholder-code` finds Rust `todo!()` (#840, by @aprasad-atlassian), Go stubs (#667, by @ayamzbalie) and more wordings (#864, by @omerdeb, and #983, by @viditjain25).
- `placeholder-test` finds more assertions on `true` (#776, by @omerdeb) and Python tests with only a docstring and `assert True` (#1062, by @Enrilefty).
- `focused-test` finds `{ only: true }` (#777, by @omerdeb), `Deno.test.only()` and focused Capybara specs (#989 and #990, by @binaryguru101).
- `lint-escape` and `type-escape` know blanket ignores in PHP (#806, by @binaryguru101), JavaScript (#993, by @binaryguru101), Kotlin, pylint (#1009, by @viditjain25), flake8 and Ruff (#769, by @Debykyl88), Pyright and ty (#1056, by @Enrilefty).
- `catch-rethrow` covers C#, PowerShell and Swift (#1011, by @viditjain25) and Dart (#1063, by @cxi09l).
- `chat-citation` (#791, by @omerdeb, and #1033, by @IamWasee), `chat-reply-markdown` (#1032, by @alarape64), `chat-reply-commit` (#996 and #997, by @binaryguru101), `narration-comment` (#1016, by @viditjain25, and #822, by @jay23606), `disclaimer-comment` (#797, by @jay23606, and #984, by @viditjain25) and `edit-marker` (#986, by @Michelle632) know more phrases.
- `placeholder-value` finds plain YAML values such as `changeme`. (#805, by @Hiue259)
- Block comments in Lua and Haskell are read. (#848, by @omerdeb)

## Fewer false findings

- More folders and files are skipped: `third_party/`, `Pods/`, `bower_components/` and `.yarn/releases/` (#1058, by @cxi09l), more minified files (#1052, by @cxi09l), and files from Rails, OpenAPI, NAPI-RS and other generators (#1040, by @IamWasee, and #826, by @monchorox).
- `secret-fallback` leaves public names such as `NEXT_PUBLIC_...` alone. (#1064, by @cxi09l)
- Chat markers that are quoted as code in Markdown do not count. (#1051, by @Kun-xui)
- `emoji-in-code` leaves text symbols alone (#818, by @ame-ml-ai) and looks only inside the log call (#873, by @aprasad-atlassian).
- `restating-comment` skips Ruby and Sphinx documentation comments. (#810, by @binaryguru101, #1021, by @haseemajaz, and #821, by @Murtuza-Chawala)
- `buzzword` ignores web addresses and package names. (#1002, by @monchorox)
- `placeholder-value` leaves guards such as `if (secret === 'changeme')` alone. (#839, by @DonFazen)
- `empty-catch` accepts an expected exception in Java and PHP tests. (#875, by @binaryguru101)
- More test files are known by name in Dart, C, C++, Deno, Elixir, Pester, JavaScript and Lua. (#820, by @Murtuza-Chawala, #1036, by @IamWasee, and #1045, by @Phoenix0531-sudo)
- Quotes, backslashes and `#` inside strings no longer confuse the comment reader in Ruby, Perl and Elixir (#877, by @AlaaanQiang), Swift (#1017, by @viditjain25), Dart (#688, by @omerdeb), R (#1041, by @cxi09l), PowerShell (#1027, by @Michelle632), YAML (#690, by @omerdeb), Haskell (#815, by @MarkCNathan), C and C++ (#830, by @Brax99) and shell (#829, by @handcraftedbygod, and #1038, by @IamWasee).

## Fixes

- While you finish a merge, `--staged` scores only your resolution. (#855, by @Rockdrigo0806)
- `--all` (#854, by @Rockdrigo0806) and `--print-config` (#1042, by @judelahage) read tracked files outside a sparse checkout.
- `--stdin-filename` reads the baseline (#1022, by @Enrilefty) and checks notebooks. (#1037, by @IamWasee)
- SARIF reports explain each rule. (#828, by @SuNeK9)
- JUnit reports work better in Jenkins. (#802, by @crick137, and #837, by @ccsdsg2001)
- A low `diff.renameLimit` in Git no longer makes moved files count as new. (#798, by @handcraftedbygod)
- Submodules named like a source file (#771, by @saruk-vedant) and a folder named `HEAD` (#931, by @Debykyl88) no longer cause trouble.
- Shortened Markdown reports keep the scope and the counts. (#767, by @Jeanclaudech98)
- Long custom rule ids line up in the reports (#988, by @ggtom1), and the config schema accepts them. (#987, by @amshivang)
- The README explains the Markdown report (#982, by @JuanWithJunJie), lists every option (#1018, by @MalcolmChen97) and has a better code scanning workflow (#707, by @binaryguru101, with tests by @kathking). The contributor guide is more complete. (#788, by @PHJ2000)
- The Node API gives clear errors for a wrong `cwd` (#942, by @daniellizhengdong) and an empty path. (#985, by @Enrilefty)

## Upgrading

No CLI flag or Action input was removed, but some runs can change:

- **Scores can go up**, because of the new rules and file types. To start softly, set a new rule to `"warn"` or `"off"`.
- **Baselines.** Your old file still works. Run `--update-baseline` once so that renamed files stay hidden. Do that only when everyone uses v1.12.0, because v1.11.0 cannot read the new file.
- **GitLab.** All fingerprints change once, so the first report can show known findings as new. (#789, by @omerdeb)
- **Ignore patterns.** `/index.js` and `./index.js` now match only in the root of the repository. They used to match in any folder. (#697, by @omerdeb)
- **These now stop with exit 2** and used to check something else or nothing: an empty base such as `slop-check "$BASE"` with no value (#1028, by @IamWasee), an empty `--path` (#793, by @cxi09l), and in the Action a first push or force push to the default branch when the start commit is missing (#790, by @j-w-i). For the last one, set `scope: all`.
- Java, Kotlin, Scala and Groovy packages named `test` under `src/main` are checked as product code. (#861, by @Murtuza-Chawala)
- Use the new flags and config keys only after you update a pinned version. An older version stops on a flag it does not know.

Workflows on `tisankanj/slop-check@v1` get this release automatically. The pre-commit examples now use `rev: v1.12.0`. Every change is listed in the [changelog](https://github.com/tisankanj/slop-check/blob/v1.12.0/CHANGELOG.md#1120---2026-12-31).

## Thanks

Thank you to @9jaDevo, @AlaaanQiang, @alarape64, @ame-ml-ai, @amshivang, @aprasad-atlassian, @ayamzbalie, @ayushkli86, @binaryguru101, @Brax99, @ccsdsg2001, @crick137, @cxi09l, @daniellizhengdong, @Debykyl88, @delinquentq, @DonFazen, @Enrilefty, @flipcyde101, @ggtom1, @handcraftedbygod, @haseemajaz, @Hiue259, @IamWasee, @j-w-i, @jay23606, @Jeanclaudech98, @JuanWithJunJie, @judelahage, @kathking, @Kun-xui, @MalcolmChen97, @MarkCNathan, @Michelle632, @monchorox, @Murtuza-Chawala, @omerdeb, @PHJ2000, @Phoenix0531-sudo, @Rockdrigo0806, @saruk-vedant, @Saty077, @SatyaA27, @senarais, @Sumit-tech01, @SuNeK9, @surya57596, @thisha-me, @viditjain25 and @volkan-creator.

Ideas and feature requests are welcome in [Discussions](https://github.com/tisankanj/slop-check/discussions/categories/ideas).

