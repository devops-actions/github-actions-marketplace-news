---
title: agentfile-lint
date: 2026-12-07 06:49:31 +00:00
tags:
  - Will413028
  - GitHub Actions
draft: false
repo: https://github.com/Will413028/agentfile-lint
marketplace: https://github.com/marketplace/actions/agentfile-lint
version: v0.17.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The agentfile-lint action is a linter for agent instruction files that ensures consistency across repositories. It checks for file size limits, truncated instructions, broken references, and configuration issues and exits with an error code for each violation. It also supports custom rules and configuration options for more detailed checks. The tool uses PyYAML to parse the TOML configuration and provides a clear summary of linting findings.
---


Version updated for **https://github.com/Will413028/agentfile-lint** to version **v0.17.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentfile-lint) to find the latest changes.

## Action Summary

The agentfile-lint action is a linter for agent instruction files that ensures consistency across repositories. It checks for file size limits, truncated instructions, broken references, and configuration issues and exits with an error code for each violation. It also supports custom rules and configuration options for more detailed checks. The tool uses PyYAML to parse the TOML configuration and provides a clear summary of linting findings.

## What's Changed

### Changed (breaking)

- Soft line-count rules (`R1b` 200 lines on `AGENTS.md`/`CLAUDE.md`, `S2` 500 lines on `SKILL.md`), `R3a` (`test-names`), and `GEMINI.md` 24,000-byte limits under `R1a` are now `off` by default in `preset:default` and enabled at `error` in `preset:strict` (`S2` is also enabled in `preset:agentskills`; `R1a` in `preset:default` still checks `**/.agents/rules/*.md` at 24,000 bytes).
- `R3a` Go test regex tightened from `Test[A-Z0-9_][A-Za-z0-9_]*` to `Test[A-Z][A-Za-z0-9_]*` so naming prefixes such as `Test_` are not matched.
- `X4` (`codex-skills`) now requires boolean `enabled` on every `[[skills.config]]` entry and makes `path` optional (matching `codex-cli 0.167.0`).
- `G3` (`agy-hooks-handlers`) now accepts `"prompt"` handlers (requiring non-empty `prompt`) alongside `"command"` handlers and rejects unsupported hook `type` values such as `"http"` (matching `agy 1.5.25` behavior).

### Changed

- `R1c` (`path-bytes`) default limit entry sets `codex_config = true`, reading a positive `project_doc_max_bytes` from `.codex/config.toml` when present instead of assuming 32,768 bytes.
- Faster repository scans: `R3a` (`testnames.py`) scans instruction files first and skips test-file reads when no candidate test tokens appear, and `discover.py` caches exact/suffix glob filters.

### Fixed

- Corrected documentation in `README.md` (`D3` default 1,500 chars, `.claude/agents/` scope, and `X1`–`X4` scope) and `docs/rules.md` (`R1a`, `D1`–`D4`, `X1`–`X4`, `G1`–`G5`, and re-read dates).
