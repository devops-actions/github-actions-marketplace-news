---
title: "AWS CLI Toolbox"
date: 2027-01-02 01:56:48 +00:00
tags:
  - "leplusorg"
  - GitHub Actions
draft: false
repo: "https://github.com/leplusorg/docker-aws-cli"
marketplace: "https://github.com/marketplace/actions/aws-cli-toolbox"
version: "v2027.1.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action provides a multi-platform Docker image containing the AWS CLI along with various DevOps tools such as `aws-sam-cli`, `checkov`, `cfn-policy-validator`, and more. It allows users to run these tools directly in GitHub Actions workflows, making it easier to automate tasks related to infrastructure as code and security checks. The action is designed to work without running as root for increased security and efficiency."
---


Version updated for **https://github.com/leplusorg/docker-aws-cli** to version **v2027.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aws-cli-toolbox) to find the latest changes.

## Action Summary

This GitHub Action provides a multi-platform Docker image containing the AWS CLI along with various DevOps tools such as `aws-sam-cli`, `checkov`, `cfn-policy-validator`, and more. It allows users to run these tools directly in GitHub Actions workflows, making it easier to automate tasks related to infrastructure as code and security checks. The action is designed to work without running as root for increased security and efficiency.

## What's Changed

<!-- Release notes generated using configuration in .github/release.yml at 6e079a4841f5fa6a755331963854ab70ed8c9030 -->

## What's Changed
### New Features :sparkles:
* feat: finish the GitHub Action after its first release by @thomasleplus in https://github.com/leplusorg/docker-aws-cli/pull/1224
* feat(release): switch to monthly calendar versioning by @thomasleplus in https://github.com/leplusorg/docker-aws-cli/pull/1226
### Dependency Upgrades :package:
* build(deps): bump github.com/mikefarah/yq/v4 from 4.54.3 to 4.55.1 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1231
* build(deps): bump checkov from 3.4.14 to 3.4.15 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1230
* build(deps): bump amazonlinux/amazonlinux from 2023.12.20261217.0-minimal to 2023.12.20261219.0-minimal in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1229
* build(deps): bump awscli-2 from 2.38.0-1.amzn2023.0.1 to 2.38.0-1.amzn2023.0.2 by @thomasleplus in https://github.com/leplusorg/docker-aws-cli/pull/1233
* build(deps): bump cfn-lint from 1.63.0 to 1.64.0 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1237
* build(deps): bump aws-sam-cli from 1.175.0 to 1.176.0 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1239
* build(deps): bump checkov from 3.4.15 to 3.4.16 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1241
* build(deps): bump remarshal from 2.1.4 to 2.1.5 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1240
* build(deps): bump checkov from 3.4.16 to 3.4.17 in /aws-cli by @dependabot[bot] in https://github.com/leplusorg/docker-aws-cli/pull/1242
### Other Changes :broom:
* docs: fix the image and tag in the cosign output example by @thomasleplus in https://github.com/leplusorg/docker-aws-cli/pull/1225
* build(docker): lock each pipx app's dependencies with pip-compile by @thomasleplus in https://github.com/leplusorg/docker-aws-cli/pull/1243


**Full Changelog**: https://github.com/leplusorg/docker-aws-cli/compare/v2023.12.20261217...v2027.1.0
