---
title: "Deploy Solana Devnet Preview"
date: 2027-01-02 09:53:21 +00:00
tags:
  - "0sumTX"
  - GitHub Actions
draft: false
repo: "https://github.com/0sumTX/draft-preview"
marketplace: "https://github.com/marketplace/actions/deploy-solana-devnet-preview"
version: "v1.14.4"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Draft is a GitHub Action that checks Solana programs and contracts for potential issues, such as errors in LiteSVM tests or rent estimates. It provides insights into the status of code reviews, including whether there are review blockers or if coverage is missing. Draft runs locally without requiring a wallet or deployment, making it easy to check changes before they are merged into a pull request. The action can also be used to verify release scripts and compare different versions of a program."
---


Version updated for **https://github.com/0sumTX/draft-preview** to version **v1.14.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-solana-devnet-preview) to find the latest changes.

## Action Summary

Draft is a GitHub Action that checks Solana programs and contracts for potential issues, such as errors in LiteSVM tests or rent estimates. It provides insights into the status of code reviews, including whether there are review blockers or if coverage is missing. Draft runs locally without requiring a wallet or deployment, making it easy to check changes before they are merged into a pull request. The action can also be used to verify release scripts and compare different versions of a program.

## What's Changed

Run `npx @0tx/cli` at the root of a Solana Git checkout with Node.js 20 or later. The default scan reads local source files without building, running tests or uploading your project.

- Find LiteSVM tests that may send the same signed transaction twice or accept any error. Use `npx @0tx/cli litesvm --strict` in a built Rust test workspace to check the calls that actually ran.
- See which JS/TS RPC readers set a v0 transaction limit. That limit alone is advisory. For a reader that needs full blocks, test a block containing a v1 transaction and verify your decoder handles the response. Header-only and signature-only block requests with known settings stay quiet.
- See which files were skipped. Use `npx @0tx/cli preflight` for more detail on the findings and coverage.

[Guide](https://github.com/0sumTX/draft-preview/blob/v1.14.4/GUIDE.md) · [npm package](https://www.npmjs.com/package/@0tx/cli/v/1.14.4) · [Changes since v1.14.3](https://github.com/0sumTX/draft-preview/compare/v1.14.3...v1.14.4)

