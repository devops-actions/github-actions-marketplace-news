---
title: Setup doxyYoda
date: 2027-01-01 17:51:40 +00:00
tags:
  - HaoZeke
  - GitHub Actions
draft: false
repo: https://github.com/HaoZeke/doxyYoda
marketplace: https://github.com/marketplace/actions/setup-doxyyoda
version: v0.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action sets up a CSS Grid and Sass theme for Doxygen 1.17+ with features such as automatic dark mode, foldable inline code blocks, MathJax 3 support, and accessibility improvements. It automates the configuration of various header and footer files to enable these features seamlessly within Doxygen documentation generation.
---


Version updated for **https://github.com/HaoZeke/doxyYoda** to version **v0.4.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-doxyyoda) to find the latest changes.

## Action Summary

This GitHub Action sets up a CSS Grid and Sass theme for Doxygen 1.17+ with features such as automatic dark mode, foldable inline code blocks, MathJax 3 support, and accessibility improvements. It automates the configuration of various header and footer files to enable these features seamlessly within Doxygen documentation generation.

## What's Changed


### Added
- Self-hosted SIL OFL-1.1 variable WOFF2 fonts (`Atkinson Hyperlegible Next` and `JetBrains Mono`) under `src/styles/fonts/` and release tarball `doxyYoda/fonts/` + `doxyYoda/css/fonts/`, plus `fonts` output in `action.yml`
- `<meta name="color-scheme" content="light dark"/>` in `src/html/header.html`
- Embedded W3C WebMCP read-only tools (`src/js/webmcp.js`: `get_documentation_overview`, `list_documentation_pages`, `get_current_page_sections`) with `AbortController` and `pagehide` teardown
- Demo discovery and security artifacts: `demo/.well-known/agent-skills/index.json` (v0.2.0 with SHA-256 digest), `demo/.well-known/agent-skills/doxyyoda-theme/SKILL.md`, OpenPGP SHA512 clearsigned `demo/.well-known/security.txt`, `.nojekyll`, and `llms.txt` / `service-doc` `<link>` tags

### Changed
- Replaced Google Fonts and jsDelivr Hack `@import` URLs with self-hosted `@font-face` declarations with zero third-party font CDN requests

