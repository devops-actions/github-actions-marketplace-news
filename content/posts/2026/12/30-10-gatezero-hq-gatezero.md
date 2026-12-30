---
title: GateZero MCP Scan
date: 2026-12-30 10:41:00 +00:00
tags:
  - gatezero-hq
  - GitHub Actions
draft: false
repo: https://github.com/gatezero-hq/gatezero
marketplace: https://github.com/marketplace/actions/gatezero-mcp-scan
version: v0.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **GateZero Core is a deterministic, fail-closed firewall that enforces strict policies on AI agent actions, providing transparency and accountability by logging every call and decision. It prevents unauthorized access to sensitive resources and ensures that all communications are secure and auditable. GateZero integrates seamlessly into existing CI/CD pipelines for continuous monitoring and enforcement of security policies.**
---


Version updated for **https://github.com/gatezero-hq/gatezero** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gatezero-mcp-scan) to find the latest changes.

## Action Summary

**GateZero Core is a deterministic, fail-closed firewall that enforces strict policies on AI agent actions, providing transparency and accountability by logging every call and decision. It prevents unauthorized access to sensitive resources and ensures that all communications are secure and auditable. GateZero integrates seamlessly into existing CI/CD pipelines for continuous monitoring and enforcement of security policies.**

## What's Changed

### What's New
- **Native signed `deny` receipts (`ActionReceipt 1.1`):** The MCP gateway now natively signs and emits an `ActionReceipt 1.1` (`effect: "deny"`, with explicit reason codes such as `POLICY_DENY`) whenever a tool call is blocked before execution across policy rules, default-deny, budgets, taint, approvals, delegation, kill-switch, tool-definition checks, and the credential broker.
- **Zero-API-key Resend-style guardrail demo (`examples/resend-guardrail-demo/`):** Self-contained local demo showing an allowed read call (`list_domains`), a sub-millisecond deterministic block of `delete_domain` with zero LLM calls, and offline Ed25519 verification via `gatezero verify-receipt`.

### Upgrading Note
- **Client check required:** Presence of an `ActionReceipt` no longer implies execution — verifiers and clients must check `effect` (`"allow"` vs. `"deny"`).
- **Offline verification:** Pass the receipt file directly to `gatezero verify-receipt --file ... --public-key ...`.
- **Scope note:** A2A gateway deny receipts are not yet emitted in `0.4.0`.

**Tests:** 1,534 passing.
