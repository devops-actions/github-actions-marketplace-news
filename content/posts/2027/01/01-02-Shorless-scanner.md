---
title: Shorless PQC & CycloneDX 1.6 CBOM Scanner
date: 2027-01-01 02:41:15 +00:00
tags:
  - Shorless
  - GitHub Actions
draft: false
repo: https://github.com/Shorless/scanner
marketplace: https://github.com/marketplace/actions/shorless-pqc-cyclonedx-1-6-cbom-scanner
version: v1.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Shorless** is a post-quantum (PQC) DevSecOps scanner that automates the detection and remediation of cryptographic vulnerabilities in code, infrastructure, and networks. It generates CycloneDX 1.6 CBOMs, supports multiple languages and technologies, and can automatically create Pull Requests for fixes.
---


Version updated for **https://github.com/Shorless/scanner** to version **v1.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shorless-pqc-cyclonedx-1-6-cbom-scanner) to find the latest changes.

## Action Summary

**Shorless** is a post-quantum (PQC) DevSecOps scanner that automates the detection and remediation of cryptographic vulnerabilities in code, infrastructure, and networks. It generates CycloneDX 1.6 CBOMs, supports multiple languages and technologies, and can automatically create Pull Requests for fixes.

## What's Changed

### Correctif Télémétrie Score 100/100 (0 alerte), Filtrage Strict Badge SVG & Workflow CI Séparé

- Correction de la télémétrie SaaS, de l'export CBOM/HTML et des Webhooks lorsqu'un dépôt obtient 0 alerte (Score PQC 100/100 — Grade A) : la sortie anticipée n'ignore plus `--api-key`, `--cbom`, `--report-html` ni `--webhook-url`.
- Correction du filtrage par projet dans `api_badge.php` afin que le badge SVG `project=Shorless/scanner` n'affiche strictement que les scans du dépôt ciblé.
- Ajout de `.shorlessignore` à la racine du dépôt (exclusion de `test_env/*`) et séparation dans `.github/workflows/test-shorless-action.yml` entre l'audit réel du dépôt (badge 100/100) et le self-test local sur les fixtures vulnérables `./test_env`.
