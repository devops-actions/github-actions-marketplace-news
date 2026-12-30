---
title: CartParity quote check
date: 2026-12-30 09:50:20 +00:00
tags:
  - autominhlinh
  - GitHub Actions
draft: false
repo: https://github.com/autominhlinh/cartparity
marketplace: https://github.com/marketplace/actions/cartparity-quote-check
version: v0.11.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  **CartParity** is an automated tool designed to verify the discount calculation for e-commerce carts during checkout. It compares expected and actual discount amounts against a promised price, providing clear feedback on whether the customer received the advertised discount. The action helps identify discrepancies between promised and actual discounts, aiding in store management and customer satisfaction by ensuring accurate pricing calculations.
---


Version updated for **https://github.com/autominhlinh/cartparity** to version **v0.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cartparity-quote-check) to find the latest changes.

## Action Summary

**CartParity** is an automated tool designed to verify the discount calculation for e-commerce carts during checkout. It compares expected and actual discount amounts against a promised price, providing clear feedback on whether the customer received the advertised discount. The action helps identify discrepancies between promised and actual discounts, aiding in store management and customer satisfaction by ensuring accurate pricing calculations.

## What's Changed

[Try the $95 example](https://autominhlinh.github.io/cartparity/kit.html) · [Integration guide](https://github.com/autominhlinh/cartparity/blob/v0.11.0/KIT.md)

A shopper loses $5 in savings and gets $5 off shipping. Can your tests spot the change when the total stays the same?

- Run `npx cartparity@0.11.0 doctor` to look for local platform and test runner signals.
- Run `npx cartparity@0.11.0 init quote` in a fresh folder. Then run `npx cartparity@0.11.0 verify-fix cartparity-quote/evidence.json --html report.html`. Keep reports with amounts private.
- Choose a starter for Medusa, Saleor, Vendure, Hydrogen, WooCommerce or a generic quote. Preview with --dry-run. Use --ci for names only.
- Agents can check a stripped before/after pair with the read-only MCP tool verify_checkout_fix. An incomplete retest or an unproven failure needs review.

The examples use synthetic observations. Selected Medusa, Saleor and Vendure modules were tested locally. No live order, payment or upstream endorsement. Verify downloads with SHA256SUMS.txt.
