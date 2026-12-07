---
title: DBShield Database Guardrail Gate
date: 2026-12-07 14:30:57 +00:00
tags:
  - RitualDev-Lab
  - GitHub Actions
draft: false
repo: https://github.com/RitualDev-Lab/DBShield
marketplace: https://github.com/marketplace/actions/dbshield-database-guardrail-gate
version: v0.2.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  DBShield is a local wire-protocol SQL firewall, dry-run blast-radius sandbox, and non-blocking ChatOps approval proxy designed to stop AI coding agents from running `DROP TABLE`, bulk `DELETE`, or unindexed scans against your database. It works transparently with Claude Code, Cursor, Windsurf, and any SQL client or ORM, ensuring SOC 2, HIPAA, PCI-DSS v4.0, GDPR, and EU AI Act compliance without slowing engineers down.
---


Version updated for **https://github.com/RitualDev-Lab/DBShield** to version **v0.2.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dbshield-database-guardrail-gate) to find the latest changes.

## Action Summary

DBShield is a local wire-protocol SQL firewall, dry-run blast-radius sandbox, and non-blocking ChatOps approval proxy designed to stop AI coding agents from running `DROP TABLE`, bulk `DELETE`, or unindexed scans against your database. It works transparently with Claude Code, Cursor, Windsurf, and any SQL client or ORM, ensuring SOC 2, HIPAA, PCI-DSS v4.0, GDPR, and EU AI Act compliance without slowing engineers down.

## What's Changed

## What's Changed
* feat(mcp): add official Model Context Protocol server.json, smithery.yaml and registry workflow by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/22
* fix(ci): repair MCP manifest validation, pnpm9 docker build, scorecard ghcr and build-before-test ordering by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/23
* fix(mcp): match exact case RitualDev-Lab in server.json namespace by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/24
* feat: add mcpName to package.json for official MCP registry validation by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/25
* fix(tests): eliminate race condition in postgres-proxy safe query passthrough test by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/26
* chore(mcp): align server.json packages to published npm registry package by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/27
* feat(pypi): add publish-pypi workflow and bump dbshield-defense to 0.2.1 by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/28
* feat(sponsors): add FUNDING.yml and Dodo Payments sponsorship portal by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/29
* fix(security): remediate CodeQL vulnerabilities and harden OpenSSF Scorecard by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/30
* fix(security): remediate session token derivation, opaque cookie session storage, and report XSS sanitization by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/31
* feat(sandbox): add multi-replica distributed lock manager with monotonic fencing tokens by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/32
* feat(guard): AST lexical token normalizer, serializable envelopes & intent-effect gap (Phase 1) by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/33
* ci(release): add CycloneDX & SPDX SBOM generation to release workflow (Phase 1) by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/34
* feat: SQLite OS page-level VFS shim, Raft consensus coordinator & append-only HMAC-SHA256 audit ledger by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/35
* docs: add Intent vs. Effect hero positioning, thesis manifesto & dry-run sandboxing visual diagrams by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/36
* ci(deps): bump actions/attest-build-provenance from 2.2.3 to 4.2.2 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/46
* ci(deps): bump ossf/scorecard-action from 2.4.1 to 2.5.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/45
* ci(deps): bump actions/upload-pages-artifact from 3.0.1 to 5.0.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/37
* ci(deps): bump docker/setup-qemu-action from 3.2.0 to 4.4.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/38
* ci(deps): bump pnpm/action-setup from 4.0.0 to 6.1.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/39
* ci(deps): bump actions/deploy-pages from 4.0.5 to 5.0.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/40
* ci(deps): bump docker/setup-buildx-action from 3.7.1 to 4.4.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/41
* ci(deps): bump actions/setup-python from 5.4.0 to 7.1.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/42
* ci(deps): bump docker/metadata-action from 5.6.1 to 6.2.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/43
* ci(deps): bump sigstore/cosign-installer from 3.8.1 to 4.1.3 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/44
* feat(cli): add upgrade command for DBShield Team and Enterprise Hub checkouts by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/47
* fix(security): resolve hono vulnerabilities and configure osv-scanner by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/48
* chore(governance): add code of conduct, contributing, security, a11y, and issue templates by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/58
* chore(funding): add sponsor links and .github/FUNDING.yml by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/59
* feat(sandbox): detached lock-free dry-runs (immediate ROLLBACK), wire PII masking & ChatOps cards by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/60
* Phase 4: Non-Blocking Pre-Image Checksum Coordinator & Zero-Contention Concurrent Load Tests by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/61
* Phase 5: Standardized 5-Tier /docs Documentation Hierarchy by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/62
* Phase 6 (SEC-05): Remove Fail-Open continue-on-error on Publish & Release Workflows by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/63
* security(proxy,approval): PG Extended Query wire framing & replay-proof HMAC approval tokens (SEC-08) by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/64
* docs(readme): HN/Reddit-ready above-the-fold, 10s proxy demo & Charm VHS demo.tape by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/65
* docs(readme): embed live recorded terminal demo GIF (assets/demo.gif) by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/71
* docs: add LAUNCHGUIDE.md for automated MCP registry listing by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/72
* fix(security): resolve MCP registry security audit findings (CVEs, loopback defaults, live benchmark) by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/73
* ci(dependabot): ignore broken ossf/scorecard-action 2.6.0 by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/DBShield/pull/75
* ci(deps): synchronize all codeql-action steps to v4.39.4 by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/DBShield/pull/79
* feat(rust): add dbshield-core unit tests, README & crates.io publish workflow by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/DBShield/pull/80
* docs(phase3): add Keep a Changelog CHANGELOG.md by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/DBShield/pull/81
* feat(phase5): add Cargo categories/homepage, Glama config, and Python py.typed by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/DBShield/pull/82
* ci(deps): bump anchore/sbom-action from 0.24.3 to 0.24.4 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/86
* ci(deps): bump the codeql-action group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/85
* chore(deps): bump @types/node from 26.6.6 to 26.6.11 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/84
* ci(deps): bump sigstore/cosign-installer from 4.1.3 to 4.1.4 by @dependabot[bot] in https://github.com/RitualDev-Lab/DBShield/pull/83
* feat: Phases 1-5 security, CI, SSO/RLS, observability/wire & compliance/HA upgrades by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/87
* feat(demo,docs): add live disaster demo CLI, recording & Team Rollout SOC 2 CTA by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/88
* fix(seo): unify SEO, AEO, AIO, and GEO metadata and discovery by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/89
* fix(pages): include hidden .well-known files in GitHub Pages deploy by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/90
* docs: add live Glama MCP Server badge to README by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/91
* docs(seo): AEO quickstarts, comparison tables, FAQs, OG cards & sameAs by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/92
* chore(release): prepare v0.2.2 by @divyanshujethi in https://github.com/RitualDev-Lab/DBShield/pull/93

## New Contributors
* @Ritual-Dev-Git made their first contribution in https://github.com/RitualDev-Lab/DBShield/pull/75

**Full Changelog**: https://github.com/RitualDev-Lab/DBShield/compare/v0.2.1...v0.2.2
