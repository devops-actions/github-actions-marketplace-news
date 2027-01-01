---
title: agent-skills-doctor
date: 2027-01-01 18:36:24 +00:00
tags:
  - ravi-arnan
  - GitHub Actions
draft: false
repo: https://github.com/ravi-arnan/agent-skills-doctor
marketplace: https://github.com/marketplace/actions/agent-skills-doctor
version: v1.11.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `agent-skills-doctor` is a zero-dependency tool designed to help developers identify and manage issues related to AI coding agent skills across different harnesses (Claude Code, Cursor, etc.). It performs a health check, linter, and token auditor, identifying problems such as missing referenced companion assets, drift in skill content, and dangling symlinks. The tool provides a fast, read-only audit of all agent directories on the machine, reporting these silent failures and calculating the exact token footprint of your loaded skills catalog.
---


Version updated for **https://github.com/ravi-arnan/agent-skills-doctor** to version **v1.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-skills-doctor) to find the latest changes.

## Action Summary

`agent-skills-doctor` is a zero-dependency tool designed to help developers identify and manage issues related to AI coding agent skills across different harnesses (Claude Code, Cursor, etc.). It performs a health check, linter, and token auditor, identifying problems such as missing referenced companion assets, drift in skill content, and dangling symlinks. The tool provides a fast, read-only audit of all agent directories on the machine, reporting these silent failures and calculating the exact token footprint of your loaded skills catalog.

## What's Changed

## What's new in v1.11.0

- **Inline suppression comments**: suppress false positives per line, next line, or file with `skills-doctor-ignore`, `skills-doctor-ignore-next-line`, and `skills-doctor-ignore-file` (Markdown, `#`, and `//` comments). `hidden-unicode` cannot be suppressed inline. Suppressed counts stay visible in text and JSON outputs (`inlineSuppressedCount`).
- **Docs vs script context**: security findings now carry `context: "docs"` or `"script"` and display `(docs)` after the rule tag in text/Markdown reports while preserving existing `[rule]` bracket matching.
- **Targeted filtering (`--rule`, `--skill`)**: repeatable positive filters for auditing, reporting, and scoped `--sync`.
- **Baseline / ratchet mode (`--baseline [file]`, `--update-baseline`)**: store stable finding fingerprints in `.skills-doctor.baseline.json` so CI fails only on new issues.
- **Supply-chain lockfile (`lock` / `verify`)**: snapshot SHA-256 hashes of installed skills into `.skills-doctor.lock.json` and detect modified, missing, or added skills.
- **`unlink <skill> --from <harness|dir>`**: safely remove symlinks (supports `--dry-run`; refuses real directories without `--force`).
- **`--sync --mode copy`**: sync duplicates via atomic directory copy instead of symlinks.
- **Standalone Markdown output (`--format md`)**: clean Markdown summary table without GitHub Action annotation lines.
- **Multi-path `check [path...]` and safe `windows-path` auto-fix**: check multiple skill directories in one command and auto-normalize skill-relative backslash paths outside code fences and HTML comments.

Zero dependencies. 49/49 tests passing.
