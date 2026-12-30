---
title: ContextQA Test Plan
date: 2026-12-30 01:10:44 +00:00
tags:
  - indivatools
  - GitHub Actions
draft: false
repo: https://github.com/indivatools/contextqa-ci
marketplace: https://github.com/marketplace/actions/contextqa-test-plan
version: v1.2.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates running ContextQA test plans in CI/CD pipelines. It integrates with various CI providers including GitHub Actions, GitLab CI/CD, Jenkins, Azure Pipelines, CircleCI, Bitbucket Pipelines, and other systems. The action runs the test plan, waits for results, publishes reports, and fails builds if tests fail. It requires ContextQA credentials stored as a secret to perform actions such as running the test plan and accessing the test results. The summary view can be set to control what information is shown in the run page and step log.
---


Version updated for **https://github.com/indivatools/contextqa-ci** to version **v1.2.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/contextqa-test-plan) to find the latest changes.

## Action Summary

This GitHub Action automates running ContextQA test plans in CI/CD pipelines. It integrates with various CI providers including GitHub Actions, GitLab CI/CD, Jenkins, Azure Pipelines, CircleCI, Bitbucket Pipelines, and other systems. The action runs the test plan, waits for results, publishes reports, and fails builds if tests fail. It requires ContextQA credentials stored as a secret to perform actions such as running the test plan and accessing the test results. The summary view can be set to control what information is shown in the run page and step log.

## What's Changed

## What's Changed
* CON-7367 fix(junit): keep result links openable when copied out of the report by @akashshah-contextqa in https://github.com/indivatools/contextqa-ci/pull/21
* Add ContextQA release evidence and DORA example by @barotdeep in https://github.com/indivatools/contextqa-ci/pull/24
* Railway qa agent by @barotdeep in https://github.com/indivatools/contextqa-ci/pull/25
* Add a runnable staging release-gate lab and Railway guide by @barotdeep in https://github.com/indivatools/contextqa-ci/pull/23
* Use current token permission names, and stop Jenkins publishing an earlier build's report by @rohithzr in https://github.com/indivatools/contextqa-ci/pull/29
* Add the 1.2.1 changelog by @rohithzr in https://github.com/indivatools/contextqa-ci/pull/31

## New Contributors
* @barotdeep made their first contribution in https://github.com/indivatools/contextqa-ci/pull/24

**Full Changelog**: https://github.com/indivatools/contextqa-ci/compare/v1.2.0...v1.2.1
