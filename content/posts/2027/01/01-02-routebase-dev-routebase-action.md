---
title: Routebase API Testing
date: 2027-01-01 02:13:01 +00:00
tags:
  - routebase-dev
  - GitHub Actions
draft: false
repo: https://github.com/routebase-dev/routebase-action
marketplace: https://github.com/marketplace/actions/routebase-api-testing
version: v3.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates API test suite runs and security scans using the Routebase platform. It supports running test suites on pull requests, executing specific scenarios, and initiating security scans. The action also enables pushing an OpenAPI specification generated from code to Routebase's version control system, ensuring that links to tests, mock rules, and monitors remain accurate throughout development.
---


Version updated for **https://github.com/routebase-dev/routebase-action** to version **v3.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/routebase-api-testing) to find the latest changes.

## Action Summary

This GitHub Action automates API test suite runs and security scans using the Routebase platform. It supports running test suites on pull requests, executing specific scenarios, and initiating security scans. The action also enables pushing an OpenAPI specification generated from code to Routebase's version control system, ensuring that links to tests, mock rules, and monitors remain accurate throughout development.

## What's Changed

The new command scenario-run runs a test scenario and fails the job when a step fails.

- scenario: name or id of the test scenario.
- scenario-inputs: values for the inputs of the scenario, one name=value per line. Pass a sensitive value as a secret.

With spec-push, the job page now lists the import warnings of the OpenAPI file, also when the file is not valid OpenAPI.

Installs Routebase.Cli 3.2.0. Exit codes and all other inputs are unchanged.

