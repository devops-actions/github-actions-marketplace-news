---
title: readme-craft Lint
date: 2026-12-29 08:30:59 +00:00
tags:
  - YOIMIYA66
  - GitHub Actions
draft: false
repo: https://github.com/YOIMIYA66/readme-craft
marketplace: https://github.com/marketplace/actions/readme-craft-lint
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `readme-craft` automates the creation of high-conversion, timeout-free GitHub READMEs by providing a suite of tools and capabilities to streamline the process of generating well-designed and SEO-friendly READMEs. It solves problems related to outdated templates, broken links, inefficient workflows, and out-of-sync bilingual content. Key features include an interactive Studio for scanning facts, scaffolding templates, exporting Archify diagrams, and applying strict linting rules.
---


Version updated for **https://github.com/YOIMIYA66/readme-craft** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/readme-craft-lint) to find the latest changes.

## Action Summary

`readme-craft` automates the creation of high-conversion, timeout-free GitHub READMEs by providing a suite of tools and capabilities to streamline the process of generating well-designed and SEO-friendly READMEs. It solves problems related to outdated templates, broken links, inefficient workflows, and out-of-sync bilingual content. Key features include an interactive Studio for scanning facts, scaffolding templates, exporting Archify diagrams, and applying strict linting rules.

## What's Changed

### Added
- **M0 — Ground-Truth Repo Scanner & Local Toolchain Doctor (`scripts/scan_repo.py`, `scripts/doctor.py`)**:
  - Added `readme-craft scan` (`scripts/scan_repo.py`) to extract strictly repo-evidenced metadata (`pyproject.toml`, `package.json`, `Cargo.toml`, `go.mod`, `LICENSE`, `git remote`, CI workflows, version, install channels, and optional safe `--probe-cli` `--help` inspection).
  - Added `readme-craft doctor` (`scripts/doctor.py`) to audit Python, `git`, `gh`, `ffmpeg`, `vhs`, `archify`, headless Chrome/Chromium/Edge/`rsvg-convert`/`resvg`/`inkscape` PNG rasterizers, and API key readiness (`--json` supported).
  - Upgraded `readme-craft init` (`scripts/init_readme.py`) with `--interactive` guided wizard pre-filled from `scan_repo.py`.
- **M1 — Frameless Brand Marks, 4-Asset Brand Kit, PNG Social Preview & Banner Engine (`scripts/make_icon.py`, `scripts/make_banner.py`)**:
  - Added `--icon-mode {brand-mark,mono-geek,app-icon}` to `make_icon.py` separating frameless README Brand Marks (`fill="none"`) from OS-dock Squircle App Icons, plus `--kit-dir` (4-asset export: `brand-mark-{light,dark,mono}.svg`, `app-icon-{light,dark}.svg`, `lockup-{light,dark}.svg`, `social-preview.svg`), `1280×640` PNG rasterization (`--rasterize-png` / `--social-preview-png` / `--png-scale`), and upgraded `128/32/16px` + `brightness(0)` B&W silhouette QA in `--gallery-html`.
  - Added `readme-craft banner` (`scripts/make_banner.py`) generating `< 10 KB` dual-theme Hero Cover Banners (`editorial-glass`, `blueprint-grid`, `minimal-mono`, `signal-wave`; `--lang en|zh`), transparent `4:1` Lockups, CSS-animated Install Pills (`prefers-reduced-motion` compliant), uniform `270×94` Sponsor Cards (including `--placeholder` dashed CTA), and 2× Retina `--html-to-png` snapshots.
- **M2 — 7th Template (`portal-minimal`) & 14 New Drop-In Blocks (`templates/`)**:
  - Added bilingual `templates/portal-minimal/` (`README.md` + `README.zh-CN.md`, paired with Archify `editorial` preset) for mature projects delegating full docs to a dedicated website.
  - Added 14 new blocks in `templates/blocks/`: `ai-model-zoo-citation.md`, `bento-grid-dual-theme.md`, `cloud-deploy-bar.md`, `cross-platform-install-repology.md`, `direct-download-table.md`, `ecosystem-family-table.md`, `folded-news-timeline.md`, `honest-comparison-matrix.md`, `kpi-stat-strip.md`, `mcp-install-bar.md`, `selfhosted-demo-router.md`, `sponsor-grid.md`, `supply-chain-trust.md`, and `sync-readme.yml`.
- **M3 — Marker-Driven Sync, `.all-contributorsrc` Types & Animated WebP/MP4 (`scripts/sync_readme.py`, `scripts/make_contributors.py`, `scripts/make_gif.py`)**:
  - Added `readme-craft sync` (`scripts/sync_readme.py`) to refresh `<!-- readme-craft:<section>:start/end -->` blocks (`toc`, `badges`, `install`, `contributors`, `star-history`) with `--only`, `--dry-run`, `--check`, and `--json`, paired with PR-safe `templates/blocks/sync-readme.yml`.
  - Upgraded `make_contributors.py` with `--merge-extra` (supports `.all-contributorsrc` and custom JSON), `--show-types` clean-room SVG contribution pills, and `--emit-markdown` GFM table emitter.
  - Upgraded `make_gif.py` with `--format {gif,webp,mp4}` for animated `libwebp` and GitHub-native H.264 MP4 output.
- **M4 — Linter Rules, Project Config & Inline Suppressions (`scripts/lint_readme.py`, `readme_craft/cli.py`)**:
  - Expanded `readme-craft` CLI to all 12 subcommands (`scan`, `init`, `badges`, `icon`, `banner`, `gif`, `contributors`, `star-history`, `archify`, `sync`, `lint`, `doctor`).
  - Added `.readme-craft.json` & `[tool.readme-craft]` (`pyproject.toml`) config loading plus inline `<!-- readme-craft-disable[-next-line] ... -->` / `<!-- readme-craft-enable ... -->` suppressions.
  - Added new lint checks: `badge/shields-base64`, `badge/flaky-external`, `link/custom-uri-stripped`, `link/deprecated-redirect`, `prose/hardcoded-stars`, `html/unclosed-tag`, `trust/unpinned-attestation`, and `svg/missing-reduced-motion`.
- **M5 — Docs, 70-Repo Corpus & Brand Guide**:
  - Added `docs/BRAND_AND_LOGO_GUIDE.md` codifying the 4 Big-Tech & DevTools Logo consensus rules and CLI recipes.
  - Expanded `docs/README_PATTERNS_CORPUS.md` from 18 to **70 repositories** across 5 empirical cohorts mapped to all 7 templates and drop-in blocks.
  - Updated `docs/UPSTREAM_ECOSYSTEM.md` with clean-room routing (`freeze`, `agg` [GPL-3.0 external CLI only], `lychee`, `lingo.dev`, `satori`, `upstar.dev`/`trendshift.io`) and explicit warning against external serverless hero generators (`capsule-render`, `readme-typing-svg`).
  - Updated `docs/SVG_PLAYBOOK.md`, `docs/WORKFLOW.md`, `SKILL.md`, and `llms.txt`.

### Fixed
- **`scripts/init_readme.py`**: Stopped fabricating the `"Dependencies: Zero (stdlib)"` badge on `flagship-visual` and `cli-launchpad` templates when `meta["zero_deps"]` is `False`; the badge is now strictly gated on verified `scan_repo.scan_repository()` results.
- **`scripts/archify_bridge.py` & `scripts/lint_readme.py`**: Fixed `check_spec_freshness()` to scan both `.archify/*.json` and `docs/archify/*.json` (previously only `docs/archify/` was checked, missing repositories storing Archify specs in `.archify/`).
