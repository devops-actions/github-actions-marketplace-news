---
title: Provelane proof
date: 2026-12-30 09:44:35 +00:00
tags:
  - andreibaptista
  - GitHub Actions
draft: false
repo: https://github.com/andreibaptista/provelane
marketplace: https://github.com/marketplace/actions/provelane-proof
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Provelane automates proofing changes by running new tests with and without them to determine if they prove a pull request or project. It addresses issues such as verifying test coverage and identifying potential security vulnerabilities by analyzing changed lines in the code, while also learning projects by writing initial tests from documented promises.
---


Version updated for **https://github.com/andreibaptista/provelane** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/provelane-proof) to find the latest changes.

## Action Summary

Provelane automates proofing changes by running new tests with and without them to determine if they prove a pull request or project. It addresses issues such as verifying test coverage and identifying potential security vulnerabilities by analyzing changed lines in the code, while also learning projects by writing initial tests from documented promises.

## What's Changed

First public release. Provelane proof runs the new tests of a pull request against the old code, where they must fail, and against the new code, where they must pass. Then it breaks some of the changed lines on purpose and reports the ones that no test noticed. It uses no AI. This is an early version, so feedback is welcome.
