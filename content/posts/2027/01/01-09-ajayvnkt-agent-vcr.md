---
title: Agent VCR check
date: 2027-01-01 09:17:48 +00:00
tags:
  - ajayvnkt
  - GitHub Actions
draft: false
repo: https://github.com/ajayvnkt/agent-vcr
marketplace: https://github.com/marketplace/actions/agent-vcr-check
version: v0.4.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Purpose:**
  Agent VCR is designed to record and replay AI agent tool calls. It helps catch missing checks, wrong arguments, or duplicate actions by recording sequences of calls and ensuring they are executed correctly.
  
  **Solves Problems:**
  It automates the verification process of AI agent interactions by recording and replaying tool calls, preventing potential errors in production that could lead to incorrect behavior or security issues.
  
  **Key Capabilities:**
  - Records exact sequence of tool calls
  - Allows for easy integration into CI pipelines
  - Provides tools to check and validate sequences offline
---


Version updated for **https://github.com/ajayvnkt/agent-vcr** to version **v0.4.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-vcr-check) to find the latest changes.

## Action Summary

**Purpose:**
Agent VCR is designed to record and replay AI agent tool calls. It helps catch missing checks, wrong arguments, or duplicate actions by recording sequences of calls and ensuring they are executed correctly.

**Solves Problems:**
It automates the verification process of AI agent interactions by recording and replaying tool calls, preventing potential errors in production that could lead to incorrect behavior or security issues.

**Key Capabilities:**
- Records exact sequence of tool calls
- Allows for easy integration into CI pipelines
- Provides tools to check and validate sequences offline

## What's Changed

Check recorded tool calls against your policies and approved traces on every pull request. Catch missing verification steps, unexpected calls and incorrect arguments without rerunning a model or providing a model API key.

## Quick start

Commit your suite and recorded traces, then add these steps to a GitHub Actions job on Ubuntu. Set `suite` to your suite file's path relative to the repository root.

```yaml
- uses: actions/checkout@v5
- uses: ajayvnkt/agent-vcr@v0.4.1
  with:
    suite: agent-vcr.suite.json
    strict: true
```

The Action writes a job summary and uploads JSON, Markdown and HTML reports by default. Strict mode also fails the job when a recorded run follows an unapproved path. Pull request comments are opt-in.

[Setup guide, policy examples and Action inputs](https://github.com/ajayvnkt/agent-vcr/blob/v0.4.1/docs/check.md)

This Marketplace release uses the existing v0.4.1 Git tag.
