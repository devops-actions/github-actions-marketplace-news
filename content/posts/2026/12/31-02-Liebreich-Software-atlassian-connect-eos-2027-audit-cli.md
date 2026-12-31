---
title: Atlassian Connect EOS 2027 Audit Gate
date: 2026-12-31 02:11:20 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/atlassian-connect-eos-2027-audit-cli
marketplace: https://github.com/marketplace/actions/atlassian-connect-eos-2027-audit-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action audits Atlassian Connect and Forge applications to detect deprecated configurations that may affect compliance with end-of-support (EoS) policies. Key features include identifying legacy `atlassian-connect.json` descriptors, external egress domains, broad Connect scopes, and zero-egress readiness in Forge manifests. The action can be used to quickly identify potential issues before the EoS date and helps ensure application security and compliance.
---


Version updated for **https://github.com/Liebreich-Software/atlassian-connect-eos-2027-audit-cli** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/atlassian-connect-eos-2027-audit-gate) to find the latest changes.

## Action Summary

This GitHub Action audits Atlassian Connect and Forge applications to detect deprecated configurations that may affect compliance with end-of-support (EoS) policies. Key features include identifying legacy `atlassian-connect.json` descriptors, external egress domains, broad Connect scopes, and zero-egress readiness in Forge manifests. The action can be used to quickly identify potential issues before the EoS date and helps ensure application security and compliance.

## What's Changed

Zero-dependency, zero-egress Node 20 CLI & GitHub Action auditing legacy atlassian-connect.json descriptors, external baseUrl egress, broad scopes (ADMIN / ACT_AS_USER / WRITE / DELETE), and Forge manifest.yml Runs-on-Atlassian readiness with SARIF 2.1.0 output. Interactive zero-egress browser risk grader: https://liebreichsoftware.com/tools/atlassian/connect-eos-scanner/ · 20% Solution Partner Hub: https://liebreichsoftware.com/partners/
