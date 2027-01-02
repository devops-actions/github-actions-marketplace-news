---
title: "Clean Runner for Docker Builds"
date: 2027-01-01 23:00:19 +00:00
tags:
  - "sctg-development"
  - GitHub Actions
draft: false
repo: "https://github.com/sctg-development/clean-image-for-docker"
marketplace: "https://github.com/marketplace/actions/clean-runner-for-docker-builds"
version: "v3"
dependentsNumber: "5"
actionType: "Composite"
actionSummary: "This GitHub Action cleans up unnecessary packages and files from GitHub runners to optimize disk space specifically for Docker multi-architecture builds. It removes development tools, browsers, databases, cloud CLI tools, testing tools, documentation, Android SDKs, cached tool versions, and SDK directories. The action reports the amount of disk space saved after cleaning, making it useful for managing large workflows that generate a lot of build artifacts."
---


Version updated for **https://github.com/sctg-development/clean-image-for-docker** to version **v3**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/clean-runner-for-docker-builds) to find the latest changes.

## Action Summary

This GitHub Action cleans up unnecessary packages and files from GitHub runners to optimize disk space specifically for Docker multi-architecture builds. It removes development tools, browsers, databases, cloud CLI tools, testing tools, documentation, Android SDKs, cached tool versions, and SDK directories. The action reports the amount of disk space saved after cleaning, making it useful for managing large workflows that generate a lot of build artifacts.

## What's Changed

- Merge pull request #1 from sctg-development/feat/v3 (5304ad2)
- feat!: v3, an input set to false really keeps its tools (8b5bebb)
- v2 (e088f3b)
- v2.1 (ee7e798)
- v2.0 (cdcdf83)
- typo in README.md (7265ee2)
- Add branding section with icon and color for Docker cleanup action (f378ef8)
- Add MIT License and complete action.yml for Docker cleanup functionality (7650ecf)
