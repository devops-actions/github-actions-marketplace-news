---
title: Supercov Coverage Comment
date: 2026-12-29 23:22:20 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v5.4.2
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `supercorp-ai/supercov@v5` automates the process of measuring code quality and identifying security risks in coding agents using a free, open-source CLI tool called Supercov. It helps developers identify uncovered paths and flags potential security vulnerabilities, making it easier for them to maintain high-quality and secure code.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v5.4.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

The GitHub Action `supercorp-ai/supercov@v5` automates the process of measuring code quality and identifying security risks in coding agents using a free, open-source CLI tool called Supercov. It helps developers identify uncovered paths and flags potential security vulnerabilities, making it easier for them to maintain high-quality and secure code.

## What's Changed

**Changed**

- **PHP: less time goes on work around the tests.** The sources are read and parsed while the project is copied, installed packages are linked on several cores, and what each test reached is read on every core.
- **Python: tests that loop a lot take less time.** A probe in a loop first looks up whether the current test has been there, and stores only once. Python-Markdown's tests take 0.8 seconds less.
- **Rust: repeat runs are faster, by half a second on ripgrep.** Supercov reads only the parts of its evidence that tests wrote, and no longer waits for the disk to take what it is about to discard. ripgrep's evidence takes 9 MB instead of 34 MB.
- **Rust: small suites start sooner on a repeat run**, 20 to 50 milliseconds on the crates measured. Tests start while Cargo is still finding that nothing is to be built, and run again if Cargo builds something after all. Test binaries that nothing has written to are not hashed again.

