---
title: "Sylius Plugin CI"
date: 2027-01-02 09:37:36 +00:00
tags:
  - "Setono"
  - GitHub Actions
draft: false
repo: "https://github.com/Setono/sylius-plugin"
marketplace: "https://github.com/marketplace/actions/sylius-plugin-ci"
version: "2.6.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The GitHub Action `setono/sylius-plugin` automates the CI pipeline for Sylius plugins by providing a curated tooling stack including static analysis (PHPStan), testing (PHPUnit, Infection), refactoring (Rector), coding standard, and more. It simplifies dependency management for plugin authors and allows for reproducible builds across different versions of Sylius. The actions can be run as individual sub-actions or as a root action to streamline the CI process."
---


Version updated for **https://github.com/Setono/sylius-plugin** to version **2.6.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sylius-plugin-ci) to find the latest changes.

## Action Summary

The GitHub Action `setono/sylius-plugin` automates the CI pipeline for Sylius plugins by providing a curated tooling stack including static analysis (PHPStan), testing (PHPUnit, Infection), refactoring (Rector), coding standard, and more. It simplifies dependency management for plugin authors and allows for reproducible builds across different versions of Sylius. The actions can be run as individual sub-actions or as a root action to streamline the CI process.

## What's Changed

- Ignore the advisories under policy.advisories.ignore-id (496dd0b)
- Ignore the stale API Platform advisories on Symfony 6.4 lanes (fd679bd)
- Default the functional-tests and code-coverage actions to Node.js 24 (1049683)
- Run the backwards-compatibility check on PHP 8.4 (5d1159d)
- Install Playwright browsers in the functional-tests action (5aeee5c)
- Merge pull request #11 from loic425/infection-0.32 (a97c286)
- Allow Infection 0.32 so plugins can install Symfony 8 (9aea752)
- Stop testing against Sylius 2.1 in CI (5ba6059)
- Say that most runs, not all, skip the Symfony Language Tools lookup (7720333)
- Cache the Symfony Language Tools and authenticate their lookup (04e8d93)
