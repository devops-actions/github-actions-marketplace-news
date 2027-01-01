---
title: Image SBOM
date: 2027-01-01 10:28:25 +00:00
tags:
  - gh-workflow
  - GitHub Actions
draft: false
repo: https://github.com/gh-workflow/image-sbom
marketplace: https://github.com/marketplace/actions/image-sbom
version: v1.0.26
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  ### Summary:
  The GitHub Action `Image SBOM` generates a Software Bill of Materials (SBOM) in SPDX JSON format and attaches it as a Cosign attestation to each resolved container image. This action is useful when the default SBOM size limit from the Docker build-push-action hits 41943040 bytes, allowing users to push the image first and generate the SBOM separately. The action supports both SPDX and CycloneDX formats for generating SBOMs and requires specific registry credentials for accessing images.
---


Version updated for **https://github.com/gh-workflow/image-sbom** to version **v1.0.26**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/image-sbom) to find the latest changes.

## Action Summary

### Summary:
The GitHub Action `Image SBOM` generates a Software Bill of Materials (SBOM) in SPDX JSON format and attaches it as a Cosign attestation to each resolved container image. This action is useful when the default SBOM size limit from the Docker build-push-action hits 41943040 bytes, allowing users to push the image first and generate the SBOM separately. The action supports both SPDX and CycloneDX formats for generating SBOMs and requires specific registry credentials for accessing images.

## What's Changed

## What's Changed
* build(deps): bump peter-evans/create-pull-request from 8.1.4 to 8.1.5 in the github-actions group by @dependabot[bot] in https://github.com/gh-workflow/image-sbom/pull/49


**Full Changelog**: https://github.com/gh-workflow/image-sbom/compare/v1.0.25...v1.0.26
