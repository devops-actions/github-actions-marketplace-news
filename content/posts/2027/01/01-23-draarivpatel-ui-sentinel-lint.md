---
title: "sentinel-lint"
date: 2027-01-01 23:32:44 +00:00
tags:
  - "draarivpatel-ui"
  - GitHub Actions
draft: false
repo: "https://github.com/draarivpatel-ui/sentinel-lint"
marketplace: "https://github.com/marketplace/actions/sentinel-lint"
version: "v0.22.1"
dependentsNumber: "3"
actionType: "Composite"
actionSummary: "This GitHub Action automates security scanning of various configuration files, including GitLab CI/CD pipelines, Kubernetes manifests, and Terraform. It identifies potential vulnerabilities, such as configuration errors or sensitive information, and provides actionable suggestions for remediation. The action supports multiple languages and formats and is designed to be used in a variety of workflows, from initial code scanning to continuous integration checks."
---


Version updated for **https://github.com/draarivpatel-ui/sentinel-lint** to version **v0.22.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinel-lint) to find the latest changes.

## Action Summary

This GitHub Action automates security scanning of various configuration files, including GitLab CI/CD pipelines, Kubernetes manifests, and Terraform. It identifies potential vulnerabilities, such as configuration errors or sensitive information, and provides actionable suggestions for remediation. The action supports multiple languages and formats and is designed to be used in a variety of workflows, from initial code scanning to continuous integration checks.

## What's Changed

A small release that makes scans faster. The findings stay the same, with one exception named below.

- **GitLab tokens cost only what they need.** Since 0.22.0 one GitLab marker made a file pay for every GitLab token shape, and four large projects took 37 to 154% longer to scan. They take as long as with 0.21.0 again.
- **Three files can no longer keep a scan busy for a long time:** an agent instruction file with a million empty lines, a `package.json` install command with a very long row of `node -`, and a configuration pattern with many `**/` in a row. They now scan in well under a second.
- A GitLab token of small letters only that holds a word such as `token` or `example` now counts as made up, so it is no longer reported.

```sh
npx sentinel-lint@0.22.1 scan .
```

AI tools helped prepare this release.

