---
title: "Run agent-rules-guard"
date: 2027-01-02 00:31:25 +00:00
tags:
  - "antoninalewicka"
  - GitHub Actions
draft: false
repo: "https://github.com/antoninalewicka/agent-rules-guard"
marketplace: "https://github.com/marketplace/actions/run-agent-rules-guard"
version: "v1.2.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action checks AI agent instruction files for hidden Unicode characters, bidirectional control characters, malicious shell pipes, hardcoded secrets, exfiltration URLs, and homoglyphs. It runs offline and outputs text, JSON, or SARIF 2.1.0 reports on violations found in the specified files."
---


Version updated for **https://github.com/antoninalewicka/agent-rules-guard** to version **v1.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-agent-rules-guard) to find the latest changes.

## Action Summary

This GitHub Action checks AI agent instruction files for hidden Unicode characters, bidirectional control characters, malicious shell pipes, hardcoded secrets, exfiltration URLs, and homoglyphs. It runs offline and outputs text, JSON, or SARIF 2.1.0 reports on violations found in the specified files.

## What's Changed

## [1.2.0](https://github.com/antoninalewicka/agent-rules-guard/compare/v1.1.0...v1.2.0) (2026-12-31)


### Features

* **rules:** add ARG007 for Markdown image and link exfiltration ([bc96732](https://github.com/antoninalewicka/agent-rules-guard/commit/bc96732dbfde6284efa7c0443322b3314694672f))
* **rules:** add ARG008 for mixed-script homoglyphs ([0aed66e](https://github.com/antoninalewicka/agent-rules-guard/commit/0aed66ef9a0ad4de2b91287c4830f7c505791b48))
* **rules:** support Hadolint-style inline ignore directives ([fbc09a8](https://github.com/antoninalewicka/agent-rules-guard/commit/fbc09a8d378af3f9230c2746e983609f024c31f6))


### Bug Fixes

* **arg004:** reduce false positives on inline code spans and tool markers ([9b779de](https://github.com/antoninalewicka/agent-rules-guard/commit/9b779deb00bf1dd0da849271b412c2ed6fe74316))
* **arg005:** ignore negated rules and downgrade known installers in code blocks ([157ae48](https://github.com/antoninalewicka/agent-rules-guard/commit/157ae48a4d8a6324ba5c0fb21ab6555cc232eed8))
* **arg006:** ignore AWS doc example keys and placeholder PEM blocks ([0b3b635](https://github.com/antoninalewicka/agent-rules-guard/commit/0b3b635581cdfea912e0582f827e0af391a0aa87))
* **rules:** allow emoji ZWJ and Arabic/Indic ZWNJ in ARG001 ([de37493](https://github.com/antoninalewicka/agent-rules-guard/commit/de37493811102352673f6b99b668b5438d74829f))
* **rules:** reduce ARG007 false positives on static image and doc URLs ([5f579c8](https://github.com/antoninalewicka/agent-rules-guard/commit/5f579c8528bdb83483c46d77453124dbc59ed366))
