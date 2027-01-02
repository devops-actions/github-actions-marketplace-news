---
title: "MCPMesh Pin & Rug-Pull Guard"
date: 2027-01-02 02:35:17 +00:00
tags:
  - "mcpmesh"
  - GitHub Actions
draft: false
repo: "https://github.com/mcpmesh/pin-action"
marketplace: "https://github.com/marketplace/actions/mcpmesh-pin-rug-pull-guard"
version: "v1.1.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "20"
actionSummary: "This GitHub Action automates the verification and security scan of pinned MCP tool schemas, OWASP tool poisoning, and Lethal Trifecta exfiltration chains in mounted MCP stacks. It outputs SARIF 2.1.0 alerts for GitHub Code Scanning and supports various configurations to enforce context window token budgets and minimum readiness grades."
---


Version updated for **https://github.com/mcpmesh/pin-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpmesh-pin-rug-pull-guard) to find the latest changes.

## Action Summary

This GitHub Action automates the verification and security scan of pinned MCP tool schemas, OWASP tool poisoning, and Lethal Trifecta exfiltration chains in mounted MCP stacks. It outputs SARIF 2.1.0 alerts for GitHub Code Scanning and supports various configurations to enforce context window token budgets and minimum readiness grades.

## What's Changed

Adds `policy-preset` (`startup-lean`, `enterprise-soc2`, `eu-zero-ai-subprocessors`, `zero-trifecta-strict`) and `policy-file` inputs via `POST /v1/policy/evaluate`, `policy-decision`/`policy-hash` outputs, distinct SARIF 2.1.0 `MCP_POLICY_VIOLATION` fingerprints, and Read-Only Diet auto-remediation hints.
