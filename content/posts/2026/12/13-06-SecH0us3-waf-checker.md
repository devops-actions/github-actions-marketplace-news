---
title: WAF Security Audit
date: 2026-12-13 06:49:46 +00:00
tags:
  - SecH0us3
  - GitHub Actions
draft: false
repo: https://github.com/SecH0us3/waf-checker
marketplace: https://github.com/marketplace/actions/waf-security-audit
version: v1.10.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The WAF Checker action is designed to test the effectiveness of a Web Application Firewall (WAF) against common web attacks. It can be used as a Cloudflare Worker with an interactive user interface or as a standalone Node.js CLI tool. The action provides comprehensive testing features, including core testing, reverse engineering, and virtual patching capabilities for various WAF platforms.
---


Version updated for **https://github.com/SecH0us3/waf-checker** to version **v1.10.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/waf-security-audit) to find the latest changes.

## Action Summary

The WAF Checker action is designed to test the effectiveness of a Web Application Firewall (WAF) against common web attacks. It can be used as a Cloudflare Worker with an interactive user interface or as a standalone Node.js CLI tool. The action provides comprehensive testing features, including core testing, reverse engineering, and virtual patching capabilities for various WAF platforms.

## What's Changed

## What's Changed
* feat: detect path-based open redirects (/%2fevil.com -> Location: //evil.com) by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/193
* build(deps-dev): bump wrangler from 4.158.0 to 4.169.0 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/192
* build(deps): bump undici from 8.13.1 to 8.14.0 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/191
* build(deps-dev): bump fast-check from 4.10.2 to 4.11.0 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/189
* build(deps-dev): bump @types/node from 26.6.3 to 26.6.11 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/190
* feat: first-class bot-management challenge verdict + new vendors by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/177
* chore(deps): sync lockfile with @types/node bump by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/194
* feat: verify fixes with --retest (replay only previous findings) by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/195
* feat(cli): origin-discover command to find IPs that bypass the WAF by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/196
* feat: finding severity and a "Fix First" priority list by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/197
* fix(worker): UI scans were always padded with 16KB of junk by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/198
* feat(worker): retest open findings from the Web UI by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/199
* feat(worker): find origin IPs from the Web UI by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/200
* build(deps): bump undici from 8.14.0 to 8.14.1 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/202
* feat: add Host:port WAF rule bypass check by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/203
* build(deps-dev): bump wrangler from 4.169.0 to 4.171.0 by @dependabot[bot] in https://github.com/SecH0us3/waf-checker/pull/201
* chore(release): bump @waf-checker/cli and core to 1.10.0 by @SecH0us3 in https://github.com/SecH0us3/waf-checker/pull/204


**Full Changelog**: https://github.com/SecH0us3/waf-checker/compare/v1.9.0...v1.10.0
