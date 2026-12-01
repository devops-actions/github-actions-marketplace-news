---
title: AgentFence local workflow scan
date: 2026-12-01 22:43:27 +00:00
tags:
  - tensorjetai
  - GitHub Actions
draft: false
repo: https://github.com/tensorjetai/agentfence
marketplace: https://github.com/marketplace/actions/agentfence-local-workflow-scan
version: v0.1.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  AgentFence is a deterministic static security analyzer designed to detect risks in GitHub Actions workflows, AI coding agents, MCP configurations, and codebases. It parses workflows, traces untrusted input flows across environment variables and step outputs, and emits actionable SARIF findings. AgentFence addresses issues such as indirect access through `env:` bindings, privileged checkout errors, implicit event context, risky committed MCP server configs, and credential persistence next to an agent.
---


Version updated for **https://github.com/tensorjetai/agentfence** to version **v0.1.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentfence-local-workflow-scan) to find the latest changes.

## Action Summary

AgentFence is a deterministic static security analyzer designed to detect risks in GitHub Actions workflows, AI coding agents, MCP configurations, and codebases. It parses workflows, traces untrusted input flows across environment variables and step outputs, and emits actionable SARIF findings. AgentFence addresses issues such as indirect access through `env:` bindings, privileged checkout errors, implicit event context, risky committed MCP server configs, and credential persistence next to an agent.

## What's Changed

AgentFence 0.1.6 improves local scanning for GitHub Actions workflows, agent actions, and MCP configurations.

- Resolves supported YAML aliases and reports incomplete analysis when an alias cannot be resolved within parser limits.
- Keeps findings from separate jobs and steps distinct and detects secrets inherited from workflow-level environment settings.
- Supports AF008 policy suppressions and JSON with comments in VS Code MCP files.
- Builds the GitHub Action with AgentFence's pinned pnpm version and verifies both npm packages before publication.

### Try it

```sh
npx agentfence-cli@0.1.6 --version
npx agentfence-cli@0.1.6 --format text .
npx @tensorjetai/agentfence@0.1.6 --format sarif . > agentfence.sarif
```

When upgrading from an older release, existing workflow findings may reappear as new because the old IDs could represent multiple occurrences. Review the findings before replacing a commercial baseline. MCP finding IDs continue to match.

[agentfence-cli on npm](https://www.npmjs.com/package/agentfence-cli/v/0.1.6) · [@tensorjetai/agentfence on npm](https://www.npmjs.com/package/@tensorjetai/agentfence/v/0.1.6) · [Changelog](https://github.com/tensorjetai/agentfence/blob/v0.1.6/CHANGELOG.md)

