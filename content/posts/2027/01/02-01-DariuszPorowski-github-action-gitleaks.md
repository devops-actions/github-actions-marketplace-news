---
title: "Gitleaks Scanner"
date: 2027-01-02 01:47:01 +00:00
tags:
  - "DariuszPorowski"
  - GitHub Actions
draft: false
repo: "https://github.com/DariuszPorowski/github-action-gitleaks"
marketplace: "https://github.com/marketplace/actions/gitleaks-scanner"
version: "v3.0.0"
dependentsNumber: "335"
actionType: "Docker"
actionSummary: "This GitHub Action runs Gitleaks to detect secrets in Git repositories. It automates security checks for sensitive information and helps organizations maintain secure code by identifying potential vulnerabilities early. The action can be used for both Git history scans and directory contents, with options to configure exit codes, report formats, and log levels."
---


Version updated for **https://github.com/DariuszPorowski/github-action-gitleaks** to version **v3.0.0**.

- This action is used across all versions by **335** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gitleaks-scanner) to find the latest changes.

## Action Summary

This GitHub Action runs Gitleaks to detect secrets in Git repositories. It automates security checks for sensitive information and helps organizations maintain secure code by identifying potential vulnerabilities early. The action can be used for both Git history scans and directory contents, with options to configure exit codes, report formats, and log levels.

## What's Changed

> [!WARNING]
> **This is the final release of Gitleaks Scanner.** Maintenance ended on January 1, 2027.
> There will be no further fixes, security updates, or rule updates for this action.

Unlike `v2`, `v3` uses a fixed Gitleaks v8.30.1 image instead of `latest`.
The action warns on every run and continues scanning. Custom `exit_code` and
`max_decode_depth` values now take effect instead of being reset to zero.
Paths and `log_opts` are passed literally, without shell expansion.

[Migration options](https://github.com/DariuszPorowski/github-action-gitleaks#migration)

## 🔄️ What's Changed

- chore!: retire Gitleaks Scanner with the final v3.0.0 release @DariuszPorowski (#132)
- fix(release-drafter): use namespaced CHANGE\_\* variables in change-template @DariuszPorowski (#130)

## ⬆️ Dependencies

<details>
<summary>6 changes</summary>

- ci(deps): Bump release-drafter/release-drafter from 8.0.0 to 8.1.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#131)
- ci(deps): Bump softprops/action-gh-release from 3.1.0 to 3.1.1 @[dependabot[bot]](https://github.com/apps/dependabot) (#129)
- ci(deps): Bump softprops/action-gh-release from 3.0.6 to 3.1.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#128)
- ci(deps): Bump github/codeql-action/upload-sarif from 4.39.6 to 4.39.7 @[dependabot[bot]](https://github.com/apps/dependabot) (#126)
- ci(deps): Bump release-drafter/release-drafter from 7.11.0 to 8.0.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#127)
- ci(deps): Bump softprops/action-gh-release from 3.0.5 to 3.0.6 @[dependabot[bot]](https://github.com/apps/dependabot) (#125)
</details>

## 👥 Contributors

@DariuszPorowski and [@dependabot[bot]](https://github.com/apps/dependabot)

[Full changelog](https://github.com/DariuszPorowski/github-action-gitleaks/compare/v2.2.0...v3.0.0)

