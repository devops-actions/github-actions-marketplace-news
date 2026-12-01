---
title: Simpli Gatehouse Guard
date: 2026-12-01 22:47:59 +00:00
tags:
  - simpli-software
  - GitHub Actions
draft: false
repo: https://github.com/simpli-software/simpli-guard
marketplace: https://github.com/marketplace/actions/simpli-gatehouse-guard
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `simpli-guard` is a GitHub Action designed to automate security scanning of repositories and domains. It uses various open-source scanners like OpenGrep, osv-scanner, gitleaks, Trivy, and zizmor to detect security issues such as code vulnerabilities, dependencies, secrets, IaC/config, GitHub Actions workflows, container images, licenses, and live attack surfaces. The action runs as part of the Simpli Gatehouse project and can be configured via a simple setup process that prompts users for input on various settings such as severity thresholds, categories to disable, live-surface URLs, and whether to use Claude triage.
---


Version updated for **https://github.com/simpli-software/simpli-guard** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/simpli-gatehouse-guard) to find the latest changes.

## Action Summary

`simpli-guard` is a GitHub Action designed to automate security scanning of repositories and domains. It uses various open-source scanners like OpenGrep, osv-scanner, gitleaks, Trivy, and zizmor to detect security issues such as code vulnerabilities, dependencies, secrets, IaC/config, GitHub Actions workflows, container images, licenses, and live attack surfaces. The action runs as part of the Simpli Gatehouse project and can be configured via a simple setup process that prompts users for input on various settings such as severity thresholds, categories to disable, live-surface URLs, and whether to use Claude triage.

## What's Changed

Trust fixes. No security advisory.

- Scanner and rules downloads now fail closed: if a download cannot be verified, the check fails instead of continuing.
- A pull request can no longer lower its own findings.
- Existing pins stay on the old commit until you bump the SHA in your workflow to the new release.

