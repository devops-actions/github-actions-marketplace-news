---
title: "PGP Verify Jar"
date: 2027-01-02 02:28:05 +00:00
tags:
  - "leplusorg"
  - GitHub Actions
draft: false
repo: "https://github.com/leplusorg/docker-pgp-verify-jar"
marketplace: "https://github.com/marketplace/actions/pgp-verify-jar"
version: "v2027.1.0"
dependentsNumber: "2"
actionType: "Composite"
actionSummary: "This multi-platform Docker image and GitHub Action automates the verification of PGP signatures for JAR files from Maven Central or other Maven repositories using `gnupg`, focusing on software supply chain security. It supports downloading artifacts, specifying multiple ones with the `ARTIFACTS` environment variable, and choosing a different keyserver through the `KEYSERVER` or `--keyserver` option."
---


Version updated for **https://github.com/leplusorg/docker-pgp-verify-jar** to version **v2027.1.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pgp-verify-jar) to find the latest changes.

## Action Summary

This multi-platform Docker image and GitHub Action automates the verification of PGP signatures for JAR files from Maven Central or other Maven repositories using `gnupg`, focusing on software supply chain security. It supports downloading artifacts, specifying multiple ones with the `ARTIFACTS` environment variable, and choosing a different keyserver through the `KEYSERVER` or `--keyserver` option.

## What's Changed

<!-- Release notes generated using configuration in .github/release.yml at a91f3ce005a47bcd7e271b81fda515c134afb755 -->

## What's Changed
### New Features :sparkles:
* feat: finish the GitHub Action after its first release by @thomasleplus in https://github.com/leplusorg/docker-pgp-verify-jar/pull/429
* feat(release): switch to monthly calendar versioning by @thomasleplus in https://github.com/leplusorg/docker-pgp-verify-jar/pull/431
### Dependency Upgrades :package:
* build(deps): bump alpine from 3.25.0 to 3.25.1 in /pgp-verify-jar by @dependabot[bot] in https://github.com/leplusorg/docker-pgp-verify-jar/pull/435
### Other Changes :broom:
* docs: fix the image and tag in the cosign output example by @thomasleplus in https://github.com/leplusorg/docker-pgp-verify-jar/pull/430


**Full Changelog**: https://github.com/leplusorg/docker-pgp-verify-jar/compare/v3.25.0...v2027.1.0
