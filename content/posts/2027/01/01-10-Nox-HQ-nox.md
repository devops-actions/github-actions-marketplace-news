---
title: Nox Security Scanner
date: 2027-01-01 10:54:34 +00:00
tags:
  - Nox-HQ
  - GitHub Actions
draft: false
repo: https://github.com/Nox-HQ/nox
marketplace: https://github.com/marketplace/actions/nox-security-scanner
version: v1.77.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  Nox is a static analysis tool designed to identify security vulnerabilities in AI applications. It checks for prompt injection, embedding leakage, agent over-privilege, agent configuration execution surface, slopsquatting/crime of the century vulnerabilities, CVE variants, unverifiable dependency provenance, OWASP Top 10 and MCP threat coverage, cross-file AI taint, polyglot AIBOM, and verified plugin marketplace extensions. Nox is offline-first, no SaaS, and ensures your source code remains local while maintaining CI green and answering CISOs' questions.
---


Version updated for **https://github.com/Nox-HQ/nox** to version **v1.77.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nox-security-scanner) to find the latest changes.

## Action Summary

Nox is a static analysis tool designed to identify security vulnerabilities in AI applications. It checks for prompt injection, embedding leakage, agent over-privilege, agent configuration execution surface, slopsquatting/crime of the century vulnerabilities, CVE variants, unverifiable dependency provenance, OWASP Top 10 and MCP threat coverage, cross-file AI taint, polyglot AIBOM, and verified plugin marketplace extensions. Nox is offline-first, no SaaS, and ensures your source code remains local while maintaining CI green and answering CISOs' questions.

## What's Changed

## Nox v1.77.0 (2026-12-31T17:26:19Z)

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

- **You may see new findings.** nox now knows Node modules with the prefix `node:`, looks at every value in an argument, and follows more forms in JavaScript, Python and Ruby. A project that uses `node:` a lot can get many at once. A gate on new findings can turn red on the first scan after the update.
- **`.noxignore` works on committed files again**, where it had no effect since 1.5.0. Scans get quieter there. Please check that it leaves out only what you want: each report says how many files were left out, and by which setting.
- **The first scan fetches advisories again**, because a cached advisory now counts only for the source it came from.

### Security

- **A scanned project could change cached advisory data used in later scans of other projects.** The cache now keeps the sources apart. Affected are 1.31.0 to 1.76.0; severity medium. See [GHSA-c42f-3mq4-gc7f](https://github.com/Nox-HQ/nox/security/advisories/GHSA-c42f-3mq4-gc7f).

### New

- **`nox ci-gate` names the findings that failed it** ([#1460](https://github.com/Nox-HQ/nox/issues/1460)).
- **`scan.command_line_files: downgrade`**, off by default, rates TAINT-004 low when the program's own command line names the file ([#1565](https://github.com/Nox-HQ/nox/issues/1565)).

### Fixed

- **A container image that has only the kernel's header files**, such as `golang`, records the kernel's advisories at `info`. A container runs on its host's kernel ([#1649](https://github.com/Nox-HQ/nox/issues/1649)).
- **One advisory is rated the same on every scan** ([#1650](https://github.com/Nox-HQ/nox/issues/1650)).
- **Fewer false alarms** about SQL text that comes from the code, hosts that are checked, and values that Dapper and Rails bind.
- `nox ci-gate` no longer fails when a contribution to NOX Intelligence is not sent ([#1644](https://github.com/Nox-HQ/nox/issues/1644)).

### How much changes

In 47 public projects, 1,754 reports are gone and 629 are new; 531 of the new ones came up in a single project. Most of those gone were modules of Node itself that nox took for unknown packages.

**Homebrew:** use the full name, `brew install --cask felixgeelhaar/tap/nox`.

Everything else is in the [changelog](https://github.com/Nox-HQ/nox/blob/v1.77.0/CHANGELOG.md).

**Full Changelog**: https://github.com/nox-hq/nox/compare/v1.76.0...v1.77.0



