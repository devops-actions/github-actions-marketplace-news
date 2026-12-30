---
title: pkcs11-check
date: 2026-12-30 01:07:54 +00:00
tags:
  - mingulov
  - GitHub Actions
draft: false
repo: https://github.com/mingulov/pkcs11-check-action
marketplace: https://github.com/marketplace/actions/pkcs11-check
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the testing of a PKCS#11 module using the pkcs11-check tool. It helps identify and report issues in the setup or functionality of the module by running various tests and comparing results against a baseline branch. The action supports multiple profiles to focus on different aspects of the module, such as smoke checks, PQC mechanisms, and others. It is particularly useful for ensuring that changes do not introduce new errors or regressions.
---


Version updated for **https://github.com/mingulov/pkcs11-check-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pkcs11-check) to find the latest changes.

## Action Summary

This GitHub Action automates the testing of a PKCS#11 module using the pkcs11-check tool. It helps identify and report issues in the setup or functionality of the module by running various tests and comparing results against a baseline branch. The action supports multiple profiles to focus on different aspects of the module, such as smoke checks, PQC mechanisms, and others. It is particularly useful for ensuring that changes do not introduce new errors or regressions.

## What's Changed

**Before you update:** this version needs pkcs11-check 0.5.0 or later. With `@v1` you get it automatically. If your workflow pins an older `pkcs11-check-version`, the step stops with an error:

- set the pin to `0.5.0` and, if you compare with a file in your repository, make that file new, or
- stay on the old version with `mingulov/pkcs11-check-action@v1.1.0`.

**What is new:**

- **Clear run page:** the verdict first, then what got worse and each failed test with its severity and the rule of the standard.
- **`known-failures`:** a file with reviewed failures. Only a new failure fails the step. Each report has a file to start from.
- **`profile`:** also show what the module does with each mechanism, and what changed.
- **Fewer wrong green runs:** a crash that a test caught in a process of its own, a passed test that is gone, and a damaged result now fail the step.
- **Pull requests from forks:** a run without a PIN is not compared with one that had it.
- **Workers and shards:** share a long run between several tokens or several jobs (`worker-config`, `workers`, `shard-*`). See [docs/parallel.md](https://github.com/mingulov/pkcs11-check-action/blob/v1.2.0/docs/parallel.md).
- **Clear errors:** the annotation says why a step failed, for example "PIN incorrect for slot 0". Before, it could show the first line of the log.
- **Containers:** Alpine works with its own Python 3.12+, and Debian also without `python3-venv`.
- **Shorter README:** details moved to [docs](https://github.com/mingulov/pkcs11-check-action/tree/v1.2.0/docs), and all numbers and examples are for 0.5.0.
- **IBM POWER example:** compare SoftHSM2 on x86-64 and on emulated ppc64le.

The first run with a new pkcs11-check version is not compared with the old one as a gate. The run on your main branch makes the new reference.

In the CI of this repository: no macOS jobs because of long queues (macOS is still supported), and provider jobs with packaged modules only.

