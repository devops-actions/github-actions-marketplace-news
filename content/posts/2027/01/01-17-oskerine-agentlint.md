---
title: Oskerine AgentLint — AGENTS.md & CLAUDE.md Linter
date: 2027-01-01 17:40:53 +00:00
tags:
  - oskerine
  - GitHub Actions
draft: false
repo: https://github.com/oskerine/agentlint
marketplace: https://github.com/marketplace/actions/oskerine-agentlint-agents-md-claude-md-linter
version: v0.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **agentlint** is a tool that checks `AGENTS.md`, `CLAUDE.md` and `SKILL.md` files, identifying issues like broken paths, nonexistent commands, duplicate rules, contradictory instructions, and token-budget waste. It runs as a zero-dependency CLI and GitHub Action for Node.js and Python projects, ensuring deterministic static checks against the actual files on disk.
---


Version updated for **https://github.com/oskerine/agentlint** to version **v0.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oskerine-agentlint-agents-md-claude-md-linter) to find the latest changes.

## Action Summary

**agentlint** is a tool that checks `AGENTS.md`, `CLAUDE.md` and `SKILL.md` files, identifying issues like broken paths, nonexistent commands, duplicate rules, contradictory instructions, and token-budget waste. It runs as a zero-dependency CLI and GitHub Action for Node.js and Python projects, ensuring deterministic static checks against the actual files on disk.

## What's Changed

Fewer false positives for example paths, monorepos, commands, template files, and repeated labels in both the Python and Node.js implementations.

- **Path checks (`AGL-PATH-001`)**: ignore placeholder and example paths (`path/to/...`, `foo.test.ts`, `example.py`, `kebab-case.ts`, `YourService.node.ts`, `memory/YYYY-MM-DD.md`), URL schemes, domain-qualified module paths, npm dependency subpath imports, git branch patterns, Tailwind opacity utilities, all-caps slash lists, function arity notation, and paths under removed or deprecated sections.
- **Monorepos**: resolve workspace-relative paths across `package.json` workspaces, `pnpm-workspace.yaml`, `go.work`, `Cargo.toml` workspaces, and nested project manifests.
- **Ambiguous bare filenames (`AGL-PATH-002`)**: resolve bare filenames unambiguously when a matching file sits in the same directory as the instruction file, and skip generic or plural prose mentions.
- **Package scripts (`AGL-CMD-001`)**: ignore prose mentions of package managers, direct script file execution (`bun run server.ts`), and local CLI binaries invoked via `run` (`tsc`, `changeset`, and similar tools).
- **Template files and duplicates**: skip token-budget and missing-path checks on template files under `templates/` directories, and skip repeated structural lead-in labels and short metadata badges in `AGL-DUP-001`.

