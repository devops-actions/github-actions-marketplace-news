---
title: "geo-check SEO & AI Visibility Audit"
date: 2027-01-02 00:22:34 +00:00
tags:
  - "DevBruceWayne"
  - GitHub Actions
draft: false
repo: "https://github.com/DevBruceWayne/geo-check"
marketplace: "https://github.com/marketplace/actions/geo-check-seo-ai-visibility-audit"
version: "v4.6.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The geo-check GitHub Action automates SEO, GEO, and webMCP checks for websites. It provides a CLI tool for zero-dependency operations on 9 specialized skills and an API for live audit reports. The action supports various subcommands like audits, comparisons, and batch processing of URLs across different bots and robots."
---


Version updated for **https://github.com/DevBruceWayne/geo-check** to version **v4.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/geo-check-seo-ai-visibility-audit) to find the latest changes.

## Action Summary

The geo-check GitHub Action automates SEO, GEO, and webMCP checks for websites. It provides a CLI tool for zero-dependency operations on 9 specialized skills and an API for live audit reports. The action supports various subcommands like audits, comparisons, and batch processing of URLs across different bots and robots.

## What's Changed

## What's New in `v4.6.0`

- **E-E-A-T Trust, WebMCP & Agentic Browsing Auditor (`geo-check eeat`)** — Zero-dependency 100-point audit covering Provenance & Entity Trust (20), Transparency & Freshness (20), Evidence & Citability (20), WebMCP & Agent Discovery (25 — `navigator.modelContext`, declarative `<form toolname>`, non-fatal probes for `/.well-known/mcp.json`, `/.well-known/agent-card.json`, and `/llms.txt`), and Agentic Browsing Readability (15).
- **MCP Tool #20 (`geo_eeat_audit`)** — Native stdio JSON-RPC 2.0 support for Claude Code, Cursor, Codex, and Gemini CLI.
- **Honest OSS Comparison Matrix (`COMPARISON.md`)** — Side-by-side matrix comparing `geo-check` against top open-source SEO/GEO toolkits, including an explicit "When to Pick Another Tool Instead" section.
- **`examples/bad-seo-demo/` + Test** — Deliberately broken static HTML fixture (`0/100` -> `40/100` with 5 discovery files in one `--apply` command, zero fabricated metrics).
- **`$0` First-Party SEO & AI Stack Detection** — Detects Microsoft Clarity and GA4 inside `project` scans without penalizing scores when absent.

## Verification
- `115/115` tests passing (`node --test`), `0` runtime dependencies, `10/10` skills valid, `doctor [OK]`.
- Install skills directly: `npx skills add DevBruceWayne/geo-check`
- Run keyless from GitHub: `npx -y github:DevBruceWayne/geo-check doctor`
