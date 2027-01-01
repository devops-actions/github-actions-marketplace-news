---
title: CRA SBOM Kit
date: 2027-01-01 01:48:35 +00:00
tags:
  - lukaso-hub
  - GitHub Actions
draft: false
repo: https://github.com/lukaso-hub/cra-sbom-kit
marketplace: https://github.com/marketplace/actions/cra-sbom-kit
version: v0.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the creation of BSI TR-03183-2 CycloneDX SBOMs, vulnerability scanning using OSV.dev and KEVs, serverless monitoring for compliance with Article 14 of the EU Cyber Resilience Act (CRA), and checks repo hygiene. It provides a zero-dependency solution for software teams to enhance their Git-native CRA compliance in minutes without vendor lock-in or external servers.
---


Version updated for **https://github.com/lukaso-hub/cra-sbom-kit** to version **v0.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cra-sbom-kit) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of BSI TR-03183-2 CycloneDX SBOMs, vulnerability scanning using OSV.dev and KEVs, serverless monitoring for compliance with Article 14 of the EU Cyber Resilience Act (CRA), and checks repo hygiene. It provides a zero-dependency solution for software teams to enhance their Git-native CRA compliance in minutes without vendor lock-in or external servers.

## What's Changed

- Shorten action.yml description under GitHub Marketplace 125-char limit (77bd714)
- Use concise Marketplace-friendly name in action.yml (4cba928)
- Switch README quickstart to published npx cra-sbom-kit (b934329)
- Fix npm bin path, repository URL, and enforce LF line endings for CLI (41e0362)
- Prepare npm package metadata and use working npx github: quickstart (31e757b)
- Harden action.yml against CWE-78, add idempotent issue updates, preserve SBOM dependency graph, add PR example and .cra-vex.json (79a4dbf)
- Initial MIT release of cra-sbom-kit (BSI TR-03183-2 enricher, OpenVEX suppression, repo hygiene, serverless release monitor) (2f3254f)
