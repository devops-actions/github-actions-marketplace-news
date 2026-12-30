---
title: Post-Quantum Cryptography (PQC) & CycloneDX CBOM Gate
date: 2026-12-30 02:20:56 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/pqc-cbom-readiness-gate
marketplace: https://github.com/marketplace/actions/post-quantum-cryptography-pqc-cyclonedx-cbom-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action and standalone CLI, `node24`, audit post-quantum cryptographic readiness across various programming languages and frameworks, including Node.js/TypeScript, Java, Python, Go, C#, .NET, OpenSSL, Nginx, Envoy, Terraform, and Kubernetes. It generates a CycloneDX 1.6 CBOM JSON artifact with detailed cryptographic properties and OIDs, provides a deterministic A–F PQC readiness grade, and outputs SARIF 2.1.0 reports for code scanning. The action is zero-dependency and does not collect any personal or sensitive information.
---


Version updated for **https://github.com/datadock-labs/pqc-cbom-readiness-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/post-quantum-cryptography-pqc-cyclonedx-cbom-gate) to find the latest changes.

## Action Summary

This GitHub Action and standalone CLI, `node24`, audit post-quantum cryptographic readiness across various programming languages and frameworks, including Node.js/TypeScript, Java, Python, Go, C#, .NET, OpenSSL, Nginx, Envoy, Terraform, and Kubernetes. It generates a CycloneDX 1.6 CBOM JSON artifact with detailed cryptographic properties and OIDs, provides a deterministic A–F PQC readiness grade, and outputs SARIF 2.1.0 reports for code scanning. The action is zero-dependency and does not collect any personal or sensitive information.

## What's Changed

Offline Post-Quantum Cryptography (CNSA 2.0 / NIST FIPS 203-205) & CycloneDX CBOM gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-pqc-cbom-readiness-gate.html
- Support: https://datadock-labs.github.io/support.html
