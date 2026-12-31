---
title: ArkWarden Scan
date: 2026-12-31 02:25:45 +00:00
tags:
  - arkwarden-io
  - GitHub Actions
draft: false
repo: https://github.com/arkwarden-io/arkwarden-scan
marketplace: https://github.com/marketplace/actions/arkwarden-scan
version: v0.1.14
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  ArkWarden Scan is an open-source Terraform scanning tool that automates and ensures consistent code quality by running various static analysis tools, including TFLint, Trivy, Checkov, and Betterleaks. It provides a deterministic report of findings without relying on language models, ensuring repeatable scans for the same inputs. The tool supports Azure Pipelines and GitLab CI templates and is available as an npm package and GitHub Action.
---


Version updated for **https://github.com/arkwarden-io/arkwarden-scan** to version **v0.1.14**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/arkwarden-scan) to find the latest changes.

## Action Summary

ArkWarden Scan is an open-source Terraform scanning tool that automates and ensures consistent code quality by running various static analysis tools, including TFLint, Trivy, Checkov, and Betterleaks. It provides a deterministic report of findings without relying on language models, ensuring repeatable scans for the same inputs. The tool supports Azure Pipelines and GitLab CI templates and is available as an npm package and GitHub Action.

## What's Changed

## [0.1.14](https://github.com/arkwarden-io/arkwarden-scan/compare/v0.1.13...v0.1.14) (2026-12-30)


### Bug Fixes

* **deps:** switch off hooks named in a scanned repository's Git configuration ([#79](https://github.com/arkwarden-io/arkwarden-scan/issues/79)) ([42eb760](https://github.com/arkwarden-io/arkwarden-scan/commit/42eb7600a15c4e92520f5519187d92008c10e1c26fc69eb6ce1b60ef5eb60a22))
* **recovery:** say what a recovery setting is set to instead of calling it turned off ([#72](https://github.com/arkwarden-io/arkwarden-scan/issues/72)) ([5728c4e](https://github.com/arkwarden-io/arkwarden-scan/commit/5728c4ec0b5c9f62998843e9a9cf9cc8532a80686cab8819a22e750f4e17ac6d))
* reject unreadable suppressions, ignore allow comments and keep unchecked findings in Cloud ([#74](https://github.com/arkwarden-io/arkwarden-scan/issues/74)) ([8367028](https://github.com/arkwarden-io/arkwarden-scan/commit/8367028cfe3564042eacef15ce367500e4e08604611a4eb7205a156546851902))
* stop scanned trees from running programs or hiding changes from the gate ([#76](https://github.com/arkwarden-io/arkwarden-scan/issues/76)) ([6fef213](https://github.com/arkwarden-io/arkwarden-scan/commit/6fef213bb75716d3529e3cacbb767b03b7d5277c242e33baaba160738f5ab60f))


### Documentation

* say which scanners check git-sourced modules, instead of claiming a rule of our own ([#78](https://github.com/arkwarden-io/arkwarden-scan/issues/78)) ([ae96c19](https://github.com/arkwarden-io/arkwarden-scan/commit/ae96c190693288e5610957de549836a5fa379dece1157b3422fc193350e33304))


### Build & Dependencies

* **deps-dev:** move minimatch to 11.0.31, past its security advisory ([#77](https://github.com/arkwarden-io/arkwarden-scan/issues/77)) ([e63c916](https://github.com/arkwarden-io/arkwarden-scan/commit/e63c9163193685cca77debc4fafc5ce6c77a76dbfb203a8f88091eecd853bb81))
