---
title: healgate — Playwright Failure Triage
date: 2026-12-29 11:43:15 +00:00
tags:
  - ProMehedi
  - GitHub Actions
draft: false
repo: https://github.com/ProMehedi/healgate
marketplace: https://github.com/marketplace/actions/healgate-playwright-failure-triage
version: v0.3.1-action
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  **healgate** automates AI-driven Playwright testing with a deterministic Pre-Heal Gate. It creates pre-tested Playwright tests once using AI, allows visual or code editing in Studio, runs them locally or CI without vendor lock-in, and blocks self-healing fake errors to expose real app bugs. The tool ensures accurate test outcomes by verifying evidence and preventing accidental changes.
---


Version updated for **https://github.com/ProMehedi/healgate** to version **v0.3.1-action**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/healgate-playwright-failure-triage) to find the latest changes.

## Action Summary

**healgate** automates AI-driven Playwright testing with a deterministic Pre-Heal Gate. It creates pre-tested Playwright tests once using AI, allows visual or code editing in Studio, runs them locally or CI without vendor lock-in, and blocks self-healing fake errors to expose real app bugs. The tool ensures accurate test outcomes by verifying evidence and preventing accidental changes.

## What's Changed

## [0.3.1] - 2026-12-29

### Added

- **Live execution console & Watch browser toggle (`@healgate/studio`):**
  - Inline live Playwright output console, spinning **Running...** state, pass/fail completion summary, toast notification, and **Inspect run →** shortcut directly inside **Flows** and **Runs & Triage**.
  - Added **Watch browser** toggle next to **Run ($0)** in **Flows** and **Re-run ($0)** in **Runs & Triage**.
- **Compact Settings redesign (`@healgate/studio`):**
  - Replaced stacked vertical Settings cards with a compact 2-column layout (grouped sub-navigation rail, hairline-divided inline rows, tabbed BYOK provider keys with live configured status dots, and segmented scope/theme controls).
- **Project Switcher deletion (`@healgate/studio`):**
  - Added an inline remove button with confirmation modal (including optional `~/.healgate/workspaces` cleanup for URL workspaces) directly inside the Project Switcher dropdown.
- **Observation-only `waitForContent` tool & `nth` disambiguation:**
  - Lets the AI browser explorer wait for async SPA hydration/content without emitting `waitForTimeout()` into compiled Playwright specs.
  - Supports explicit `nth` indices only when disambiguating strict-mode collisions on repeated controls.

### Fixed

- **SPA hydration settling & ARIA snapshot truncation (`@healgate/studio`):**
  - Waits for client hydration and in-flight `document`/`script`/`xhr`/`fetch` requests to settle after `goto()` and interactions instead of snapshotting splash screens at `domcontentloaded`.
  - Preserves both head and tail (plus visible `[role="dialog"]` content) when bounding large ARIA snapshots (`16,000` chars) so floating cart bars and bottom controls remain visible.
  - Blocked redundant same-path `goto` reloads and runaway consecutive `goto` guessing loops; raised action/navigation/remote reachability timeouts and default `maxSteps` (`35`), and emitted `test.setTimeout(60_000)` on flows with `>= 12` steps.
  - Derived the default Flow Builder starting route from `baseURL` subpaths (e.g. `https://example.com/store` → `/store`).
- **Duplicate flow name protection:**
  - Blocks duplicate flow names (case-insensitive, whitespace-normalized, and slug-aware) inline in Flow Builder, before spending AI tokens in `createFlowFromPrompt`, and with HTTP `409` on `POST /api/flows/create` and `PUT /api/flows/:slug`.
  - Disambiguates both slug and display name when AI auto-generates a colliding flow name.
