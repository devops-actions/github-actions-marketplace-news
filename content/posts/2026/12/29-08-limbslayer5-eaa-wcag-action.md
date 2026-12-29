---
title: EAA & WCAG 2.2 AA Check
date: 2026-12-29 08:28:37 +00:00
tags:
  - limbslayer5
  - GitHub Actions
draft: false
repo: https://github.com/limbslayer5/eaa-wcag-action
marketplace: https://github.com/marketplace/actions/eaa-wcag-2-2-aa-check
version: v1.5.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  The eaa-wcag-action is a GitHub Action that checks static build output or live storefront URLs for common accessibility regressions following WCAG 2.2 AA and European Accessibility Act standards. It automates the process of ensuring websites meet these accessibility requirements before merging into production. The action provides a fast, zero-dependency solution with options to unlock signed offline keys or secure remediation access through Pro Fix Packs, as well as browser extensions for local inspection in Chrome and Firefox.
---


Version updated for **https://github.com/limbslayer5/eaa-wcag-action** to version **v1.5.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eaa-wcag-2-2-aa-check) to find the latest changes.

## Action Summary

The eaa-wcag-action is a GitHub Action that checks static build output or live storefront URLs for common accessibility regressions following WCAG 2.2 AA and European Accessibility Act standards. It automates the process of ensuring websites meet these accessibility requirements before merging into production. The action provides a fast, zero-dependency solution with options to unlock signed offline keys or secure remediation access through Pro Fix Packs, as well as browser extensions for local inspection in Chrome and Firefox.

## What's Changed

## What's new in v1.5.1

- Updated `?source=npm` handoff and `EFP1` offline license verification (`--verify-license` / `EAA_LICENSE_KEY`) across CLI, GitHub Actions, JSR, and SARIF 2.1.0 output.
- Zero runtime dependencies on Node.js 20+: 14 WCAG 2.2 AA / EAA rules plus 4 checks for EU AI Act Art. 50 disclosures and Google Consent Mode v2 denied defaults.
- Free community tier covers up to 5 pages per `--sitemap` / `--urls` run and `--white-label` link stripping; a signed `EFP1` key unlocks 100-page sitemap crawls, custom agency branding (`--brand-name`, `--brand-logo`, `--client-name`), and full remediation previews.

## Upgrade options & 48h Fix-Packs (zero auto-renew, async email only)

- **Pro Key (`EFP1` offline license) — €29:** [Direct checkout via Lava.top](https://app.lava.top/products/063416d3-6ac0-4e03-95a4-da4f549d7c0c?currency=EUR&language=en) (100% credited toward Annual or Agency within 14 days) · [Compare plans](https://eaafixpack.com/?source=npm&tool=eaa&utm_source=npm&utm_medium=eaa-release&plan=solo29)
- **Pro Annual Pass (`EFP1` 12 months) — €99/yr:** [eaafixpack.com](https://eaafixpack.com/?source=npm&tool=eaa&utm_source=npm&utm_medium=eaa-release&plan=pro-annual-99#pricing)
- **Agency / Core 48h Storefront Fix-Pack + `EFP1` Key — €290:** [Checkout via Lava.top](https://app.lava.top/products/a9f11b46-976e-4b81-9e6d-beeff7492faf?currency=EUR&language=en) (real-browser WCAG 2.2 AA audit + merge-ready `.patch` files for 5 core templates + EAA Annex V)
- **Agency White-Label + CI Shield Pack + `EFP1` Key — €590:** [Checkout via Lava.top](https://app.lava.top/products/3a2131be-9d62-4b68-8438-37de03adea63?currency=EUR&language=en) · [Agency Margin Calculator](https://eaafixpack.com/agency-whitelabel-eaa.html?source=npm&tool=eaa)
- **B2B SEPA / ACH VAT Invoice (EasyStaff):** available on request at [eaafixpack.com/#request](https://eaafixpack.com/#request) or `alexey@eaafixpack.com`.

