---
title: AgentGuard Security & Conformance Gate
date: 2026-12-31 18:11:46 +00:00
tags:
  - Ahmed-za55
  - GitHub Actions
draft: false
repo: https://github.com/Ahmed-za55/agentguard
marketplace: https://github.com/marketplace/actions/agentguard-security-conformance-gate
version: v1.5.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  AgentGuard is a security and supply-chain auditing action designed to inspect, enforce policies, and verify cryptographic trust in Open Agentic Websites. It performs zero-key MVP Profile 0.3 conformance checks, static analysis, and dynamic fuzzer testing to ensure web safety and integrity. The action provides a live dashboard for monitoring agent executions and includes SDKs, CLI tools, and GitHub Actions for developers to integrate security into their workflows.
---


Version updated for **https://github.com/Ahmed-za55/agentguard** to version **v1.5.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentguard-security-conformance-gate) to find the latest changes.

## Action Summary

AgentGuard is a security and supply-chain auditing action designed to inspect, enforce policies, and verify cryptographic trust in Open Agentic Websites. It performs zero-key MVP Profile 0.3 conformance checks, static analysis, and dynamic fuzzer testing to ensure web safety and integrity. The action provides a live dashboard for monitoring agent executions and includes SDKs, CLI tools, and GitHub Actions for developers to integrate security into their workflows.

## What's Changed

## Highlights

- **Bridge resolver hardening & self-scan FP fix (`bridge-auditor.js`):** Added lexer-aware `findMessageListenerSites()` to skip comments and string/template literals so `BRIDGE-POSTMESSAGE-NO-ORIGIN-CHECK` no longer triggers on literal examples inside code, and fixed a stray brace in `bridge-auditor.js` (synced across `site/` and `dist/`).
- **Richer SARIF 2.1.0 & report-export metadata (`cli/sarif.mjs`, `report-export.js`):**
  - SARIF `run.properties` now records `bridgeStatus`, `analysisIncomplete`, `unreadImportsCount`, and `unreadImports`.
  - SARIF `result.properties` now includes `canonicalRuleId`, `exposureScope`, `confidence`, `unreadImports`, `originModules`, and `analysisIncomplete` (keeping `result.ruleId = finding.owaspId` intact for backward compatibility).
  - Markdown and HTML exports now display bridge status, analysis completeness, and inline `[exposureScope, confidence]` evidence tags.
- **3 new generalizable static detection rules:**
  - `BRIDGE-CONSENT-FAIL-OPEN` (`medium`, `OAW-0.3`, `bridge_code`, `potential`): flags missing `onConsent` callbacks that default to returning `"allow"` or `true`.
  - `BRIDGE-INTEGRITY-OPTIONAL` (`medium`, `LLM03`, `bridge_code`, `potential`): flags conditional `.integrity` checks that skip verification when the digest is omitted.
  - `SEC-HEADERS-MISSING` (`info`, `SEC-HEADERS`, `deployment_hardening`, `confirmed`): reports absent HTTP security response headers (`Content-Security-Policy`, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`) using already-fetched manifest response headers (zero extra requests).
- **CI, docs & SBOM hygiene:** Synced matching `exfiltration.js` and updated test expectations, regenerated `docs/sbom.cdx.json` without local untracked backup files (`0` SBOM drift), and updated `README.md` test count, arrow encoding, and benchmark note.

## Verification (`origin/main` · CI #57)

- **CI #57 (`ad00c30`):** PASS (25s) — 9/9 gates
- **GitHub Pages Deploy #106 (`ad00c30`):** PASS (40s)
- **Offline tests:** `2,523 / 2,523` passed, `0` failed, `0` TODOs
- **Adversarial probes:** `12 / 12` detected
- **Official examples (`verify:release`):** `3 / 3` PASS (`guesthouse 100/A+`, `harbor_tours 56/D`, `pizza 78/C`)
- **Distribution parity:** `81` site files verified, `0` SHA-256 mismatches
- **Reproducible distribution:** `113` files, `0` mismatches
- **CycloneDX SBOM drift:** `0`

> Static heuristic rules (`potential`) indicate patterns for review and do not guarantee runtime or business-logic safety.

**License:** Apache-2.0
