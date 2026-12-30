---
title: CCDEV Web Clearance Lite — Passive OWASP Header Gate
date: 2026-12-30 02:14:01 +00:00
tags:
  - ccdev-studio
  - GitHub Actions
draft: false
repo: https://github.com/ccdev-studio/web-clearance-lite
marketplace: https://github.com/marketplace/actions/ccdev-web-clearance-lite-passive-owasp-header-gate
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks for 6 foundational OWASP response headers (`Strict-Transport-Security`, `Content-Security-Policy`, etc.) on a given website and provides a clean Markdown scorecard in the GitHub Job Summary. It solves the problem of ensuring websites are secure by automatically auditing these critical HTTP headers. The action also offers a CLI for local use.
---


Version updated for **https://github.com/ccdev-studio/web-clearance-lite** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ccdev-web-clearance-lite-passive-owasp-header-gate) to find the latest changes.

## Action Summary

This GitHub Action checks for 6 foundational OWASP response headers (`Strict-Transport-Security`, `Content-Security-Policy`, etc.) on a given website and provides a clean Markdown scorecard in the GitHub Job Summary. It solves the problem of ensuring websites are secure by automatically auditing these critical HTTP headers. The action also offers a CLI for local use.

## What's Changed

Security & validation hardening release of `ccdev-studio/web-clearance-lite`:

- Hardened `evaluate_headers()`: requires HSTS `max-age >= 10886400`, strict CSP `script-src`/`default-src` validation, rejects `Referrer-Policy: unsafe-url`, and validates `X-Frame-Options` (`DENY`/`SAMEORIGIN`) or non-wildcard `frame-ancestors`.
- Hardened `check_live_url()` against SSRF: resolves DNS and enforces global public IPv4/IPv6 checks plus at most 1 validated same-host redirect.
- Hardened composite GitHub Action (`uses: ccdev-studio/web-clearance-lite@v1.0.1`): bounded `min_score` (`0..100`) and Markdown table escaping for `$GITHUB_STEP_SUMMARY`.
- Paired with the free 6-check live edge scanner & 32-check offline Pro CLI at https://audit.ccdev.uk/ and Remote MCP Server (`https://audit.ccdev.uk/mcp`).
