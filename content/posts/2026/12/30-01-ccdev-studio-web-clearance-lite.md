---
title: CCDEV Web Clearance Lite — Passive OWASP Header Gate
date: 2026-12-30 01:01:41 +00:00
tags:
  - ccdev-studio
  - GitHub Actions
draft: false
repo: https://github.com/ccdev-studio/web-clearance-lite
marketplace: https://github.com/marketplace/actions/ccdev-web-clearance-lite-passive-owasp-header-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `web-clearance-lite` automates the passive assessment of HTTPS headers on web applications, ensuring compliance with OWASP standards. It checks six foundational security headers and writes a clean Markdown scorecard directly to the GitHub Job Summary. The action is particularly useful for US, UK, and European web launches by CCDEV Studio, offering a zero-dependency MIT Python 3.10+ solution.
---


Version updated for **https://github.com/ccdev-studio/web-clearance-lite** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ccdev-web-clearance-lite-passive-owasp-header-gate) to find the latest changes.

## Action Summary

The GitHub Action `web-clearance-lite` automates the passive assessment of HTTPS headers on web applications, ensuring compliance with OWASP standards. It checks six foundational security headers and writes a clean Markdown scorecard directly to the GitHub Job Summary. The action is particularly useful for US, UK, and European web launches by CCDEV Studio, offering a zero-dependency MIT Python 3.10+ solution.

## What's Changed

Initial MIT release of `ccdev-studio/web-clearance-lite`:

- Zero-dependency Python 3.10+ CLI auditing 6 foundational OWASP HTTPS headers (`HSTS`, strict `CSP`, `nosniff`, `Referrer-Policy`, `Permissions-Policy`, and clickjacking guard).
- Reusable composite GitHub Action (`uses: ccdev-studio/web-clearance-lite@v1.0.0`) publishing a Markdown scorecard to `$GITHUB_STEP_SUMMARY` with `score` and `verdict` outputs.
- Paired with the free 6-check live edge scanner & 32-check offline Pro CLI at https://audit.ccdev.uk/ and Remote MCP Server (`https://audit.ccdev.uk/mcp`).
