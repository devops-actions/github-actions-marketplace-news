---
title: Supercov Coverage Comment
date: 2026-12-07 14:25:44 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v4.35.0
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Supercov is a tool that evaluates code quality and identifies security risks by analyzing source code. It provides detailed reports on file quality, covering areas like runtime complexity and nesting depth, and flags potential security issues such as injection vulnerabilities. The action integrates seamlessly with popular development environments and commands, automating the process of testing and improving code quality based on predefined criteria.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v4.35.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

Supercov is a tool that evaluates code quality and identifies security risks by analyzing source code. It provides detailed reports on file quality, covering areas like runtime complexity and nesting depth, and flags potential security issues such as injection vulnerabilities. The action integrates seamlessly with popular development environments and commands, automating the process of testing and improving code quality based on predefined criteria.

## What's Changed

**Added**

- `--metric <kind>`, repeated, picks the coverage kinds a run measures:
  `supercov --metric lines -- npm test`. Lines, statements and functions are
  always measured; a kind left out is reported as not measured, never 0%, in
  every view and export, and `merge` combines runs kind by kind. The pull
  request Action takes a `metric` input. In JavaScript and TypeScript a run
  without branches places no branch probe: Excalidraw's Vitest suite went
  from 1.23x to 1.12x a run without Supercov, its Vite build from 1.29x to
  1.19x.

**Changed**

- A JavaScript or TypeScript file's instrumented copy is the author's text
  with Supercov's code inserted, instead of the file printed again: every
  character the author wrote keeps its line, column and place in the source
  map that a project's own coverage tools read.
  A file that cannot be copied this way runs as written, unmeasured, and the
  run says so.
- Instrumenting JavaScript and TypeScript is faster than in 4.34.0: each
  transformer records the text it adds where it adds it, and the copy is the
  author's text with that text laid in, with no second walk over the
  transformed program. On a 500-file benchmark, instrumenting takes 21 ms
  against 4.34.0's 26.5 ms. Copies are byte for byte what they were, except
  that a comment between an operator's operands now stays where it was
  written.

**Fixed**

- Jest's own coverage of TypeScript compiled by ts-jest no longer counts
  Supercov's probes as the project's code (26 statements reported for a file
  of 7): a transformer's map of the instrumented copy is composed with the
  copy's own before Jest reads it, so the report is the one ts-jest gives
  without Supercov.
- Jest's own coverage report places a statement or branch that ends at its
  line's end where it does without Supercov: Jest gets a source map of the
  instrumented copy with each line's end, which Vitest, Node and c8, reading
  the copy's own map, do not.
- `runs <id> patch`, and the pull request comment, list what a test still needs on every changed line of a measured file. A JVM run counts statements as its lines, so a changed `if` in Java or Kotlin was left out even when a branch or condition on it was never shown. Each need is said once: two conditions that one test would show name that test once, and a decision the run reports per condition says it was never true once.
- A Rust module added since the last run is measured. Under
  `cargo nextest run` and `cargo test --doc`, Supercov judged what the build
  compiled before nextest or rustdoc had built anything, from the record an
  earlier build left, so a new file was excluded as "not compiled by this
  build" (88 of 184 files in one run). It now reads that record after the
  tests have run.
- A Rust statement, match arm or field gated `#[cfg(test)]` inside a
  function that is not a test is test code, as a `#[cfg(test)]` item is.
  It was counted as source where the build compiled tests and left out
  where it did not, so the runs of one project measured different totals
  and would not merge ("Cannot merge runs with different coverage
  denominators").
- A git worktree inside the project (`git worktree add`, such as an agent's
  `.claude/worktrees`) is no longer copied into the instrumented workspace.
  With twenty of them, their build outputs included, the copy took 96 GB and
  about twenty minutes. A submodule is still copied.

