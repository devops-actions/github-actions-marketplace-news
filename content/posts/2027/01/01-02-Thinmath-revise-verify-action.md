---
title: ReVISE Verify — Polyglot AST/CPG & EVM Gas Guard
date: 2027-01-01 02:28:00 +00:00
tags:
  - Thinmath
  - GitHub Actions
draft: false
repo: https://github.com/Thinmath/revise-verify-action
marketplace: https://github.com/marketplace/actions/revise-verify-polyglot-ast-cpg-evm-gas-guard
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  ReVISE Verify is a polyglot static analysis tool that automates cross-module and architecture invariant verification across Rust, Solidity, and Go codebases. It builds an inter-procedural Ultrametric Berkovich-Forest Code Property Graph (CPG) paired with read-only RAM ONNX GNN hotspot scoring to catch errors such as unvalidated inputs, missing precondition checks, and EIP-170 deploy-gas bloat in smart contracts. The tool provides detailed error reports on pull requests and can generate AST type/symbol soundness and post-patch CPG re-verifications for paid or 7-day B2B trial plans.
---


Version updated for **https://github.com/Thinmath/revise-verify-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/revise-verify-polyglot-ast-cpg-evm-gas-guard) to find the latest changes.

## Action Summary

ReVISE Verify is a polyglot static analysis tool that automates cross-module and architecture invariant verification across Rust, Solidity, and Go codebases. It builds an inter-procedural Ultrametric Berkovich-Forest Code Property Graph (CPG) paired with read-only RAM ONNX GNN hotspot scoring to catch errors such as unvalidated inputs, missing precondition checks, and EIP-170 deploy-gas bloat in smart contracts. The tool provides detailed error reports on pull requests and can generate AST type/symbol soundness and post-patch CPG re-verifications for paid or 7-day B2B trial plans.

## What's Changed

## What's New in v1.0.1

- **Free Sandbox CI Key (10,000 LOC — $0):** Self-serve API key provisioning at [reviseverify.com/dashboard/developer](https://reviseverify.com/dashboard/developer) with zero-retention CI/CD execution.
- **1.5M-LOC Async Verification Engine:** Scalable polyglot static AST/CPG architecture verification for Rust, Solidity, Go, and multi-language repositories.
- **PR Causal Trace & EVM Deploy-Gas Guard:** Automated Pull Request summaries featuring 3-hop Causal Trace tables, business-logic preservation verification (`VERIFIED_PRESERVED`), and EVM deployment gas delta checks.
- **VS Code, Cursor & CLI/MCP Companion:** Direct local workspace verification without `.zip` packaging via the ReVISE Verify IDE extension and CLI/MCP runner (`npx @revise-verify/cli scan .`).

### Quick Links
- **Get Free Sandbox Key:** https://reviseverify.com/dashboard/developer
- **Plans & Enterprise Trials:** https://reviseverify.com/pricing
