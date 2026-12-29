---
title: Nox Security Scanner
date: 2026-12-29 12:21:19 +00:00
tags:
  - Nox-HQ
  - GitHub Actions
draft: false
repo: https://github.com/Nox-HQ/nox
marketplace: https://github.com/marketplace/actions/nox-security-scanner
version: v1.76.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  Nox is an open-source static analyzer for AI applications that detects vulnerabilities in LLMs and their dependencies without requiring internet access. It automates security checks for prompt injection, embedding leakage, agent over-privilege, and other issues related to AI application development. Nox provides comprehensive coverage of OWASP Top 10 and MCP Top 10 threats, including full threat coverage mapped to the LLM and MCP Top 10.
---


Version updated for **https://github.com/Nox-HQ/nox** to version **v1.76.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nox-security-scanner) to find the latest changes.

## Action Summary

Nox is an open-source static analyzer for AI applications that detects vulnerabilities in LLMs and their dependencies without requiring internet access. It automates security checks for prompt injection, embedding leakage, agent over-privilege, and other issues related to AI application development. Nox provides comprehensive coverage of OWASP Top 10 and MCP Top 10 threats, including full threat coverage mapped to the LLM and MCP Top 10.

## What's Changed

## Nox v1.76.0 (2026-12-29T10:38:01Z)

Language-agnostic security scanner with first-class AI application security.

### Installation

#### macOS/Linux (Homebrew)
```bash
brew install --cask felixgeelhaar/tap/nox
```

#### Direct Download
Download the appropriate archive for your platform from the assets below.

### What's Changed

### Before you update

- **You may see new findings.** Most of them are in Go, C#, JavaScript, Python and Java.
- **SQL findings of level medium are new in Go.** What SQLI-001 reported before stays high, so a build that stops at high isn't stopped by them. To stop at them as well, set `fail_on` to `medium`.
- **Dockerfiles with several stages:** an inline `nox:ignore` for IAC-121, IAC-122 or IAC-124 belongs above the last `FROM` now. nox names every waiver that matches nothing.

### Security

- **`nox fix --actions` no longer changes files outside the repository.** It followed a link in place of a workflow or action file, and could update the action pins in the file behind it. Affected are 1.4.0 to 1.75.2; severity low. See [GHSA-6h5q-48p7-3v8p](https://github.com/Nox-HQ/nox/security/advisories/GHSA-6h5q-48p7-3v8p).

### Found now, missed before

- **SQL in Go:** queries in backticks, and queries kept in a variable first (SQLI-001, [#1575](https://github.com/Nox-HQ/nox/issues/1575), [#1576](https://github.com/Nox-HQ/nox/issues/1576))
- **C#:** what a controller's action is called with counts as user input ([#1532](https://github.com/Nox-HQ/nox/issues/1532)), and nox knows the raw SQL calls of Entity Framework Core and Dapper ([#1589](https://github.com/Nox-HQ/nox/issues/1589), [#1598](https://github.com/Nox-HQ/nox/issues/1598))
- **Commands:** shell options kept in a variable (CMDI-001, [#1554](https://github.com/Nox-HQ/nox/issues/1554)), and in Ruby a shell started and written to on several lines ([#1588](https://github.com/Nox-HQ/nox/issues/1588)). The remaining cases of #1588 follow in the next version
- **Requests to a user's address:** more HTTP clients in Java and Kotlin ([#1416](https://github.com/Nox-HQ/nox/issues/1416)), and an address read back from a database ([#1439](https://github.com/Nox-HQ/nox/issues/1439))
- **Values from a request:** followed through named arguments, through functions that return them, and in statements on the line of their condition ([#1547](https://github.com/Nox-HQ/nox/issues/1547), [#1584](https://github.com/Nox-HQ/nox/issues/1584), [#1587](https://github.com/Nox-HQ/nox/issues/1587), [#1590](https://github.com/Nox-HQ/nox/issues/1590))
- **Images:** a `HEALTHCHECK`, `USER` or `LABEL` in a build stage no longer hides that the final image has none ([#1557](https://github.com/Nox-HQ/nox/issues/1557))
- **Logs:** a prompt or key logged by a call over several lines (AI-006, AI-007, [#1535](https://github.com/Nox-HQ/nox/issues/1535))

### No longer reported

- Values that are only bound to a query ([#1562](https://github.com/Nox-HQ/nox/issues/1562), [#1585](https://github.com/Nox-HQ/nox/issues/1585))
- Addresses whose server the code names, with a value only behind it ([#1526](https://github.com/Nox-HQ/nox/issues/1526))
- A Python name that is just called `input` ([#1578](https://github.com/Nox-HQ/nox/issues/1578))
- Manual triggers of a workflow that can do no harm ([#1528](https://github.com/Nox-HQ/nox/issues/1528))
- Prompts of programs that use no model ([#1574](https://github.com/Nox-HQ/nox/issues/1574))
- Placeholder addresses of a local database: shown as info instead ([#1550](https://github.com/Nox-HQ/nox/issues/1550))

### How much changes

We scanned 177 projects with 1.75.2 and with this version: 14,752 findings before, 14,729 after. 113 are gone and 90 are new. In Dockerfiles with several stages, 177 findings moved to another line. 60 placeholder addresses of a local database went from critical to info.

Many of the new findings are places to check, not certain flaws. Two known false alarms, also in 1.75.2: a host checked against a list ([#1604](https://github.com/Nox-HQ/nox/issues/1604)), and values in the hash of Rails' `where` ([#1605](https://github.com/Nox-HQ/nox/issues/1605)).

**Homebrew:** use the full name, `brew install --cask felixgeelhaar/tap/nox`.

Everything else is in the [changelog](https://github.com/Nox-HQ/nox/blob/v1.76.0/CHANGELOG.md).

**Full Changelog**: https://github.com/nox-hq/nox/compare/v1.75.2...v1.76.0

