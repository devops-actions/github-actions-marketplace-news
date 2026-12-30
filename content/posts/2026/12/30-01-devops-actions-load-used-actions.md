---
title: Load used actions
date: 2026-12-30 01:39:33 +00:00
tags:
  - devops-actions
  - GitHub Actions
draft: false
repo: https://github.com/devops-actions/load-used-actions
marketplace: https://github.com/marketplace/actions/load-used-actions
version: v3.0.1
dependentsNumber: "5"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, `load-used-actions`, retrieves a list of used actions from all repositories within an organization or user account. It uses the REST API with a Personal Access Token to authenticate and fetch workflow information. The output is stored as a JSON file named `actions` which can be accessed by other actions in the same workflow using `${{ steps.<step id>.outputs.actions }}`. This action is particularly useful for integrating with an internal actions marketplace, allowing for data synchronization across repositories.
---


Version updated for **https://github.com/devops-actions/load-used-actions** to version **v3.0.1**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/load-used-actions) to find the latest changes.

## Action Summary

This GitHub Action, `load-used-actions`, retrieves a list of used actions from all repositories within an organization or user account. It uses the REST API with a Personal Access Token to authenticate and fetch workflow information. The output is stored as a JSON file named `actions` which can be accessed by other actions in the same workflow using `${{ steps.<step id>.outputs.actions }}`. This action is particularly useful for integrating with an internal actions marketplace, allowing for data synchronization across repositories.

## What's Changed

Release v3.0.1 is available now.

### Verifying this release
Every file attached to this release has a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations), and the source archive and action files have an SBOM attestation (SPDX and CycloneDX SBOMs are attached). Verify a file with:

```shell
gh attestation verify <file> --repo devops-actions/load-used-actions --signer-workflow devops-actions/.github/.github/workflows/rw-release-attestation.yml
```


<!-- Release notes generated using configuration in .github/release.yml at v3.0.1 -->

## What's Changed
### Dependency updates (GitHub Actions)
* chore(deps): bump the github-actions group with 4 updates by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/362
* chore(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/366
* chore(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/374
### Dependency updates (Other)
* chore(deps-dev): bump vitest from 5.1.0 to 5.1.1 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/359
* chore(deps-dev): bump @types/node from 26.6.6 to 26.6.11 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/364
* chore(deps-dev): bump vitest from 5.1.1 to 5.1.2 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/365
* chore(deps-dev): bump @types/node from 26.6.11 to 26.6.12 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/367
* chore(deps): bump js-yaml from 5.5.0 to 5.6.0 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/368
* chore(deps-dev): bump typescript from 7.0.2 to 7.1.2 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/369
* chore(deps-dev): bump @vercel/ncc from 0.45.0 to 0.45.1 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/370
* chore(deps): bump js-yaml from 5.6.0 to 5.6.1 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/372
### Other Changes
* fix: grant secure-inputs workflow the permissions it requests by @rajbos in https://github.com/devops-actions/load-used-actions/pull/360
* Remove duplicate github-actions Dependabot entry by @rajbos in https://github.com/devops-actions/load-used-actions/pull/361
* deps: pin devops-actions/.github workflows to v1.3.0 by @rajbos in https://github.com/devops-actions/load-used-actions/pull/363
* ci: lock workflow actions with actions.lock by @rajbos in https://github.com/devops-actions/load-used-actions/pull/371
* fix: rebuild dist with the current dependencies by @rajbos in https://github.com/devops-actions/load-used-actions/pull/373
* ci: use the shared version check by @rajbos in https://github.com/devops-actions/load-used-actions/pull/375


**Full Changelog**: https://github.com/devops-actions/load-used-actions/compare/v3.0.0...v3.0.1
