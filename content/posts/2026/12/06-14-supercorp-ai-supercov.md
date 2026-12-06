---
title: Supercov Coverage Comment
date: 2026-12-06 14:37:54 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v4.34.0
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Supercov is a tool that automates code quality and security checks for coding agents. It scores code quality, flags security risks with Jev, runs your existing test command, and provides actionable feedback on uncovered paths. The action integrates seamlessly into various development environments like GitHub Actions and supports multiple programming languages.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v4.34.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

Supercov is a tool that automates code quality and security checks for coding agents. It scores code quality, flags security risks with Jev, runs your existing test command, and provides actionable feedback on uncovered paths. The action integrates seamlessly into various development environments like GitHub Actions and supports multiple programming languages.

## What's Changed

**Added**

- `runs <id> patch` says what a test still needs on each changed line, as
  `file` says it: a line no test ran, and a line a test ran without all of
  it, with the branch outcomes, conditions and functions no test reached.
  `--json` gives them as `needs`, under the same test filter.
- `supercov test` finds the project's test command and measures it: a
  `package.json` test script (with npm, pnpm, yarn or bun, as the project
  says), `cargo test`, `go test ./...`, Maven, Gradle, pytest (through uv or
  Poetry where they keep the environment), `python -m unittest`, RSpec, Rails
  or Rake. It says which it chose and why; `--plan` prints it and measures
  nothing. Where two languages each name a command, or a language's files
  leave its runner open, it chooses none and lists them. `supercov mutants`
  with no run and no command measures what it finds.

**Changed**

- The pull request comment Action lists what a test still needs on each
  changed line, as a checklist linked to the line: a line no test ran, or a
  line a test ran without all of it, with the branch outcomes and conditions
  left. The diff marks lines run in part too. `command` is optional: left
  out, the Action measures what `supercov test` finds. Its name on GitHub
  Marketplace is Supercov Coverage Comment.
- The npm package's description now says "code coverage" and "test coverage", the phrases npm search matches: it ranked 173rd for "coverage" and outside the first 250 for "code coverage" and "test coverage". Its keywords add testing, unit-testing, e2e-testing, mutation-testing, JUnit and the languages Supercov measures.
- The Claude plugin manifest classifies the plugin for the Claude plugin directory's categories: it acts on code and pull requests, for engineering, in software and SaaS.
- The plugin's /supercov:quality, /supercov:security and /supercov:review commands no longer pre-approve their `npx supercov` commands, so Claude Code asks before running them, as it does for /supercov:coverage. The Claude plugin directory lists only plugins whose commands pre-approve no more than Read, Grep, Glob and LS. The plugin's eval cases moved to `evals/plugin/`, since the directory refuses shell scripts inside a plugin, and `.claude-plugin/icon.png` is the plugin's icon.
- The plugin's description in every plugin manifest and marketplace now leads with test coverage and names the runners: "Test coverage for coding agents: finds the code your tests miss and which test covers each line, in Vitest, Jest, pytest, Playwright, Go, Rust, Java and more." Plugin search matches the name and description. The manifests' keywords add the testing, runner and language terms people search for, and the Claude plugin manifest names the documentation, support, privacy policy and terms of service pages the Claude plugin directory shows.

