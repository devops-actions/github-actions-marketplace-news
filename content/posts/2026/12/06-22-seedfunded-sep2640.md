---
title: SEP-2640 Skills over MCP Check
date: 2026-12-06 22:48:17 +00:00
tags:
  - seedfunded
  - GitHub Actions
draft: false
repo: https://github.com/seedfunded/sep2640
marketplace: https://github.com/marketplace/actions/sep-2640-skills-over-mcp-check
version: v1.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `sep2640`, is a comprehensive tool designed to enforce and audit the integrity of skills over the Skills Over Meta Capabilities (MCP) protocol. It provides features such as SHA-256 checksum validation, remote security scanning, and multi-server fleet auditing, ensuring compliance with SEP-2640 standards. The action runs on Node.js 20+ and uses Web Crypto for zero-dependency functionality, making it a robust solution for skill management in a decentralized environment.
---


Version updated for **https://github.com/seedfunded/sep2640** to version **v1.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sep-2640-skills-over-mcp-check) to find the latest changes.

## Action Summary

This GitHub Action, `sep2640`, is a comprehensive tool designed to enforce and audit the integrity of skills over the Skills Over Meta Capabilities (MCP) protocol. It provides features such as SHA-256 checksum validation, remote security scanning, and multi-server fleet auditing, ensuring compliance with SEP-2640 standards. The action runs on Node.js 20+ and uses Web Crypto for zero-dependency functionality, making it a robust solution for skill management in a decentralized environment.

## What's Changed

Hardening & embeddable server release: zero-port Web Standards createSkillsFetchHandler + createSkillsRpcHandler, strict policy JSON schema validation (validatePolicyObject) + POLICY004/007/008 parity on remote probe/pull, symlink-cycle protection & SEP-2640 manifest limit guards across manifest/lint/fix, fleet invalid-URL safety, sep2640 config init, doctor/lint config parity, and 9/9 green cross-OS CI (Ubuntu/macOS/Windows × Node 20/22/24).
