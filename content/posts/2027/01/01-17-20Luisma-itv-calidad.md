---
title: ITV Code Gate — 7-Station Quality & Security Audit
date: 2027-01-01 17:53:16 +00:00
tags:
  - 20Luisma
  - GitHub Actions
draft: false
repo: https://github.com/20Luisma/itv-calidad
marketplace: https://github.com/marketplace/actions/itv-code-gate-7-station-quality-security-audit
version: v1.15.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Itv de Código is an action that automatically analyzes your project (Node.js/TypeScript, PHP, Python, .NET/C#, Go or Flutter/Dart) before pushing code to Git. It checks for syntax, types, tests, filtered secrets, CVEs, accessibility, and technical debt without modifying or deleting files.
---


Version updated for **https://github.com/20Luisma/itv-calidad** to version **v1.15.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/itv-code-gate-7-station-quality-security-audit) to find the latest changes.

## Action Summary

Itv de Código is an action that automatically analyzes your project (Node.js/TypeScript, PHP, Python, .NET/C#, Go or Flutter/Dart) before pushing code to Git. It checks for syntax, types, tests, filtered secrets, CVEs, accessibility, and technical debt without modifying or deleting files.

## What's Changed

## Security & Acknowledgements
- Updated MCP tool safety annotations in `run_itv` and `audit_data_invariants` to `readOnlyHint: false`, `destructiveHint: true`, `idempotentHint: false`, and `openWorldHint: true`, so MCP clients prompt for confirmation before executing target repository test/E2E suites or custom invariant commands.
- Isolated `get_security_checklist` to run **Station 4 (`SecurityCvesStation`) only** without executing target test suites or `itv.invariants.json`, and marked `openWorldHint: true` to reflect external dependency audit queries.
- Thanks to **Nadav Alkaslassy** for privately and responsibly reporting the `run_itv` MCP annotation issue.

## What's Changed
* fix(security): detectar DEPLOY_USER=root en .env*.example, dejar de rastrear memoria local y 0 CVEs by @20Luisma in https://github.com/20Luisma/itv-calidad/pull/48
* fix(security,mcp): corregir anotaciones MCP de seguridad y aislar get_security_checklist a Estación 4 by @20Luisma in https://github.com/20Luisma/itv-calidad/pull/49

**Full Changelog**: https://github.com/20Luisma/itv-calidad/compare/v1.15.0...v1.15.1
