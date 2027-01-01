---
title: CybeRapid Fix Check
date: 2027-01-01 01:56:16 +00:00
tags:
  - appsec-labs
  - GitHub Actions
draft: false
repo: https://github.com/appsec-labs/cyberapid-fix-check
marketplace: https://github.com/marketplace/actions/cyberapid-fix-check
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of asking CybeRapid by AppSec Labs to perform fix checks or release checks on projects or covers. It simplifies the integration between GitHub workflows and the CybeRapid portal, allowing developers to manage security assessments without manual intervention. The action provides a straightforward way to trigger these checks as part of deployment workflows, ensuring that all known issues are addressed before releases.
---


Version updated for **https://github.com/appsec-labs/cyberapid-fix-check** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cyberapid-fix-check) to find the latest changes.

## Action Summary

This GitHub Action automates the process of asking CybeRapid by AppSec Labs to perform fix checks or release checks on projects or covers. It simplifies the integration between GitHub workflows and the CybeRapid portal, allowing developers to manage security assessments without manual intervention. The action provides a straightforward way to trigger these checks as part of deployment workflows, ensuring that all known issues are addressed before releases.

## What's Changed

A release check can now be asked for too: set `request: release-test` and your `cover-id`, right after you deploy a new release. Release checks must be set up for your cover, and need an API key created with "This key may start tests" ticked.

A fix check works as before, and each one uses one of the retest rounds included in your agreement. Use it as `appsec-labs/cyberapid-fix-check@v1`.
