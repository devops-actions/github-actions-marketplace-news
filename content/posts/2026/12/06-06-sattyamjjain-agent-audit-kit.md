---
title: AgentAuditKit MCP Security Scan
date: 2026-12-06 06:36:46 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.6.39
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  **Summary**: AgentAuditKit is a static security scanner for AI agent pipelines that identifies misconfigurations, hardcoded secrets, tool poisoning, rug pulls, trust-boundary violations, and tainted data flows across 11 agent platforms. It scans offline, doesn't use telemetry or models, and provides compliance evidence for auditors. The action runs on code changes in agent configs, instructions, manifests, lockfiles, workflows, or Dockerfiles and fails the commit if it finds HIGH or CRITICAL findings.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.6.39**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

**Summary**: AgentAuditKit is a static security scanner for AI agent pipelines that identifies misconfigurations, hardcoded secrets, tool poisoning, rug pulls, trust-boundary violations, and tainted data flows across 11 agent platforms. It scans offline, doesn't use telemetry or models, and provides compliance evidence for auditors. The action runs on code changes in agent configs, instructions, manifests, lockfiles, workflows, or Dockerfiles and fails the commit if it finds HIGH or CRITICAL findings.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.6.39
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.6.39
```

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.6.39
  with:
    fail-on: high
```

## Supply chain

- `rules.json` — deterministic rule bundle
- `rules.json.sha256` — trusted digest
- `sbom.cdx.json` / `sbom.spdx.json` — CycloneDX + SPDX SBOM of the package and its runtime dependencies
- `*.sigstore.json` — Sigstore keyless signature bundles. Verify one, and that this release's workflow signed it:

```bash
pip install "agent-audit-kit[verify]"
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.6.39
```


## What's Changed
* feat(pqc): post-quantum readiness rules, opt-in TLS probe and a CycloneDX 1.7 CBOM by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1327
* fix(pins): dispose #1317 to #1326 (six Langflow records, PraisonAI, OpenClaw, Postiz; AIDB covered) by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1328
* chore(release): 0.6.39 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1329


**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.6.38...v0.6.39
