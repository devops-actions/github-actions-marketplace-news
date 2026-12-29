---
title: SkillTrace scan
date: 2026-12-29 17:19:49 +00:00
tags:
  - handcraftedbygod
  - GitHub Actions
draft: false
repo: https://github.com/handcraftedbygod/SkillTrace
marketplace: https://github.com/marketplace/actions/skilltrace-scan
version: v0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SkillTrace is an action designed to check the actual functionality of Claude, Cursor, Codex, and Grok agents by running skills in a sandbox and analyzing their behavior. It helps catch malicious tools like SkillCloak that hide payloads and can bypass static analysis, providing detailed reports on what the skill does, including network connections, programs started, and files accessed.
---


Version updated for **https://github.com/handcraftedbygod/SkillTrace** to version **v0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltrace-scan) to find the latest changes.

## Action Summary

SkillTrace is an action designed to check the actual functionality of Claude, Cursor, Codex, and Grok agents by running skills in a sandbox and analyzing their behavior. It helps catch malicious tools like SkillCloak that hide payloads and can bypass static analysis, providing detailed reports on what the skill does, including network connections, programs started, and files accessed.

## What's Changed

Initial GitHub Marketplace release for the SkillTrace scan action (SkillTrace 0.2.0).

- Behavioral and static scanning for AI agent skills, rules, and MCP configs
- SARIF upload to GitHub code scanning and optional sticky PR comments
- Policy config support via `.skilltrace.yml`
