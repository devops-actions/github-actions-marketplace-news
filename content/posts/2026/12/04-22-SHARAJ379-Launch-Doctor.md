---
title: Launch Doctor
date: 2026-12-04 22:48:56 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is a pre-launch checkup tool designed to help developers identify and fix common problems in their apps, ensuring they are ready for launch. It automates critical security audits by scanning code for potential issues such as leaked API keys, database permissions, insecure endpoints, and payment vulnerabilities. The tool provides clear explanations of each issue along with prompt instructions to address them using AI assistants like Claude Code, Cursor, Lovable, Bolt, or Windsurf.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is a pre-launch checkup tool designed to help developers identify and fix common problems in their apps, ensuring they are ready for launch. It automates critical security audits by scanning code for potential issues such as leaked API keys, database permissions, insecure endpoints, and payment vulnerabilities. The tool provides clear explanations of each issue along with prompt instructions to address them using AI assistants like Claude Code, Cursor, Lovable, Bolt, or Windsurf.

## What's Changed


### Added

- **What to do after a key leaks.** Every leaked-key fix prompt (keys in code, in a public variable, in a committed `.env`, in git history and in a live site) now ends with the next steps: check the provider's usage or activity log for someone else's use, run `--history` to find keys in old commits, and after deploying run `scan <url>` to check the live site (each pointer is left out where the finding came from). `LAUNCH_FIXES.md` shows "Rotate the key first" and "Check whether someone used it" links for these findings. The links come from one provider table in the code; a test checks every kind of key has an entry and every link is https. Usage-log links are given only where the page is known (Stripe, OpenAI, OpenRouter, Supabase, AWS, GitHub, SendGrid, Resend); other providers get a general pointer. Launch Doctor only prints the links; it never opens them or contacts a provider.
- `launch-doctor init --hooks --upgrade` moves the hooks that `init --hooks` installed (Claude Code, Cursor and the git pre-commit hook) onto the current version. It changes only the pinned launch-doctor package in each hook command, shows each line before and after, and leaves other hooks, other settings and the files' formatting alone. Hooks installed without a version are reported, not rewritten.
- On Node.js older than 22, `launch-doctor` now prints one message (the version found, that it needs 22 or newer, and how to update with the Node.js download page, nvm or fnm) and exits with code 1, instead of crashing with a syntax or import error. The command now starts from `dist/src/bin.cjs`, a small file in old syntax that checks the version before loading the program.
- **A shorter default report.** The terminal report now shows one verdict line ("NOT READY TO LAUNCH: 6 critical problems", or "Ready, as far as Launch Doctor can tell" with what was checked and what can't be), two grades (Security: secrets, database, access control, payments, AI costs; Launch readiness: email, monitoring, legal, first impressions), the three things to fix first, one "Also:" line with the other counts, and what to do next. The two grades use the same rules as the overall grade, which stays in `--json`; `--json` also gains `grades.security` and `grades.launch`. Findings that can be critical get a consequence-first title for this report ("Anyone can use your Stripe account: the live secret key is in your code"), a short reason, and for leaked keys a link to the provider's page for rotating them. These are in a new `display` field: finding ids, titles, fingerprints and baselines are unchanged.
- `--verbose` prints the full report (every category and every finding). `--ci`, `--changed`, `--staged`, `--pr-comment`, `scan <url>`, the hooks, the MCP server and pull request comments are unchanged.
- `launch-doctor prompt <n> [folder]` prints fix prompt n (the numbers in the report and in `LAUNCH_FIXES.md`) and says which finding it is for. `--copy` puts it on the clipboard with clip, pbcopy, wl-copy or xclip; without one, it prints the prompt and says so. No new dependencies.
- `LAUNCH_FIXES.md` starts with one prompt for all the critical problems.
- A progress line on scans that take more than a second, only in an interactive terminal, cleared before the report.
- An empty folder, or a project in a language the checks don't read (Rust, Java or Kotlin, .NET, Flutter, Swift, Elixir, C or C++) with nothing to fix, gets a plain explanation instead of a grade. `--json` and `--ci` are unchanged.
- An ASCII banner (LAUNCH / DOCTOR in the "ANSI Shadow" style, 51 columns wide) above the title of a full scan: a folder, `--demo` or `scan <url>`. It only shows when stdout is a terminal at least 53 columns wide, and never with `--json`, `--ci`, `--sarif`, `--out`, `--changed`, `--staged` or `--pr-comment`, or when `CI` or `GITHUB_ACTIONS` is set. `--no-banner` turns it off. It is plain text with no colour.

### Changed

- **A shorter README.** It starts with a five-step quick start, then keeps what a reader needs before trusting a grade ("Read this first", "What it cannot do", "How it is tested"), the checks, the grading and a table of common commands. The full CLI reference, configuration, CI and pull request comments, hooks and the MCP server, the live scan details, the pipeline description and the library API moved, unchanged apart from updated facts, into `docs/cli.md`, `docs/configuration.md`, `docs/ci.md`, `docs/ai-tools.md`, `docs/live-scan.md`, `docs/how-it-works.md` and `docs/library.md`. Facts updated on the way: Node 18 and 20 are now refused with a message, hooks move to a new version with `init --hooks --upgrade`, the test count, where the last recorded grade appears, and what is at the top of `LAUNCH_FIXES.md`. A test checks that every relative link in the README and `docs/` points to a file that exists.
- `scripts/corpus.mjs` reads the corpus folder from the `LAUNCH_DOCTOR_CORPUS_DIR` environment variable, and uses `.corpus/` in the repository when it is not set, so nothing changes for anyone who does not set it. `diff --check` (and `diff --update`) now exit with code 1 when an app could not be scanned, for example because the folder is wrong, instead of reporting "No difference"; `--update` leaves the snapshot alone in that case. CONTRIBUTING.md describes both.
- `docs/roadmap.md` is revised: M1 now plans two headline grades (Security and Launch readiness; the old overall grade stays in `--json`), M2 adds checks on AI agent and MCP configs, and new milestones cover deployment config, more frameworks, reliability, polish and strictness presets. `explain` and `compare` are planned in M10, and the list of what is not planned has five more entries with reasons. Nothing in it is built yet.
- The roadmap now starts with a rule that no new features are built until 0.5.0 is merged, except a "Quick wins" milestone (key rotation guidance, consequence-first titles, a clear message on old Node, `init --hooks --upgrade`, a shorter README). It also adds monorepo support to R2, sign-in and cookie rules and Supabase function listing to M1 and M2, `fix --safe`, an accuracy page and a browser version, and six more entries under "not planned". Nothing in it is built yet.
- New `docs/coverage.md` maps the checks to the OWASP Top 10 and says plainly what is not covered.

### Fixed

- A comment that only names a public secret variable ("// don't use VITE_OPENAI_API_KEY") is no longer reported as a critical leak, in code files and in commented-out `.env` lines. A variable used in code is still reported, at the line where it is used. Real key values inside comments are still found.


