---
title: "Load used actions"
date: 2027-01-02 01:36:08 +00:00
tags:
  - "devops-actions"
  - GitHub Actions
draft: false
repo: "https://github.com/devops-actions/load-used-actions"
marketplace: "https://github.com/marketplace/actions/load-used-actions"
version: "v3.1.0"
dependentsNumber: "5"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The GitHub Action `load-used-actions` scans all workflow files and composite actions across repositories to identify used actions, storing this information in a JSON file that can be used in subsequent steps. This tool helps automate the process of collecting dependencies and can be integrated into CI/CD pipelines to ensure all used actions are up-to-date and managed efficiently."
---


Version updated for **https://github.com/devops-actions/load-used-actions** to version **v3.1.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/load-used-actions) to find the latest changes.

## Action Summary

The GitHub Action `load-used-actions` scans all workflow files and composite actions across repositories to identify used actions, storing this information in a JSON file that can be used in subsequent steps. This tool helps automate the process of collecting dependencies and can be integrated into CI/CD pipelines to ensure all used actions are up-to-date and managed efficiently.

## What's Changed

Release v3.1.0 is available now.

### Verifying this release
Every file attached to this release has a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations), and the source archive and action files have an SBOM attestation (SPDX and CycloneDX SBOMs are attached). Verify a file with:

```shell
gh attestation verify <file> --repo devops-actions/load-used-actions --signer-workflow devops-actions/.github/.github/workflows/rw-release-attestation.yml
```


<!-- Release notes generated using configuration in .github/release.yml at v3.1.0 -->

## What's Changed
### Dependency updates (Other)
* chore(deps): bump js-yaml from 5.6.1 to 5.6.2 by @dependabot[bot] in https://github.com/devops-actions/load-used-actions/pull/378
### Other Changes
* ci: add the shared release reminder by @rajbos in https://github.com/devops-actions/load-used-actions/pull/376
* feat: scan .yaml workflows and composite actions in subfolders by @rajbos in https://github.com/devops-actions/load-used-actions/pull/377
* chore: prepare release v3.1.0 by @rajbos in https://github.com/devops-actions/load-used-actions/pull/379


**Full Changelog**: https://github.com/devops-actions/load-used-actions/compare/v3.0.1...v3.1.0
