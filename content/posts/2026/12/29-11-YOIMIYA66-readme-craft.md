---
title: readme-craft Lint
date: 2026-12-29 11:46:33 +00:00
tags:
  - YOIMIYA66
  - GitHub Actions
draft: false
repo: https://github.com/YOIMIYA66/readme-craft
marketplace: https://github.com/marketplace/actions/readme-craft-lint
version: v1.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `readme-craft` is a comprehensive tool that automates the creation of high-quality READMEs for open-source projects. It solves common issues such as outdated badges, dark mode compatibility, and excessive image sizes by providing templates, linting rules, and an interactive GitHub Pages studio for generating professional-looking READMEs with minimal dependencies. The tool includes a zero-dependency stdio MCP server, a cross-CLI Agent Skill, and a Composite GitHub Action to streamline the README generation process, making it easier for developers to maintain consistent and well-structured documentation across various repositories.
---


Version updated for **https://github.com/YOIMIYA66/readme-craft** to version **v1.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/readme-craft-lint) to find the latest changes.

## Action Summary

`readme-craft` is a comprehensive tool that automates the creation of high-quality READMEs for open-source projects. It solves common issues such as outdated badges, dark mode compatibility, and excessive image sizes by providing templates, linting rules, and an interactive GitHub Pages studio for generating professional-looking READMEs with minimal dependencies. The tool includes a zero-dependency stdio MCP server, a cross-CLI Agent Skill, and a Composite GitHub Action to streamline the README generation process, making it easier for developers to maintain consistent and well-structured documentation across various repositories.

## What's Changed

## What's New in v1.7.0

### Live Scorer Flagship Redesign, Compare Mode (`A vs B`) & Open Graph Cards
- **Audit Hero Summary Card**: Radial score ring, color-coded grade pill, safe external GitHub link, Live vs. Preview badge, Stars/License/Branch/README/SVG metadata pills, and staged fetch progress.
- **Head-to-Head Compare Mode (`A vs B`)**: Side-by-side 6-dimension delta table with winner highlights, Markdown export, and shareable `?tab=score&repo=owner/a&compare=owner/b` deep-links, plus 6 curated open-source quick-sample benchmarks.
- **Expandable Dimension Breakdown & 1-Click Fix Copy**: Collapsible `<details>` rows revealing passed/partial/missed sub-checks (with Expand/Collapse All toggle) and inline 1-click Copy Command buttons on every Top Fix card.
- **Social Preview & Interaction Polish**: Added `site/social-preview.png` (`1280×640`) with full `og:image` / `twitter:card` tags and smooth micro-interaction polish (`cubic-bezier(0.23, 1, 0.32, 1)`, `:active` feedback, hover-capable media gating, `tabular-nums`).

### One-Command CI & `pre-commit` Scaffolding (`readme-craft setup-ci`)
- Added the 16th zero-dependency CLI subcommand `readme-craft setup-ci` (`scripts/setup_ci.py`) to scaffold `.github/workflows/readme-audit.yml` (with sticky PR comments) and `.pre-commit-config.yaml` using safe non-clobbering defaults (`--dry-run`, `--force`, `--only`, `--mode`, `--min-score`, `--no-pr-comment`, `--json`).

### Zero-Dependency Studio Tests & Zero-Warning Packaging
- Added 8 `node --test` behavioral and security assertions (`tests/test_studio.mjs`) wired into GitHub Actions CI (`studio-tests` job).
- Upgraded `pyproject.toml` (`setuptools>=77`, SPDX `license = "MIT"`, `license-files = ["LICENSE"]`, explicit package layout) for zero setuptools deprecation or discovery warnings during wheel builds.

### Install / Upgrade
```bash
pip install -U readme-craft-kit
# or zero-install one-shot run:
uvx --from readme-craft-kit readme-craft score .
```

**Full Changelog**: https://github.com/YOIMIYA66/readme-craft/compare/v1.6.0...v1.7.0

