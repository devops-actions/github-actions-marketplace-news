---
title: healgate — Playwright Failure Triage
date: 2027-01-01 02:19:49 +00:00
tags:
  - ProMehedi
  - GitHub Actions
draft: false
repo: https://github.com/ProMehedi/healgate
marketplace: https://github.com/marketplace/actions/healgate-playwright-failure-triage
version: v0.4.0-action
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  **Purpose:** Automates deterministic testing with AI-driven Playwright tests. It blocks fake self-healing by preventing test failures from hiding real bugs, compiles tests once via AI, and runs them locally or in CI without relying on LLM calls. The Pre-Heal Gate ensures that only diff-proven UI drifts are healed, allowing for zero vendor lock-in.
---


Version updated for **https://github.com/ProMehedi/healgate** to version **v0.4.0-action**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/healgate-playwright-failure-triage) to find the latest changes.

## Action Summary

**Purpose:** Automates deterministic testing with AI-driven Playwright tests. It blocks fake self-healing by preventing test failures from hiding real bugs, compiles tests once via AI, and runs them locally or in CI without relying on LLM calls. The Pre-Heal Gate ensures that only diff-proven UI drifts are healed, allowing for zero vendor lock-in.

## What's Changed

## [0.4.0] - 2026-12-31

### Added

- **"Sign In Once" authenticated testing (`storageState`) across Studio & CLI:**
  - Local auth session store (`.healgate/auth/<profile>.json`, atomic `0600` writes, auto-`.gitignore` protection, zero secret leakage in public status APIs) with registrable-host cookie filtering so third-party OAuth/SSO cookies (Google, GitHub, Okta, etc.) stay out of project files.
  - Headed Chromium capture controller (`POST /api/auth/capture/{start,save,cancel}`, `GET /api/auth`, `DELETE /api/auth`) with `409` mutex guards and automatic cleanup on manual window close or server shutdown.
  - `healgate auth <login|status|clear>` CLI subcommand plus `--no-auth` on `healgate run` and `healgate create`.
  - Studio **Settings → Auth Session** card (with 2-click Clear confirmation and copyable custom `playwright.config.ts` snippet when needed), clickable **Session** indicator in the sidebar, and **Use saved session** toggle in Flow Builder.
  - Logged-out flows compiled with `useAuth: false` emit standard Playwright `test.use({ storageState: { cookies: [], origins: [] } })` so authenticated and logged-out specs coexist cleanly in Studio and CI.
- **Multi-flow & Run-all execution on the Flows page & CLI (`@healgate/studio`):**
  - Added **Run all (N) · $0** and multi-select checkboxes (**Select all**, **Clear**, and **Run selected (K) · $0**) on the **Flows** page to run multiple selected flows or the entire suite in a single `$0`-token Playwright invocation.
  - Extended `POST /api/run` (`{ flows: string[] }`), `RunRecord` (`flowSlugs`, `specFilters`), **Runs & Triage** Re-run, and `healgate run [flow-or-spec...]` to accept and track multiple flow targets cleanly.
- **Ambiguous DOM & strict-mode colliding labels (`@healgate/gatekeeper`):**
  - Surfaces exact matched DOM labels when failing closed to `UNKNOWN` on near-duplicate controls or Playwright strict-mode collisions.
- **Cancellable SSE Flow Builder & Playwright runs:**
  - Propagates `AbortSignal` on client disconnect / **Stop** button click to immediately halt BYOK AI exploration and terminate spawned Playwright runs.

### Security

- Hardened local Studio HTTP server against DNS rebinding and cross-localhost CSRF by enforcing strict `Host` and exact-port `Origin` validation, requiring a per-launch random `X-Healgate-Session` token (constant-time verified) on all mutating `/api/*` endpoints, and adding `X-Frame-Options: DENY`, `Content-Security-Policy: frame-ancestors 'none'`, `X-Content-Type-Options: nosniff`, and `Referrer-Policy: no-referrer`.
- Blocked git option/flag injection on `--base-ref` and CI base-ref environment variables (`isSafeGitRefName` + `--end-of-options`).
- Strengthened `validateRewrittenSpec` to block concatenation bypasses, `require()`, dynamic `import()`, `process.*` internals, `globalThis` lookups, and unauthorized AI imports.

### Fixed

- Fixed `healgate auth login` CLI exit-code race where a successful save triggered `onClosed` and exited `1`.
- Prevented stale `.gatekeeper/latest.json` triage bleed when a Playwright run exits before writing fresh bundles, and refreshed `latest.json` on clean passing runs.
- Fixed `DELETE /api/flows/:slug?deleteSpec=true` returning `404` on untracked existing spec files.
- Synced persisted `steps[]` in `.healgate/flows/<slug>.json` on 1-click `UI_DRIFT` apply and hardened backtick template-literal escaping.
- Fixed mobile (`390px`) Studio top-bar clipping, aligned responsive shell breakpoint (`48rem`) with Tailwind `md:`, added mobile theme toggle, `prefers-reduced-motion` support, single-`<h1>` modal semantics, WCAG 2.5.8 target height on the sidebar Session button, and route-level code splitting for faster initial Studio loads.
- Fixed GitHub Action PR comment truncation so truncated reports always close open Markdown fences and `<details>` blocks.
- Added friendly Node.js `>= 22` guard in `healgate` CLI Studio dispatcher, excluded `.js.map` files from published npm tarballs, updated `@healgate/studio`'s `healgate` dependency to `>=0.3.1 <1.0.0`, and removed unused 23.4 MB media binaries from `docs/assets/`.
