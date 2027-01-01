---
title: SVG Terminal Generator
date: 2027-01-01 18:28:40 +00:00
tags:
  - williamzujkowski
  - GitHub Actions
draft: false
repo: https://github.com/williamzujkowski/svg-terminal
marketplace: https://github.com/marketplace/actions/svg-terminal-generator
version: v1.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The action generates animated SVG terminals using a declarative YAML config, supporting various blocks, themes, and animation capabilities. It provides an easy way to create self-contained SVGs that work in GitHub's sandbox environment. The action is also available as a GitHub Action, allowing users to automate terminal creation on schedule.
---


Version updated for **https://github.com/williamzujkowski/svg-terminal** to version **v1.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/svg-terminal-generator) to find the latest changes.

## Action Summary

The action generates animated SVG terminals using a declarative YAML config, supporting various blocks, themes, and animation capabilities. It provides an easy way to create self-contained SVGs that work in GitHub's sandbox environment. The action is also available as a GitHub Action, allowing users to automate terminal creation on schedule.

## What's Changed

## v1.5.0 — 2027-01-01 — 813 WCAG-AAA themes, 52-block audit & core rendering upgrades

- **WCAG-AAA theme catalog (`#208`)**: replace all 25 legacy hand-maintained themes with `@williamzujkowski/oklch-terminal-themes`, exposing **813 WCAG-AAA themes** (617 dark, 196 light) with a 570-theme `ansi-legible` daily rotation subset, canonical `dracula` defaults, curated 20-theme gallery showcase, and updated `svg-terminal themes [--dark|--light] [filter]` CLI.
- **Live data & Action upgrades (`#204`, `#207`)**:
  - Authenticated GraphQL byte-weighted `github-languages` supporting `orgs`, `excludeForks`, `mode`, and `exclude`.
  - Authenticated `github-stats` with 2-column layout grid.
  - New `github-token` input in `action.yml` (defaults to `${{ github.token }}`).
  - Weather location display via `formatWeatherLocation()` across `weather` and `motd`.
- **Global box right-border alignment (`#207`)**: fix `getDisplayWidth()` BMP `Emoji_Presentation` ranges and zero-width variation selectors/ZWJ, with an all-52-blocks SVG border alignment regression test.
- **Core rendering engine upgrades (`#209`)**:
  - Triple-bracket `[[[` literal `[` parsing and bounded linear `stripMarkup()`.
  - Markup-aware `wrapText()`, `breakLongWord()`, and `truncateToWidth()` so tags close and reopen cleanly across wrapped lines and ellipsis.
  - One-shot `loop: false` frame animations emit `@keyframes frame-hold-end` and `forwards` fill mode to hold on the completed final frame.
- **Full 52-block audit & polish (`#209`)**: 45 built-in blocks upgraded across rendering (`text-adventure`, `htop`, `progress-bar`, `countdown`, `matrix-rain`, `bbs-login`, `rpg-battle`, `retro-arcade`, `npm-install`, `vim-exit`, `rm-rf`, `toc`, `cowsay`), accuracy/content (`fortune`, `quote`, `uptime`, `whoami`, `finger`, `sudo-sandwich`, `segfault`), mobile responsiveness (`rpg-battle`, `github-languages`, `konami-code`, `motd`, `weather`), caching (`motd` weather via `context.useCache`), and tightened schema bounds.
- **Dependencies & CI**: upgrade `actions/setup-node@v7`, `actions/checkout@v7`, and Dependabot backlog; bump Action pin to `svg-terminal@1.5.0`.

593 tests passing (16 files); idempotent demo SVGs across desktop, mobile (360px), 20-theme gallery, and 52-block catalog.


