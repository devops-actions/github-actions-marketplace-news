---
title: AgentFence local workflow scan
date: 2026-12-10 14:47:37 +00:00
tags:
  - tensorjetai
  - GitHub Actions
draft: false
repo: https://github.com/tensorjetai/agentfence
marketplace: https://github.com/marketplace/actions/agentfence-local-workflow-scan
version: v0.2.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  AgentFence is a deterministic static security analyzer designed to identify potential risks in AI coding agents, GitHub Actions workflows, and committed agent/MCP configurations. It analyzes workflow files, Markdown, and JSON configurations to trace untrusted input flows across environment variables and step outputs, emitting actionable SARIF findings for review and remediation.
---


Version updated for **https://github.com/tensorjetai/agentfence** to version **v0.2.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentfence-local-workflow-scan) to find the latest changes.

## Action Summary

AgentFence is a deterministic static security analyzer designed to identify potential risks in AI coding agents, GitHub Actions workflows, and committed agent/MCP configurations. It analyzes workflow files, Markdown, and JSON configurations to trace untrusted input flows across environment variables and step outputs, emitting actionable SARIF findings for review and remediation.

## What's Changed

## [0.2.1] - 2026-12-10

### Fixed

- Action-smoke self-tests (and every dependabot PR run) resolved the scanner through the
  pinned npm CLI, so any run between a tag push and the npm publish landing died with
  ETARGET (exit 4). The action now honours `AGENTFENCE_CLI` for a local-CLI path —
  action-smoke builds the checkout and uses it — while keeping the pinned npx path for
  users; the release race window is gone.
- Action-smoke builds via corepack: `pnpm/action-setup` collided with the caller repo's
  own `packageManager` field ("Multiple versions of pnpm specified").

