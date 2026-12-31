---
title: Gripm Playbook Audit
date: 2026-12-31 10:26:48 +00:00
tags:
  - pablojavierrodriguez
  - GitHub Actions
draft: false
repo: https://github.com/pablojavierrodriguez/gripm-playbook
marketplace: https://github.com/marketplace/actions/gripm-playbook-audit
version: v3.5.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The Gripm Playbook is a GitHub Action that automates various checks to prevent common coding shortcuts and improve code quality. It includes deterministic anti-slop gates, audit the health of the repository, detect bloat in instruction files, enforce Git hooks, check file modularity, and perform UX & accessibility audits. The action also provides optional features like backlog governance and agile role skills, with these capabilities being opt-in.
---


Version updated for **https://github.com/pablojavierrodriguez/gripm-playbook** to version **v3.5.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gripm-playbook-audit) to find the latest changes.

## Action Summary

The Gripm Playbook is a GitHub Action that automates various checks to prevent common coding shortcuts and improve code quality. It includes deterministic anti-slop gates, audit the health of the repository, detect bloat in instruction files, enforce Git hooks, check file modularity, and perform UX & accessibility audits. The action also provides optional features like backlog governance and agile role skills, with these capabilities being opt-in.

## What's Changed

### Added

- **Zero-Dependency Runtime UX & Mobile Browser Auditor (`playbook audit --url` / `--cmd`):** Connects to any local Chrome, Chromium, Edge, Brave, or Playwright browser via native Chrome DevTools Protocol (using `globalThis.WebSocket` on Node 22+ with a built-in zero-dependency RFC 6455 fallback for Node 18/20) to verify real rendered layout invariants across a default 3-viewport matrix (`360x800` narrow Android, `375x812` iOS, `1280x800` Desktop), optional `--themes` and `--locales`, and `--screenshots <dir>`. Detects horizontal overflow, clipped text, multi-line compact buttons, sub-minimum touch targets (WCAG 2.2 SC 2.5.8 & Apple HIG), element occlusion, Material Design 3 button spacing, mobile typography legibility, and real alpha-blended WCAG 2.1 AA contrast, with monotonic baseline ratcheting (`ux-runtime-baseline.json`) and opt-in layout geometry rules in `.uxaudit.json` (`"runtime"`).
- **Declarative Interactive States for Runtime Audits (`.uxaudit.json` -> `"runtime".states`):** Define bounded UI interaction flows (`click`, `focus`, `waitForSelector`, `waitMs`) scoped by viewport, theme, or locale to audit mobile menus, modals, drawers, and focused inputs. Each state runs on a fresh navigation for full DOM isolation, captures dedicated per-state screenshots, emits clear `UX-RT-STATE-ACTION` diagnostics on selector timeouts, and ratchets independently under `<WxH>:<theme>:<locale>#<state>` baseline keys.
- **Automatic Opt-In Runtime Gate in `playbook gate`:** When a project opts in by declaring `"runtime"` inside `.uxaudit.json` (with `url` or `cmd` + `port`), `playbook gate` automatically runs the runtime UX audit as part of the Verification Pyramid while staying completely silent and zero-friction for projects without runtime configuration.

### Improved

- **Unified Public CLI Surface & Actionable DX Policy:** Simplified `playbook --help` to 5 core everyday commands (`init`, `verify`, `audit`, `gate`, `release`) while keeping all legacy aliases 100% backwards-compatible, standardized `--json` flag parity alongside `--format json` across all CLI subcommands, added concise 1-line remediation hints on exit-1 failures, and codified the CLI & Gate DX Policy (`.agents/rules/cli-dx-policy.md`) for future gates and tools.

---

