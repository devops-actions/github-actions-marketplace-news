---
title: AgentAuditKit MCP Security Scan
date: 2026-12-04 22:55:37 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.6.38
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  The GitHub Action `AgentAuditKit` automates static security scanning of AI agent pipelines to identify misconfigurations, hardcoded secrets, and other vulnerabilities across 11 agent platforms. It runs offline without telemetry or model dependency and provides SARIF output, which can be uploaded to GitHub for easy visibility in the Security tab. The action supports command-line usage, pre-commit hooks, and CI workflows, with configurable options such as severity levels and fail-on behavior.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.6.38**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

The GitHub Action `AgentAuditKit` automates static security scanning of AI agent pipelines to identify misconfigurations, hardcoded secrets, and other vulnerabilities across 11 agent platforms. It runs offline without telemetry or model dependency and provides SARIF output, which can be uploaded to GitHub for easy visibility in the Security tab. The action supports command-line usage, pre-commit hooks, and CI workflows, with configurable options such as severity levels and fail-on behavior.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.6.38
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.6.38
```

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.6.38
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
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.6.38
```


## What's Changed
* feat: database-login auth and password-free pg_hba (AIDB CVE-2026-141488), header-class across files (joinly CVE-2026-142487), tool-schema $ref fetch (CVE-2026-144453), 3-4 Dec agent pins by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1309
* fix(pins): dispose #1310 to #1314, five new rules by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1316
* chore(release): 0.6.38 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1315


**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.6.37...v0.6.38
