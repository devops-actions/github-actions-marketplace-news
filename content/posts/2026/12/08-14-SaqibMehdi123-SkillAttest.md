---
title: SkillAttest
date: 2026-12-08 14:43:08 +00:00
tags:
  - SaqibMehdi123
  - GitHub Actions
draft: false
repo: https://github.com/SaqibMehdi123/SkillAttest
marketplace: https://github.com/marketplace/actions/skillattest
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SkillAttest is an open-source tool that provides a trust layer for AI agent skills. It scans, sandbox-tests, and cryptographically certifies any agent skill — in CI or offline. Key capabilities include:
  
  - **Security Rules**: 22 security rules across 7 packs.
  - **Sandboxing**: Functionality testing within Linux user/mount/PID/network namespaces.
  - **Certification**: Signed certificates with grade, score, findings, content hash, and expiry.
  - **Offline First**: No network interaction unless explicitly allowed.
  - **CI Native**: Stable exit codes and SARIF 2.1.0 for GitHub code scanning.
---


Version updated for **https://github.com/SaqibMehdi123/SkillAttest** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillattest) to find the latest changes.

## Action Summary

SkillAttest is an open-source tool that provides a trust layer for AI agent skills. It scans, sandbox-tests, and cryptographically certifies any agent skill — in CI or offline. Key capabilities include:

- **Security Rules**: 22 security rules across 7 packs.
- **Sandboxing**: Functionality testing within Linux user/mount/PID/network namespaces.
- **Certification**: Signed certificates with grade, score, findings, content hash, and expiry.
- **Offline First**: No network interaction unless explicitly allowed.
- **CI Native**: Stable exit codes and SARIF 2.1.0 for GitHub code scanning.

## What's Changed

- Merge pull request #6 from SaqibMehdi123/feat/ignore-file-and-detection (f645128)
- fix: read the ignore file with the built-in YAML parser, not PyYAML (e915a9f)
- feat(rules): 2026.12.4 - catch five evasions, fix two false blocks (v0.5.0) (73c4159)
- feat: .skillattest-ignore.yaml per-file waivers; clearer verify and certify output (8100ebb)
- Merge pull request #5 from SaqibMehdi123/feat/keyless-and-benchmark (075d225)
- ci(keyless): capture expected non-zero exits instead of aborting (e526203)
- fix(ci): make the 0.4.0 test suite pass on GitHub runners (541b84a)
- feat(benchmark): public, reproducible benchmark with CI regression gate (cccd1d0)
- feat(cert): keyless certificate signing with Sigstore (0a5a826)
- feat: one-command `skillattest check`, `verify <folder>`, automatic sandbox choice (v0.4.0) (ed3b151)
