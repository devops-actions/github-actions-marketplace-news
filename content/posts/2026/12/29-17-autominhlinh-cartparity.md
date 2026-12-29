---
title: CartParity quote check
date: 2026-12-29 17:04:11 +00:00
tags:
  - autominhlinh
  - GitHub Actions
draft: false
repo: https://github.com/autominhlinh/cartparity
marketplace: https://github.com/marketplace/actions/cartparity-quote-check
version: v0.5.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  CartParity is a tool that compares two shopping quotes to help sellers determine if they should accept them based on various factors like service fees, discounts, and delivery methods. It automates the process of comparing quotes and highlighting discrepancies, which can be particularly useful in e-commerce scenarios where price negotiation or order acceptance are involved.
---


Version updated for **https://github.com/autominhlinh/cartparity** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cartparity-quote-check) to find the latest changes.

## Action Summary

CartParity is a tool that compares two shopping quotes to help sellers determine if they should accept them based on various factors like service fees, discounts, and delivery methods. It automates the process of comparing quotes and highlighting discrepancies, which can be particularly useful in e-commerce scenarios where price negotiation or order acceptance are involved.

## What's Changed

- [Practice in the store](https://autominhlinh.github.io/cartparity/storefront.html). Build a cart for each of 16 requests, check the final quote and see which choices are unsafe.
- Use `cartparity lab catalog`, the JavaScript API or the read-only `practice_checkout` MCP tool. Download a blank answer sheet and score an agent’s decisions offline.
- Run `cartparity lab benchmark` to compare three scripted policies. These are public training cases with no payments, live shoppers or model rankings.
- Read the [agent guide](https://github.com/autominhlinh/cartparity/blob/v0.5.0/STORE.md) and [test results](https://github.com/autominhlinh/cartparity/blob/v0.5.0/BENCHMARK.md).

The storefront HTML runs on its own. Use Node 22 or later for the CLI, MCP and skill. Check SHA256SUMS.txt before extracting downloads.

