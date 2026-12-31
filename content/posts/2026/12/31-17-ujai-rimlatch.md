---
title: rimlatch
date: 2026-12-31 17:35:48 +00:00
tags:
  - ujai
  - GitHub Actions
draft: false
repo: https://github.com/ujai/rimlatch
marketplace: https://github.com/marketplace/actions/rimlatch
version: v0.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `rimlatch` is a tool that locks down and verifies the attack surface of TypeScript and Cloudflare web applications by generating and comparing a lockfile against code changes. It helps prevent security regressions and provides detailed reports on any blocked or reviewed findings, aiding in maintaining secure application configurations.
---


Version updated for **https://github.com/ujai/rimlatch** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rimlatch) to find the latest changes.

## Action Summary

`rimlatch` is a tool that locks down and verifies the attack surface of TypeScript and Cloudflare web applications by generating and comparing a lockfile against code changes. It helps prevent security regressions and provides detailed reports on any blocked or reviewed findings, aiding in maintaining secure application configurations.

## What's Changed

## What's Changed
- **feat(rules):** add `AUTH003` (`review`, in `RATCHET_RULES`) for Next.js server entries that rely solely on a proxy guard (`via: "proxy"`) (#33).
- **chore(runtime):** drop EOL Node 20 (`engines.node >=22.12.0`, CI matrix `[22, 24, 26]`) (#33).
- **docs(readme):** document `AUTH003` and Next.js's December 2026 policy that `proxy.ts` / `middleware.ts` is not an authorisation boundary (#33).

## Behaviour Change Note
- **New `review` rule `AUTH003`:** fires when a new Next.js server entry (or one switching from prerendered to server-rendered) has `proxy.ts` / `middleware.ts` as its only guard, or when an existing entry drops its last `inline` or `wrapper` guard and is left with the proxy alone (unless listed in `publicRoutes`). Under the default CLI and action configuration this exits `0`; under `fail-on-review: true` the GitHub Action exits `1` on a review-only report.
- **Unchanged:** existing proxy-only Next.js entries already in the base lock are left alone by the ratchet (no churn on unrelated PRs); Cloudflare Pages `_middleware` proxies are never flagged by `AUTH003`; lockfile `schemaVersion: 2` and policy `schemaVersion: 1` are unchanged.
- **Runtime floor:** `engines.node` moves from `>=20.12.0` to `>=22.12.0` (Node 20 reached EOL on 2026-04-30). Users still on Node 20 should pin `0.3.3`.
- **Dogfood replay:** candidate `0.4.0` `check --base origin/main` gave `PASS` (exit `0`, 0 blocking, 0 for review) in `abudzar.work`, `hairoot` and `sorvard`; `probe` of `abudzar.work`, `hairoot.my` and `sorvard.com` gave `PASS`, exit `0`.

**Full Changelog**: https://github.com/ujai/rimlatch/compare/v0.3.3...v0.4.0
