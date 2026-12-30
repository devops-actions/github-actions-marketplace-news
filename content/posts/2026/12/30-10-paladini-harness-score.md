---
title: Harness Score
date: 2026-12-30 10:33:23 +00:00
tags:
  - paladini
  - GitHub Actions
draft: false
repo: https://github.com/paladini/harness-score
marketplace: https://github.com/marketplace/actions/harness-score
version: v1.23.0
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  Harness Score is a free, open-source CLI tool that automatically scores the readiness of your codebase for AI coding agents, providing insights into gaps, potential fixes, and maturity levels. It automates the process of analyzing repositories and helps teams identify and address issues to improve their AI development processes efficiently. The tool runs locally without requiring an internet connection or user accounts.
---


Version updated for **https://github.com/paladini/harness-score** to version **v1.23.0**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/harness-score) to find the latest changes.

## Action Summary

Harness Score is a free, open-source CLI tool that automatically scores the readiness of your codebase for AI coding agents, providing insights into gaps, potential fixes, and maturity levels. It automates the process of analyzing repositories and helps teams identify and address issues to improve their AI development processes efficiently. The tool runs locally without requiring an internet connection or user accounts.

## What's Changed

## Harness Score v1.23.0

A wider --conflicts: it now checks instruction files against the repository itself (stale paths, missing scripts, copies that drifted, lockfiles and version files, CI), plus four small score, CI and --verify fixes.

### What changed

#### New features

- `--conflicts` now also reports instruction text that has drifted from the repository. New finding kinds: `missing-reference` (a path cited in a root `AGENTS.md`, `CLAUDE.md` or Copilot instructions file that does not exist; first 5 per file; skips gitignored paths, submodules, `@imports`, globs, build/dist/node_modules, scratch dot-directories, translations, templates, archives and absolute paths), `missing-script` (an npm script run in the instructions that `package.json` does not declare) and `diverged-copy` (near copies of instruction files that differ in at least two content lines, not only in title, tool name or front matter). The first two have one side. Still rule-based and informational: no change to the score, the level or the exit code.

  How much to trust it, measured on 1,832 public repositories with an agent file, with labels written by an AI (Claude), not by a person: in a random sample of 60 cited-but-missing paths, about 70% were real stale links (84% counting ambiguous ones) after the rule was narrowed to root files. The benchmark and the labels are in `packages/cli/bench/conflicts/`.
- `--conflicts` now catches more: it compares the instruction files with the repository's own declarations (root lockfile, `.nvmrc`/`.node-version`/`.tool-versions`/`.python-version`/`.ruby-version`, `go.mod`, `engines.node`, `requires-python`, and the `[*]` indentation in `.editorconfig`), compares package managers in sub-directory `AGENTS.md`/`CLAUDE.md` files (skipped when the sub-directory has its own `package.json` or lockfile, and for files under docs, documentation, website, wiki, examples, templates, configs, fixtures and dot-directories, which often describe the product rather than the repository), and reads more wordings (`two spaces`, `Python 3.10+` and `Go 1.23+` in requirement lists). It also stops treating `npm install -g pnpm`, `npm install @scope/pkg` and version ranges such as `Python 3.10-3.13` as statements. Still deterministic, informational, and no change to the score, level or exit code.
- `--conflicts` now reads the structure of instruction files instead of single lines: a file that says never to use a package manager contradicts another that tells agents to use it, statements made only under a condition or inside one directory ("on Windows", "if you use Docker", "in the web/ package") no longer contradict unconditional ones, and text pulled in with a Claude `@path` import counts as part of the importing file. Still rule-based, informational and never scored.
- `--conflicts` compares the package manager an instruction file gives for a job (`Test: yarn test`) with the one the repository's own GitHub-style workflows run for the same job, and reports a new `instruction-vs-ci` finding when they differ. Matrix workflows, release and deploy workflows, commands run inside a sub-package or a quoted wrapper, and jobs where CI also uses the instructed manager are skipped. Informational, never scored.

#### Fixes and improvements

- CI-02 now recognizes RSpec (`bundle exec rspec`, `bin/rspec`, `rake spec`), tox, nox, `python -m unittest`, CTest (`ctest`) and `cargo nextest run`. None of these commands has a standalone `test` word, so CI that ran its suite only through one of them failed with "CI configuration does not appear to run tests". `rspec`, `tox`, `nox` and `ctest` count only as a whole word, so paths like `.rspec`, `.tox` or `tox.ini` do not pass.

  Thanks to [@JYunth](https://github.com/JYunth) for contributing this change in [#345](https://github.com/paladini/harness-score/pull/345).

  - **Scores:** repositories whose CI ran tests only through one of these commands now pass CI-02; no score goes down.
- **HYG-02 now requires `.gitignore` to cover env variants, not just `.env`.** A `.gitignore` naming only `.env` (or individual variants such as `.env.local`) no longer passes, because `.env.production` could still be staged; `.env.*`, `.env*` and equivalent patterns pass, and a negation that re-includes a variant fails again. HYG-03's gitignore matching follows git's own wildmatch behaviour for `**` runs and character classes, so a file git would stage is not reported as ignored.

  Thanks to [@zhaozhan110527-commits](https://github.com/zhaozhan110527-commits) for contributing this change in [#346](https://github.com/paladini/harness-score/pull/346).

  - **Scores:** repositories whose `.gitignore` covers `.env` but not its variants lose the HYG-02 point (for example hono went from 43 to 40 because `.env.production` was not ignored; no level changed in the sample that was checked).
- HYG-08 no longer flags an obvious documentation placeholder after a Bearer/Basic scheme in MCP config (`Bearer <YOUR_TOKEN>`, `Bearer your-token-here`, `Bearer changeme`, `Bearer xxxxxxxx`) as a committed credential. Real-looking literal tokens still fail. Reported by @paladini in #339 from the State of Harness rescore.

  Thanks to [@zhaozhan110527-commits](https://github.com/zhaozhan110527-commits) for contributing this change in [#344](https://github.com/paladini/harness-score/pull/344).

  - **Scores:** a repository whose MCP config held only such a placeholder now passes HYG-08; no score goes down.
- `--verify` now stops a command or hook that produces more than 16 MiB of output instead of letting it fill the disk until the timeout; only the output tail was ever read back, and that read no longer loads the whole captured file into memory.

  Thanks to [@zhaozhan110527-commits](https://github.com/zhaozhan110527-commits) for contributing this change in [#327](https://github.com/paladini/harness-score/pull/327).

  - **Behaviour:** a `--verify` command that prints more than 16 MiB now fails with an explanation (it used to run until its timeout). No score or level changes.

### Install or upgrade

```bash
npx --yes harness-score
```

For GitHub Actions:

```yaml
- uses: paladini/harness-score@v1
```

### Published artifacts

- [npm: `harness-score@1.23.0`](https://www.npmjs.com/package/harness-score/v/1.23.0)
- [JSR: `@paladini/harness-score@1.23.0`](https://jsr.io/@paladini/harness-score@1.23.0)
- [GitHub Action: `paladini/harness-score@v1`](https://github.com/marketplace/actions/harness-score)
- [GitHub Packages: `@paladini/harness-score@1.23.0`](https://github.com/paladini/harness-score/packages)

### Contributors

Thank you to everyone who helped with this release:

- [@JYunth](https://github.com/JYunth) for contributing this change in [#345](https://github.com/paladini/harness-score/pull/345): CI-02 now recognizes RSpec (`bundle exec rspec`, `bin/rspec`, `rake spec`), tox, nox, `python -m unittest`, CTest (`ctest`) and `cargo nextest run`.
- [@zhaozhan110527-commits](https://github.com/zhaozhan110527-commits) for:
  - contributing this change in [#346](https://github.com/paladini/harness-score/pull/346): HYG-02 now requires `.gitignore` to cover env variants, not just `.env`.
  - contributing this change in [#344](https://github.com/paladini/harness-score/pull/344): HYG-08 no longer flags an obvious documentation placeholder after a Bearer/Basic scheme in MCP config (`Bearer <YOUR_TOKEN>`, `Bearer your-token-here`, `Bearer changeme`, `Bearer xxxxxxxx`) as a committed credential.
  - contributing this change in [#327](https://github.com/paladini/harness-score/pull/327): `--verify` now stops a command or hook that produces more than 16 MiB of output instead of letting it fill the disk until the timeout; only the output tail was ever read back, and that read no longer loads the whole captured file into memory.

