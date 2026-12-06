---
title: Apex Test List
date: 2026-12-06 22:24:39 +00:00
tags:
  - wisefoxme
  - GitHub Actions
draft: false
repo: https://github.com/wisefoxme/apex-test-list
marketplace: https://github.com/marketplace/actions/apex-test-list
version: v1.17.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of generating a list of tests to run in Salesforce, allowing developers to specify test classes explicitly. It solves the problem of not being able to see which tests are being executed during deployments and provides more control over test selection compared to Salesforce's `RunRelevantTests` feature. The action supports custom comments (`@Tests:` and `@TestSuites:`) for defining test lists, as well as a centralized metadata filter file (`test-dependencies.yml`) for filtering based on metadata types. It is available as both a Salesforce CLI plugin and a GitHub Action for easy integration into different workflows.
---


Version updated for **https://github.com/wisefoxme/apex-test-list** to version **v1.17.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/apex-test-list) to find the latest changes.

## Action Summary

This GitHub Action automates the process of generating a list of tests to run in Salesforce, allowing developers to specify test classes explicitly. It solves the problem of not being able to see which tests are being executed during deployments and provides more control over test selection compared to Salesforce's `RunRelevantTests` feature. The action supports custom comments (`@Tests:` and `@TestSuites:`) for defining test lists, as well as a centralized metadata filter file (`test-dependencies.yml`) for filtering based on metadata types. It is available as both a Salesforce CLI plugin and a GitHub Action for easy integration into different workflows.

## What's Changed

## [1.17.1](https://github.com/wisefoxme/apex-test-list/compare/v1.17.0...v1.17.1) (2026-12-06)


### Bug Fixes

* **deps:** bump @salesforce/core ([#457](https://github.com/wisefoxme/apex-test-list/issues/457)) ([f110559](https://github.com/wisefoxme/apex-test-list/commit/f110559bfd8238045651ea2e18ed656d4c11dcce))
* **deps:** bump the dependencies group across 1 directory with 2 updates ([#460](https://github.com/wisefoxme/apex-test-list/issues/460)) ([0812e8f](https://github.com/wisefoxme/apex-test-list/commit/0812e8fb7cc4f13ec09f544eef8e9374723d3ea4))
