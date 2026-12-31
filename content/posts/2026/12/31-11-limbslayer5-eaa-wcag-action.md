---
title: EAA & WCAG 2.2 AA Check
date: 2026-12-31 11:09:25 +00:00
tags:
  - limbslayer5
  - GitHub Actions
draft: false
repo: https://github.com/limbslayer5/eaa-wcag-action
marketplace: https://github.com/marketplace/actions/eaa-wcag-2-2-aa-check
version: v1.5.2
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the WCAG 2.2 AA and European Accessibility Act (EAA) checks for static build output or live storefront URLs. It helps catch accessibility regressions before merge by running fast, zero-dependency checks on HTML files in `dist/`, `out/`, or `.html` directories. The action is available as a free browser extension or through npm packages, and it offers additional features like 1-click browser checks for specific languages and access to Pro Fix Packs for more comprehensive compliance solutions.
---


Version updated for **https://github.com/limbslayer5/eaa-wcag-action** to version **v1.5.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eaa-wcag-2-2-aa-check) to find the latest changes.

## Action Summary

This GitHub Action automates the WCAG 2.2 AA and European Accessibility Act (EAA) checks for static build output or live storefront URLs. It helps catch accessibility regressions before merge by running fast, zero-dependency checks on HTML files in `dist/`, `out/`, or `.html` directories. The action is available as a free browser extension or through npm packages, and it offers additional features like 1-click browser checks for specific languages and access to Pro Fix Packs for more comprehensive compliance solutions.

## What's Changed

### What changed in v1.5.2

- Synced README, JSR manifest (`jsr.json`), and CLI report upgrade links to `https://eaafixpack.com/?source=npm&tool=eaa-wcag-action&plan=solo29` so npm and GitHub Action users land directly on the matching Pro Key and Fix-Pack flow.
- Verified offline Ed25519 `EFP1` license validation across 100-page `--sitemap` batches and unbranded white-label HTML/SARIF exports (`43/43` unit tests passing, zero external dependencies).
- Hardened the npm provenance workflow so already-published versions skip cleanly without failing release checks.

### Pro Unlock & 48h Storefront Fix-Packs

- **€29 Pro Key (EFP1 offline license, 100% credited within 14d):** https://app.lava.top/products/063416d3-6ac0-4e03-95a4-da4f549d7c0c?currency=EUR&language=en
- **npm Handoff & Annual Pass (€99/yr):** https://eaafixpack.com/?source=npm&tool=eaa-wcag-action&plan=solo29
- **€290 Core Fix-Pack + EFP1 Key:** https://app.lava.top/products/a9f11b46-976e-4b81-9e6d-beeff7492faf?currency=EUR&language=en
- **€590 Agency White-Label Fix-Pack:** https://app.lava.top/products/3a2131be-9d62-4b68-8438-37de03adea63?currency=EUR&language=en
- **B2B SEPA / ACH VAT Invoice (EasyStaff):** https://eaafixpack.com/agency-whitelabel-eaa.html?source=npm or email `alexey@eaafixpack.com`
