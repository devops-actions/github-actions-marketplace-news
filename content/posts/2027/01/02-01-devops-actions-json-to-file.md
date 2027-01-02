---
title: "json-to-file"
date: 2027-01-02 01:57:19 +00:00
tags:
  - "devops-actions"
  - GitHub Actions
draft: false
repo: "https://github.com/devops-actions/json-to-file"
marketplace: "https://github.com/marketplace/actions/json-to-file"
version: "v2.1.0"
dependentsNumber: "58"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action writes JSON data to a specified file on the runner's filesystem, ensuring the JSON is valid and preserving its formatting. It automatically creates any necessary folders and overwrites existing files without additional configuration. The action does not log the JSON content, making it suitable for sensitive information without exposing it in logs."
---


Version updated for **https://github.com/devops-actions/json-to-file** to version **v2.1.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **58** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/json-to-file) to find the latest changes.

## Action Summary

This GitHub Action writes JSON data to a specified file on the runner's filesystem, ensuring the JSON is valid and preserving its formatting. It automatically creates any necessary folders and overwrites existing files without additional configuration. The action does not log the JSON content, making it suitable for sensitive information without exposing it in logs.

## What's Changed

Release v2.1.0 is available now.

### Verifying this release
Every file attached to this release has a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations), and the source archive and action files have an SBOM attestation (SPDX and CycloneDX SBOMs are attached). Verify a file with:

```shell
gh attestation verify <file> --repo devops-actions/json-to-file --signer-workflow devops-actions/.github/.github/workflows/rw-release-attestation.yml
```


<!-- Release notes generated using configuration in .github/release.yml at v2.1.0 -->

## What's Changed
### Dependency updates (GitHub Actions)
* build(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/546
* build(deps): bump the github-actions group with 4 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/547
* build(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/549
* build(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/552
* build(deps): bump the github-actions group with 2 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/555
* build(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/557
* build(deps): bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/559
* build(deps): bump step-security/harden-runner from 2.24.0 to 2.24.1 in the github-actions group by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/561
### Dependency updates (Other)
* build(deps-dev): bump cross-spawn from 7.0.6 to 7.1.2 by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/554
* build(deps): bump js-yaml by @dependabot[bot] in https://github.com/devops-actions/json-to-file/pull/566
### Other Changes
* fix: grant secure-inputs workflow the permissions it requests by @rajbos in https://github.com/devops-actions/json-to-file/pull/548
* Remove stray root CODEOWNERS and duplicate Dependabot entry by @rajbos in https://github.com/devops-actions/json-to-file/pull/550
* deps: pin devops-actions/.github workflows to v1.3.0 by @rajbos in https://github.com/devops-actions/json-to-file/pull/551
* ci: lock workflow actions with actions.lock by @rajbos in https://github.com/devops-actions/json-to-file/pull/562
* ci: use the shared version check by @rajbos in https://github.com/devops-actions/json-to-file/pull/564
* ci: update the shared release reminder to v1.4.0 by @rajbos in https://github.com/devops-actions/json-to-file/pull/565
* feat: validate the JSON, create folders and stop logging the content by @rajbos in https://github.com/devops-actions/json-to-file/pull/567
* chore: prepare release v2.1.0 by @rajbos in https://github.com/devops-actions/json-to-file/pull/568


**Full Changelog**: https://github.com/devops-actions/json-to-file/compare/v2.0.0...v2.1.0
