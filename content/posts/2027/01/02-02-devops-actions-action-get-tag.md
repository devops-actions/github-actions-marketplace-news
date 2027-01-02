---
title: "Get current git tag"
date: 2027-01-02 02:40:31 +00:00
tags:
  - "devops-actions"
  - GitHub Actions
draft: false
repo: "https://github.com/devops-actions/action-get-tag"
marketplace: "https://github.com/marketplace/actions/get-current-git-tag"
version: "v2.1.0"
dependentsNumber: "1,048"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub action retrieves the tag name from the GitHub environment variable `GITHUB_REF` and outputs it. It supports stripping a leading 'v' character from the version, providing a default version when no tag is found, and extracting major, minor, patch, and prerelease information from valid semantic versions."
---


Version updated for **https://github.com/devops-actions/action-get-tag** to version **v2.1.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **1,048** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/get-current-git-tag) to find the latest changes.

## Action Summary

This GitHub action retrieves the tag name from the GitHub environment variable `GITHUB_REF` and outputs it. It supports stripping a leading 'v' character from the version, providing a default version when no tag is found, and extracting major, minor, patch, and prerelease information from valid semantic versions.

## What's Changed

Release v2.1.0 is available now.

### Verifying this release
Every file attached to this release has a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations), and the source archive and action files have an SBOM attestation (SPDX and CycloneDX SBOMs are attached). Verify a file with:

```shell
gh attestation verify <file> --repo devops-actions/action-get-tag --signer-workflow devops-actions/.github/.github/workflows/rw-release-attestation.yml
```


<!-- Release notes generated using configuration in .github/release.yml at v2.1.0 -->

## What's Changed
### Other Changes
* docs: add repository guidance by @rajbos in https://github.com/devops-actions/action-get-tag/pull/152
* ci: lock workflow actions with actions.lock by @rajbos in https://github.com/devops-actions/action-get-tag/pull/155
* ci: lock the release workflow and drop its push trigger by @rajbos in https://github.com/devops-actions/action-get-tag/pull/156
* ci: use the shared version check by @rajbos in https://github.com/devops-actions/action-get-tag/pull/157
* ci: harden all jobs and align with the shared workflows by @rajbos in https://github.com/devops-actions/action-get-tag/pull/158
* ci: remove the deleted release workflow from actions.lock by @rajbos in https://github.com/devops-actions/action-get-tag/pull/159
* feat: add semver outputs, bundle the action and add unit tests by @rajbos in https://github.com/devops-actions/action-get-tag/pull/160
* chore: prepare release v2.1.0 by @rajbos in https://github.com/devops-actions/action-get-tag/pull/161


**Full Changelog**: https://github.com/devops-actions/action-get-tag/compare/v2.0.3...v2.1.0
