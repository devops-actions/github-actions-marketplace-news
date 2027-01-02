---
title: "JSON Processing Tools"
date: 2027-01-02 01:55:37 +00:00
tags:
  - "leplusorg"
  - GitHub Actions
draft: false
repo: "https://github.com/leplusorg/docker-json"
marketplace: "https://github.com/marketplace/actions/json-processing-tools"
version: "v2027.1.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "The GitHub Action `json` provides a Docker image containing various JSON processing tools such as `jq`, `jsonpath`, `prettyjson`, `jose`, and `json2yaml`. It allows users to process, validate, and convert JSON data and JWTs directly within a workflow or from the command line. The action supports both filesystem-based operations and command-line options for `jq`."
---


Version updated for **https://github.com/leplusorg/docker-json** to version **v2027.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/json-processing-tools) to find the latest changes.

## Action Summary

The GitHub Action `json` provides a Docker image containing various JSON processing tools such as `jq`, `jsonpath`, `prettyjson`, `jose`, and `json2yaml`. It allows users to process, validate, and convert JSON data and JWTs directly within a workflow or from the command line. The action supports both filesystem-based operations and command-line options for `jq`.

## What's Changed

<!-- Release notes generated using configuration in .github/release.yml at 24f955d4bdc850dfd5a8a70c99c999299aa3b25e -->

## What's Changed
### New Features :sparkles:
* feat: finish the GitHub Action after its first release by @thomasleplus in https://github.com/leplusorg/docker-json/pull/550
* feat(release): switch to monthly calendar versioning by @thomasleplus in https://github.com/leplusorg/docker-json/pull/552
### Bug Fixes :bug:
* fix(deps): override glob ^15.0.14 and minimatch ^11.0.26 for 9 advisories by @thomasleplus in https://github.com/leplusorg/docker-json/pull/567
### Dependency Upgrades :package:
* build(deps): bump prettier from 3.10.2 to 3.10.3 in /json by @dependabot[bot] in https://github.com/leplusorg/docker-json/pull/555
* build(deps): bump alpine from 3.25.0 to 3.25.1 in /json by @dependabot[bot] in https://github.com/leplusorg/docker-json/pull/557
* build(deps): bump @isaacs/nonrecursive-glob-match from 1.1.0 to 1.1.14 in /json by @dependabot[bot] in https://github.com/leplusorg/docker-json/pull/562
* build(deps): bump js-yaml from 4.3.2 to 4.3.3 in /json by @dependabot[bot] in https://github.com/leplusorg/docker-json/pull/563
* build(deps): bump remarshal from 2.1.4 to 2.1.5 in /json by @dependabot[bot] in https://github.com/leplusorg/docker-json/pull/564
### Other Changes :broom:
* docs: fix the image and tag in the cosign output example by @thomasleplus in https://github.com/leplusorg/docker-json/pull/551
* build(docker): lock each pipx app's dependencies with pip-compile by @thomasleplus in https://github.com/leplusorg/docker-json/pull/565


**Full Changelog**: https://github.com/leplusorg/docker-json/compare/v3.25.0...v2027.1.0
