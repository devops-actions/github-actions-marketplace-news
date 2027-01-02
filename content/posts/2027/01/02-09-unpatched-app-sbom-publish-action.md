---
title: "Send SBOM to Unpatched"
date: 2027-01-02 09:26:18 +00:00
tags:
  - "unpatched-app"
  - GitHub Actions
draft: false
repo: "https://github.com/unpatched-app/sbom-publish-action"
marketplace: "https://github.com/marketplace/actions/send-sbom-to-unpatched"
version: "v1.2.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action scans container images and their associated codebases to generate Software Bill of Materials (SBOMs) containing information about their dependencies. It then sends this SBOM to the Unpatched platform, which provides insights into vulnerabilities and support dates for the software components. The action can scan both Docker images and local folders, supports various package managers, and allows for configurable failure behavior on vulnerability detection."
---


Version updated for **https://github.com/unpatched-app/sbom-publish-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/send-sbom-to-unpatched) to find the latest changes.

## Action Summary

This GitHub Action scans container images and their associated codebases to generate Software Bill of Materials (SBOMs) containing information about their dependencies. It then sends this SBOM to the Unpatched platform, which provides insights into vulnerabilities and support dates for the software components. The action can scan both Docker images and local folders, supports various package managers, and allows for configurable failure behavior on vulnerability detection.

## What's Changed

- Merge pull request #5 from unpatched-app/claude/project-thread-ivhuzf (e851bb8)
- Fail on vulnerabilities when asked with fail-on (b195af4)
- Merge pull request #4 from unpatched-app/claude/project-thread-e2o03z (65054ac)
- Remove the note about Maven from the README (be6ece4)
- Merge pull request #3 from unpatched-app/claude/project-thread-e2o03z (4bb3241)
- Scan a folder without an image (52fdf7e)
- Merge pull request #2 from unpatched-app/claude/project-thread-e2o03z (5048862)
- Shorten the description for the Marketplace (8c03ca3)
- Merge pull request #1 from unpatched-app/claude/project-thread-e2o03z (e410d26)
- Add an action that scans an image and sends the SBOM to Unpatched (87a0715)
