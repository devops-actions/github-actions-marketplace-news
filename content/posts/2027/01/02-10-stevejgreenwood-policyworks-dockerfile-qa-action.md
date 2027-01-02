---
title: "PolicyWorks Dockerfile QA"
date: 2027-01-02 10:38:21 +00:00
tags:
  - "stevejgreenwood"
  - GitHub Actions
draft: false
repo: "https://github.com/stevejgreenwood/policyworks-dockerfile-qa-action"
marketplace: "https://github.com/marketplace/actions/policyworks-dockerfile-qa"
version: "v1.0.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates Dockerfile quality checks by calling the PolicyWorks API for supply-chain risk, base image hygiene, layer efficiency, and secret leakage. It provides a JSON report summarizing findings without failing the job. The action supports different operations such as linting, auditing base images, and checking secret leaks. Users can configure it to use their own API key or run on the free tier, with options for comparison operations and custom request body merges."
---


Version updated for **https://github.com/stevejgreenwood/policyworks-dockerfile-qa-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/policyworks-dockerfile-qa) to find the latest changes.

## Action Summary

This GitHub Action automates Dockerfile quality checks by calling the PolicyWorks API for supply-chain risk, base image hygiene, layer efficiency, and secret leakage. It provides a JSON report summarizing findings without failing the job. The action supports different operations such as linting, auditing base images, and checking secret leaks. Users can configure it to use their own API key or run on the free tier, with options for comparison operations and custom request body merges.

## What's Changed

Version 1.0.1 for the Marketplace listing.

action.yml and the action code are identical to v1.0.0. There is no behaviour change. Omit the api-key input to use the free tier; the paid key is optional.

