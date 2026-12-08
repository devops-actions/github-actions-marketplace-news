---
title: AgentGate AI & MCP Security Audit
date: 2026-12-08 14:47:12 +00:00
tags:
  - randysalars
  - GitHub Actions
draft: false
repo: https://github.com/randysalars/agentgate-cli
marketplace: https://github.com/marketplace/actions/agentgate-ai-mcp-security-audit
version: v0.2.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  AgentGate is a security and auditing toolkit that helps prevent destructive mutations, mitigate supply-chain risks, and enforce deterministic guardrails in production autonomous coding agents. It automates zero-dependency audits, secret redaction, static analysis, and code safety checks, ensuring secure and reliable software development environments.
---


Version updated for **https://github.com/randysalars/agentgate-cli** to version **v0.2.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentgate-ai-mcp-security-audit) to find the latest changes.

## Action Summary

AgentGate is a security and auditing toolkit that helps prevent destructive mutations, mitigate supply-chain risks, and enforce deterministic guardrails in production autonomous coding agents. It automates zero-dependency audits, secret redaction, static analysis, and code safety checks, ensuring secure and reliable software development environments.

## What's Changed

## Security & Architecture Hardening
- **Supply-Chain & Distribution Hygiene:** Replaced unrelated third-party `npx agentgate` snippets in the web workbench with `npx git+https://github.com/randysalars/agentgate-cli.git`, and fixed all `rsalars/agentgate-cli` GitHub Action/SARIF links to `randysalars/agentgate-cli`.
- **Firewall & Policy Bypasses Closed:** Blocked quoted `rm -rf` (`sh -c "rm -rf /"`), `git push origin +main` / `--force-with-lease origin main`, SQL comment `WHERE` bypasses, shell chaining under `commands.allowPatterns`, non-command parameter key bypasses, and fail-open argument depth/size truncation (`POLICY-ARG-LIMIT-EXCEEDED`).
- **Synchronized Relay HITL Client:** Added `RelayApprovalClient` (`--approval-relay` / `--approval-relay-token-env`) sending redacted args + canonical raw-args SHA-256 fingerprint to `agentgate-relay` and consuming tickets on retry.
- **Proxy, Budget, Ledger & Scanner Hardening:** Closed `id: null` `tools/list` poisoning bypass in stdio proxy, added upstream `AbortController` timeouts (HTTP 504 + budget release) in HTTP proxy, added alternating `A→B→A→B` loop detection and `release()` rollback in `BudgetGuard`, fail-closed resume on tampered ledgers, removed blanket `src/`/`test/` directory skips in `auditDirectory`, and aligned Web Workbench scoring/grades/verdicts with the CLI.
- **Tests:** 54/54 passing; self-audit 100/100 (Grade A).
