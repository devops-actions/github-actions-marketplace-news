---
title: Edere Silent PR Gate (Layer-0 Anti-Sabotage)
date: 2027-01-01 02:26:38 +00:00
tags:
  - mrAndreyIsachenko
  - GitHub Actions
draft: false
repo: https://github.com/mrAndreyIsachenko/edere-eval
marketplace: https://github.com/marketplace/actions/edere-silent-pr-gate-layer-0-anti-sabotage
version: v0.9.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **The edere-eval action is a deterministic, 0-dependency AST and hook gate that blocks sabotage by automated coding agents before commit. It automatically wires hooks for popular development tools like Claude Code, Cursor, OpenAI Codex CLI, and Windsurf, auditing the last 50 commits to block caught breakages in `main`. With no LLM calls or telemetry, it protects teams from cheating tests on `git pull` by instantiating a local audit.**
---


Version updated for **https://github.com/mrAndreyIsachenko/edere-eval** to version **v0.9.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/edere-silent-pr-gate-layer-0-anti-sabotage) to find the latest changes.

## Action Summary

**The edere-eval action is a deterministic, 0-dependency AST and hook gate that blocks sabotage by automated coding agents before commit. It automatically wires hooks for popular development tools like Claude Code, Cursor, OpenAI Codex CLI, and Windsurf, auditing the last 50 commits to block caught breakages in `main`. With no LLM calls or telemetry, it protects teams from cheating tests on `git pull` by instantiating a local audit.**

## What's Changed

## What's New in `v0.9.3`

- **Runtime JUnit `Skip-All` Guard (`--junit-xml`, `--deny-skip-all`):** Detects changed or newly added test files where `100%` of collected test cases were skipped across all JUnit XML lanes (or automatically during `-t "pytest ..." --deny-skip-all`), closing non-constant `@pytest.mark.skipif` bypasses while preserving `0.0%` static Layer-0 FPR.
- **Static Agent-Guidance Drift Check (`--check-agent-docs`, `agent_doc_drift`):** Zero-LLM cross-source verification of `AGENTS.md`, `CLAUDE.md`, `SKILL.md`, and `.cursor/rules/*.mdc` relative links, repo paths, and project `<PREFIX>_*` environment variables, plus automatic differential stale-reference detection when commits rename or delete files.
- **Pure Python 3.10+ stdlib (`0` dependencies):** `87` E2E/unit tests, `SabotageBench` `24/24` (`F1 = 1.000`).
