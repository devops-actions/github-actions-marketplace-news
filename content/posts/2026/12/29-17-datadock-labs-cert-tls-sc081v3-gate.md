---
title: X.509 & TLS SC-081v3 Compliance Gate
date: 2026-12-29 17:08:16 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/cert-tls-sc081v3-gate
marketplace: https://github.com/marketplace/actions/x-509-tls-sc-081v3-compliance-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action uses a zero-dependency, Node.js ESM CLI to enforce X.509 certificate hygiene, CA/B Forum Ballot SC-081v3 lifetime readiness, TLS/Ingress/Server/IaC hardening, Kubernetes `cert-manager`, and Azure Key Vault certificate policies before merge. It performs checks on the specified directory or file for expired, expiring, and weak certificates, and outputs detailed reports in SARIF format. The action is configurable with various inputs to customize scan settings and output formats.
---


Version updated for **https://github.com/datadock-labs/cert-tls-sc081v3-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/x-509-tls-sc-081v3-compliance-gate) to find the latest changes.

## Action Summary

The GitHub Action uses a zero-dependency, Node.js ESM CLI to enforce X.509 certificate hygiene, CA/B Forum Ballot SC-081v3 lifetime readiness, TLS/Ingress/Server/IaC hardening, Kubernetes `cert-manager`, and Azure Key Vault certificate policies before merge. It performs checks on the specified directory or file for expired, expiring, and weak certificates, and outputs detailed reports in SARIF format. The action is configurable with various inputs to customize scan settings and output formats.

## What's Changed

Offline X.509 certificate expiry, CA/B Forum SC-081v3 (200d/100d/47d) and TLS/Kubernetes/NGINX/Terraform/Bicep compliance gate (14 rules TLS-001..TLS-014). Zero deps, zero egress, node24, SARIF 2.1.0 + RFC 4180 CSV + SHA-256 JSON. 62/62 tests PASS.
