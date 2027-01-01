---
title: Setup Ghidra Action
date: 2027-01-01 10:53:07 +00:00
tags:
  - antoniovazquezblanco
  - GitHub Actions
draft: false
repo: https://github.com/antoniovazquezblanco/setup-ghidra
marketplace: https://github.com/marketplace/actions/setup-ghidra-action
version: v2.4.0
dependentsNumber: "64"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action sets up a Ghidra environment by installing specific or custom versions of the tool and its required Java version. It automates tasks such as cloning code, setting up Ghidra, and configuring Java environments for building projects using Ghidra. The action provides outputs for both the installed Ghidra version and the Java version it requires, enabling users to integrate Ghidra into their CI/CD workflows efficiently.
---


Version updated for **https://github.com/antoniovazquezblanco/setup-ghidra** to version **v2.4.0**.

- This action is used across all versions by **64** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-ghidra-action) to find the latest changes.

## Action Summary

This GitHub Action sets up a Ghidra environment by installing specific or custom versions of the tool and its required Java version. It automates tasks such as cloning code, setting up Ghidra, and configuring Java environments for building projects using Ghidra. The action provides outputs for both the installed Ghidra version and the Java version it requires, enabling users to integrate Ghidra into their CI/CD workflows efficiently.

## What's Changed

## What's Changed
* Bump the github-actions group with 3 updates by @dependabot[bot] in https://github.com/antoniovazquezblanco/setup-ghidra/pull/224
* Bump ts-jest from 29.4.15 to 29.4.16 in the npm group by @dependabot[bot] in https://github.com/antoniovazquezblanco/setup-ghidra/pull/225
* Fix input validation rejecting every sha256sum with download_url by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/226
* Fix tool cache lookup so cached Ghidra installs are reused by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/227
* Hash the cache key with SHA-256 instead of SHA-1 by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/229
* Make download_url work with any url and keep its credentials out of logs by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/228
* Use the workflow token by default and explain rate limit failures by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/230
* Report whether the distribution came from the tool cache by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/232
* Run the tests on macOS too by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/231
* Fix the README, which documented an input that does not exist by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/236
* Locate the Ghidra distribution by its launcher in the extracted archive by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/234
* Test the action's own code and keep live tests apart by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/238
* Run the bundled action in CI by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/233
* Accept upper case sha256sum inputs by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/235
* Harden the workflows by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/237
* Say what was not found when a release lookup fails by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/239
* Look releases up through the runner's proxy by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/240
* Drop the download retry that never retried by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/241
* Free the disk space used while installing by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/242
* Document what download_url accepts by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/243
* Stop running the same work twice by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/244
* Stop carrying a version that nothing keeps up to date by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/245
* Ship the licenses of the bundled dependencies by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/249
* Declare what is never reassigned with const by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/248
* Say what a version looks like and match it with a simpler pattern by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/247
* Log the installation through the toolkit and import once by @antoniovazquezblanco in https://github.com/antoniovazquezblanco/setup-ghidra/pull/246


**Full Changelog**: https://github.com/antoniovazquezblanco/setup-ghidra/compare/v2.3.2...v2.4.0
