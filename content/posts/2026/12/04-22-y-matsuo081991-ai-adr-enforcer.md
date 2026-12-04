---
title: AI-Driven ADR Enforcer
date: 2026-12-04 22:29:03 +00:00
tags:
  - y-matsuo081991
  - GitHub Actions
draft: false
repo: https://github.com/y-matsuo081991/ai-adr-enforcer
marketplace: https://github.com/marketplace/actions/ai-driven-adr-enforcer
version: v1.1.9
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action dynamically audits incoming Pull Requests against project's Architecture Decision Records (ADRs) using LLMs, preventing architectural drift and ensuring compliance. It automatically rejects non-compliant PRs with actionable suggestions and performs automated quality gates, while offering safety risk assessments for small changes.
---


Version updated for **https://github.com/y-matsuo081991/ai-adr-enforcer** to version **v1.1.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-driven-adr-enforcer) to find the latest changes.

## Action Summary

This GitHub Action dynamically audits incoming Pull Requests against project's Architecture Decision Records (ADRs) using LLMs, preventing architectural drift and ensuring compliance. It automatically rejects non-compliant PRs with actionable suggestions and performs automated quality gates, while offering safety risk assessments for small changes.

## What's Changed

Pin the Gemini client to the Gemini Developer API with an explicit `vertexai: false`, so runner environment variables (`GOOGLE_GENAI_USE_VERTEXAI` / `GOOGLE_GENAI_USE_ENTERPRISE`) can no longer switch it to Vertex AI. See ADR 014.
