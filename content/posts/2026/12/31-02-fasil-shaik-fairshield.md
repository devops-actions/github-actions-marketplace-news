---
title: FairShield Security Scan
date: 2026-12-31 02:26:50 +00:00
tags:
  - fasil-shaik
  - GitHub Actions
draft: false
repo: https://github.com/fasil-shaik/fairshield
marketplace: https://github.com/marketplace/actions/fairshield-security-scan
version: v0.3.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  FairShield is an open-source security scanner and agent that provides integrated layers of defense against leaked secrets, injection/safety bugs, and overprivileged configurations. It automates the discovery and reporting of vulnerabilities across multiple programming languages, and also includes a gateway to authenticate agents securely and enforce usage quotas. The action supports various formats for outputting reports and can be used via `npx` or from source code.
---


Version updated for **https://github.com/fasil-shaik/fairshield** to version **v0.3.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fairshield-security-scan) to find the latest changes.

## Action Summary

FairShield is an open-source security scanner and agent that provides integrated layers of defense against leaked secrets, injection/safety bugs, and overprivileged configurations. It automates the discovery and reporting of vulnerabilities across multiple programming languages, and also includes a gateway to authenticate agents securely and enforce usage quotas. The action supports various formats for outputting reports and can be used via `npx` or from source code.

## What's Changed

- fix: floating runtime CVE severities, safe-code FPs, shadowing bypasses, coverage gaps, and add examples/vulnerable-app with EXPECTED.md (3a44817)
- feat: add universal polyglot rules (PHP, Java, Shell, Ruby, Go, Rust, C/C++), runtime CVEs (PHP2Shell/Node/Java/Rust), and php.ini/Cargo.toml/web.xml config checks (fd4b226)
- fix: suppress --staged stderr, tighten shadowing regex, wire AI tools/list & stdio pinning, enforce AI allowlist on data, support multiline TF locals, graceful --rules errors, and update README (8e3a9e3)
- feat: wire aiResponseCheck in gateway/stdio, AI host allowlist & symlink check, Terraform locals, rug-pull removed tools, per-agent cost/behavior alerts, and policy-as-code --rules (d9e1f70)
- feat: harden AI endpoints/timeout/escaping/parallelism, PNG chunk budget, Terraform brace parser, rug-pull/cost alerts, and Dockerfile (03f05d5)
- feat: image steganography validation, Terraform var resolution, Go/Python SBOM fixes, approvedIds hard cap, opt-in AI poisoning/injection scans, and HANDOFF update (c2259d9)
- fix: full image data-URI validation, cidr_ipv4/v6 & var defaults, shadowing cache TTL, per-file licenses, Python editable/URL SBOM, approvedIds cap, and clean --staged errors (d9fc976)
- fix: harden exfil image validation, staged index scan, cross-upstream shadowing, Terraform rules, license summary, Python SBOM, and approvedIds cleanup (8d15cb1)
- fix: harden Terraform ingress, approval binding/cap/args, runtime MCP shadowing, exfil split-arg, SBOM/licenses, git-history, and staged hook (be81647)
- feat: add pre-commit hook, Slack/Discord webhook alerts, multi-ecosystem SBOM, and npm publish readiness (e25c489)
