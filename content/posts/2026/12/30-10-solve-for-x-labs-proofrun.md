---
title: ProofRun Visual Diff
date: 2026-12-30 10:14:46 +00:00
tags:
  - solve-for-x-labs
  - GitHub Actions
draft: false
repo: https://github.com/solve-for-x-labs/proofrun
marketplace: https://github.com/marketplace/actions/proofrun-visual-diff
version: v3.10.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  ProofRun automates QA tasks such as layout and mobile testing, accessibility checks, security audits, broken link detection, and social share card validation. It provides a one-click interface to check the readiness of an app and generates AI fix prompts without requiring installation or dependencies. The action runs locally using native Node 22 WebSocket and Chrome DevTools Protocol, ensuring zero runtime dependencies and cost-effective testing.
---


Version updated for **https://github.com/solve-for-x-labs/proofrun** to version **v3.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/proofrun-visual-diff) to find the latest changes.

## Action Summary

ProofRun automates QA tasks such as layout and mobile testing, accessibility checks, security audits, broken link detection, and social share card validation. It provides a one-click interface to check the readiness of an app and generates AI fix prompts without requiring installation or dependencies. The action runs locally using native Node 22 WebSocket and Chrome DevTools Protocol, ensuring zero runtime dependencies and cost-effective testing.

## What's Changed

## What's New in ProofRun v3.10.0 (25 PRs `#220`–`#244`)

### 1. Local Studio 1-Click Pre-Launch Ship Gate UI & History Hydration (`proofrun ui`, `PR #241`–`#244`)
Click **Run Ship Gate** inside Local Studio (`npx @solve-for-x-labs/proofrun ui`) to run `POST /api/ship` and inspect the interactive 5-pillar **`SHIP_READY` / `DO_NOT_SHIP`** table, collapsible Unified AI Fix Prompt, live SHA-256 Receipt Verification, PDF Certificate, Share Card SVG, and SARIF/CSV/JSON exports — with full `GET /api/ships/:runId` history switching and reload auto-hydration.

### 2. Full `proofrun-ship-check` Ecosystem Parity (`PR #220`–`#236`, `#238`–`#240`)
- Adds `proofrun-ship-check` and `proofrun-link-audit` to PBP v1 (`schemas/pbp-v1.schema.json`) and `validateProofBundle()` in `@solve-for-x-labs/proofrun/sdk`.
- Supports authenticated `--storage-state` and Slack/Discord/Teams `--webhook` (`webhookUrl` in `proofrun.config.json`) across `runShipCheck`, CLI `proofrun ship`, MCP `proofrun_ship`, GitHub Action `mode: ship`, and Local Studio `/api/ship`.
- Unifies `proofrun-ship-check` support and automatic `.proofrun/` manifest & receipt discovery across `explain`, `report`, `card`, `badge`, `notify`, `sarif`, `issue`, `pr`, `receipt`, `verify-receipt`, `portfolio`, `fix-prompt`, and Studio exports.

### 3. 30-Second Quickstart & Real `DO_NOT_SHIP` Report Preview (`PR #237`)
- Upgrades `README.md` & `README.ko.md` with an instant `npx @solve-for-x-labs/proofrun ship <url>` quickstart and real report showcase.

- **Try Live (Zero Install)**: https://solve-for-x-labs.github.io/proofrun/
- **npm**: `npx @solve-for-x-labs/proofrun@3.10.0 ship <url>`
- **Chrome Extension (MV3)**: `dist/proofrun-extension-v3.10.0.zip` attached below
- **Full Changelog**: https://github.com/solve-for-x-labs/proofrun/blob/main/CHANGELOG.md
