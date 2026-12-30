---
title: Agent Preflight Security Gate
date: 2026-12-30 02:19:25 +00:00
tags:
  - dev-stratum
  - GitHub Actions
draft: false
repo: https://github.com/dev-stratum/agent-preflight
marketplace: https://github.com/marketplace/actions/agent-preflight-security-gate
version: v0.7.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `agent-preflight` automates model migrations, MCP configuration, and agent code checks before changes are deployed. It helps identify issues related to API deadlines, OWASP security standards, and drift in reviewed files. The tool uses the standard library and does not make model calls or send telemetry.
---


Version updated for **https://github.com/dev-stratum/agent-preflight** to version **v0.7.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-preflight-security-gate) to find the latest changes.

## Action Summary

The GitHub Action `agent-preflight` automates model migrations, MCP configuration, and agent code checks before changes are deployed. It helps identify issues related to API deadlines, OWASP security standards, and drift in reviewed files. The tool uses the standard library and does not make model calls or send telemetry.

## What's Changed

### Review changes with less noise

- Use `--format summary` to group findings by rule, severity and file count. `--max-findings` now limits stdout details while preserving full gate totals, posture scores, Action outputs and sidecar reports.
- `--staged` reads the Git index. Staged and revision-based scans keep unchanged imports in scope. The new `agent-preflight-staged` hook runs once per commit.
- Scan JSON explains path filtering, downgrades, expired suppressions and baseline matches. Inline directives must be in real line comments.
- Baseline schema 2.0 counts occurrences and tracks severity. Legacy fingerprint lists still load. `diff-reports` highlights escalations, matches repeated findings individually and rejects incomplete reports.

### Plan migrations

- Pin the evaluation day with `--reference-date`. Use `inventory --production-only --fail-within 30` to gate upcoming and overdue migrations. The Markdown inventory includes deadlines and source locations.
- Scan and inventory now share configured model extraction for Codex profiles, Claude settings and other supported agent configurations.
- TypeScript request analysis separates API calls and scoped bindings and handles large tool definitions. Rust test annotations and Go value-only calls receive more precise handling.
- Codemods keep edits local to supported requests, leave ambiguous arguments for review and preserve source encoding markers and line endings.

### Verify results offline

- The CLI validates bundle exports before writing them. SARIF and Codex exports distinguish repeated occurrences and same-line diagnostics. Identities can change when upgrading from 0.6.x.
- Reports use portable paths and redact selected sensitive evidence. CycloneDX 1.6 represents remote servers and endpoints as services, and its serial number reflects the inventory content.
- Lockfiles include supporting skill assets. CI checks the repository lock, and the release workflow uses a fixed date from the tagged commit for its three assets.
- MCP audits compare complete tool snapshots and report missing tools and malformed input. Python stream handling now joins nested Responses item IDs and accepts populated Anthropic input blocks.
- The strict benchmark uses the scan engine on 44 inert fixtures and checks 66 expected file/rule pairs plus cross-file evidence. The rule catalog remains at 25 rules across 13 coding-agent harnesses.

### Upgrade notes

Run `verify-lock` and review any newly tracked files before refreshing a lock. Review and regenerate old baselines to enable severity-aware matching. Missing targets, invalid policies and unreadable reports return exit code 2.

