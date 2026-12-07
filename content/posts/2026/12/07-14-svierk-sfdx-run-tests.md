---
title: SFDX Run Tests
date: 2026-12-07 14:24:19 +00:00
tags:
  - svierk
  - GitHub Actions
draft: false
repo: https://github.com/svierk/sfdx-run-tests
marketplace: https://github.com/marketplace/actions/sfdx-run-tests
version: v1.6.0
dependentsNumber: "8"
actionType: Composite
actionSummary: |
  This GitHub Action automates the execution of Salesforce Apex, LWC Jest, Flow, and Agentforce agent tests using a single step, providing coverage reports in CLI logs. It allows toggling on or off each test type, highlighting coverage in the summary, and writing reports to expected paths for integration with quality tools like SonarQube/SonarCloud or Codecov.
---


Version updated for **https://github.com/svierk/sfdx-run-tests** to version **v1.6.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sfdx-run-tests) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of Salesforce Apex, LWC Jest, Flow, and Agentforce agent tests using a single step, providing coverage reports in CLI logs. It allows toggling on or off each test type, highlighting coverage in the summary, and writing reports to expected paths for integration with quality tools like SonarQube/SonarCloud or Codecov.

## What's Changed

- start a test run again when the org has the same tests queued (new inputs `retry-attempts` and `retry-wait`)
- name a used-up daily test limit when a test run cannot start

**Full Changelog**: https://github.com/svierk/sfdx-run-tests/compare/v1.5.0...v1.6.0

