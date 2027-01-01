---
title: FakturaKit German E-Invoice Validator (ZUGFeRD & XRechnung)
date: 2027-01-01 19:01:14 +00:00
tags:
  - zsqo
  - GitHub Actions
draft: false
repo: https://github.com/zsqo/stripe-zugferd-xrechnung-validator
marketplace: https://github.com/marketplace/actions/fakturakit-german-e-invoice-validator-zugferd-xrechnung
version: v1.0.4
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  The GitHub Action automates the validation of German B2B electronic invoices in formats like ZUGFeRD and XRechnung using FakturaKit, a high-performance invoice validator. It solves issues related to compliance and ensures that invoices meet specific mandates such as the Germany 2027 e-invoice mandate. The action supports validation, rendering, and generating compliant invoices, making it useful for developers and AI coding agents.
---


Version updated for **https://github.com/zsqo/stripe-zugferd-xrechnung-validator** to version **v1.0.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fakturakit-german-e-invoice-validator-zugferd-xrechnung) to find the latest changes.

## Action Summary

The GitHub Action automates the validation of German B2B electronic invoices in formats like ZUGFeRD and XRechnung using FakturaKit, a high-performance invoice validator. It solves issues related to compliance and ensures that invoices meet specific mandates such as the Germany 2027 e-invoice mandate. The action supports validation, rendering, and generating compliant invoices, making it useful for developers and AI coding agents.

## What's Changed

## What's New in v1.0.4 (2026-12-31)

### 1. 100% KoSIT XRechnung 3.0.2 Differential Fuzzer Parity (`874/874` Cases)
- Expanded differential compliance test corpus against official **KoSIT Validator 1.6.3** to **874 cases (`100%` parity)**, adding deterministic `<15 ms` enforcement for `BR-CO-18`, `BR-O-02/11/12`, `BR-29/30`, `BR-33/38/42/44`, `PEPPOL-EN16931-R053/R054`, and UN/CEFACT CII D16B XSD element sequence rules.

### 2. Official MCP Registry Dual-Namespace `v1.0.4` (`npm` + `GHCR Docker/OCI`)
- **`com.fakturakit/stripe-zugferd-xrechnung-erechnung` (`v1.0.4`, npm)**:
  ```bash
  claude mcp add fakturakit -- npx -y fakturakit@1.0.4 mcp
  ```
- **`io.github.zsqo/fakturakit` (`v1.0.4`, GHCR OCI Container)**:
  ```bash
  docker run -i --rm ghcr.io/zsqo/stripe-zugferd-xrechnung-validator:1.0.4
  ```

### 3. Native Shopify, WooCommerce & Chargebee CSV Mapping + Agent Skill `v1.0.4`
- `fakturakit@1.0.4` on npm auto-maps unmodified **Shopify Orders CSV**, **WooCommerce Order Export CSV** (normalizing refunds into positive GoBD `TypeCode 381` credit notes), and **Chargebee Invoices CSV** into `ZUGFeRD 2.3.2 (ISO 19005-3 PDF/A-3b)` and `XRechnung 3.0.2`.
- Updated Agent Skill `skills/german-erechnung-zugferd-xrechnung/SKILL.md` to `v1.0.4` (`npx skills add zsqo/stripe-zugferd-xrechnung-validator`).
- GitHub Action users on `uses: zsqo/stripe-zugferd-xrechnung-validator@v1` (or `@v1.0.4`) automatically receive `v1.0.4`.
- **Signed Windows Desktop Installer & Air-Gapped Portable Bundle**: remain pinned at [Release v1.0.0](https://github.com/zsqo/stripe-zugferd-xrechnung-validator/releases/tag/v1.0.0) (`SHA-256: E52742886CAB2326EC6121A4A2067E57BB7F85753831D1224B179BADFF45E782`).
