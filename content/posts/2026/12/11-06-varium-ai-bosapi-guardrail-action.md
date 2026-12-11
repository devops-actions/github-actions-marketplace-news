---
title: BOS API Prompt & Secret Guardrail
date: 2026-12-11 06:58:39 +00:00
tags:
  - varium-ai
  - GitHub Actions
draft: false
repo: https://github.com/varium-ai/bosapi-guardrail-action
marketplace: https://github.com/marketplace/actions/bos-api-prompt-secret-guardrail
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The GitHub Action `varium-ai/bosapi-guardrail-action` is a zero-dependency tool designed to scan AI agent instructions, prompt assets, and coding-agent configurations in repositories. It detects secret leaks, prompt injection, and Base64 obfuscation without making external network calls, providing inline PR line annotations and a clean audit table in `GITHUB_STEP_SUMMARY`. This ensures robust protection against security vulnerabilities before deployment.
---


Version updated for **https://github.com/varium-ai/bosapi-guardrail-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bos-api-prompt-secret-guardrail) to find the latest changes.

## Action Summary

The GitHub Action `varium-ai/bosapi-guardrail-action` is a zero-dependency tool designed to scan AI agent instructions, prompt assets, and coding-agent configurations in repositories. It detects secret leaks, prompt injection, and Base64 obfuscation without making external network calls, providing inline PR line annotations and a clean audit table in `GITHUB_STEP_SUMMARY`. This ensures robust protection against security vulnerabilities before deployment.

## What's Changed

Initial GitHub Marketplace release of **BOS API Prompt & Secret Guardrail** (`varium-ai/bosapi-guardrail-action@v1`).

### Highlights
- **Zero-dependency offline CI scanner** (`<200ms` execution, zero external network calls) for `CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.claude/`, `skills/`, and `prompts/`.
- **Auto-redacted secret leak detection**: OpenAI (`sk-proj-...`), Anthropic (`sk-ant-...`), Google Gemini (`AIza...`), GitHub PATs, AWS Access Keys, and PEM private keys.
- **Prompt injection & Base64 obfuscation detection**: flags direct system-prompt overrides, exfiltration prompts, and Base64-encoded payloads.
- **Native PR annotations & Markdown Job Summary**: inline `::error` / `::warning` highlights plus a structured report in `GITHUB_STEP_SUMMARY`.

> For runtime protection, scoped team keys, OAuth subscription pooling, and rolling quotas for Claude Code, Codex & Cursor, check out the core self-hosted Go gateway: **[`varium-ai/bosapi`](https://github.com/varium-ai/bosapi)**.
