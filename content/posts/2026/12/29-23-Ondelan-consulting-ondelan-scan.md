---
title: Ondelan Scan
date: 2026-12-29 23:58:33 +00:00
tags:
  - Ondelan-consulting
  - GitHub Actions
draft: false
repo: https://github.com/Ondelan-consulting/ondelan-scan
marketplace: https://github.com/marketplace/actions/ondelan-scan
version: v0.2.5
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action is a free, public security scanner designed to detect vulnerabilities in vibe-coded apps (Lovable, Bolt, Cursor, Replit) by leveraging Supabase and Stripe with an LLM API. It scans local projects to identify exposed keys, RLS leaks, and other security issues, providing a quick and lightweight report. The action can be used as a CLI or integrated into CI/CD pipelines for automated scanning.
---


Version updated for **https://github.com/Ondelan-consulting/ondelan-scan** to version **v0.2.5**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ondelan-scan) to find the latest changes.

## Action Summary

This GitHub Action is a free, public security scanner designed to detect vulnerabilities in vibe-coded apps (Lovable, Bolt, Cursor, Replit) by leveraging Supabase and Stripe with an LLM API. It scans local projects to identify exposed keys, RLS leaks, and other security issues, providing a quick and lightweight report. The action can be used as a CLI or integrated into CI/CD pipelines for automated scanning.

## What's Changed

Changes since v0.1.0:

- New checks for Postgres authorization that fails open on NULL, unbounded payloads in SECURITY DEFINER functions, service-role Storage access before auth, Next.js Server Actions without auth, unverified JWTs, SSRF, and public storage buckets.
- Fewer false positives on mature repos: migrations are replayed in order and Edge Function auth is understood better.
- Safer `--fix` suggestions for RLS policies.
- Live scan progress, color-coded output, and self-contained HTML reports.
- One shared set of agent skills for Cursor and Claude Code.
- Hardened git subprocesses; `pg` is now an optional peer dependency.

