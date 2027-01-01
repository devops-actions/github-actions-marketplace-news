---
title: phpwhiff
date: 2027-01-01 01:57:29 +00:00
tags:
  - vibe-with-me-tools
  - GitHub Actions
draft: false
repo: https://github.com/vibe-with-me-tools/phpwhiff
marketplace: https://github.com/marketplace/actions/phpwhiff
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The phpwhiff action is a tool that checks PHP code style before running `phpcs`, offering a faster alternative with similar functionality. It supports PSR-12 and WordPress standards, providing detailed error messages and the ability to fix some issues automatically. The action runs on Linux and Macs with Apple silicon, can be used as a GitHub Action or built from source for custom configurations.
---


Version updated for **https://github.com/vibe-with-me-tools/phpwhiff** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/phpwhiff) to find the latest changes.

## Action Summary

The phpwhiff action is a tool that checks PHP code style before running `phpcs`, offering a faster alternative with similar functionality. It supports PSR-12 and WordPress standards, providing detailed error messages and the ability to fix some issues automatically. The action runs on Linux and Macs with Apple silicon, can be used as a GitHub Action or built from source for custom configurations.

## What's Changed

phpwhiff fixes now, too. `phpwhiff --fix` does the work of `phpcbf`, with the same options, report and exit codes.

- Every rule of PSR-1, PSR-2, PSR-12 and the WordPress standards that `phpcbf` can fix, phpwhiff can fix as well.
- Both fixed 19,356 real files with PSR-12 and with the WordPress standard, and the results are the same byte for byte.
  The exceptions: 12 files on which `phpcbf` stops with a PHP error, and 7 that it turns into broken PHP. phpwhiff
  keeps those valid.
- 188 WooCommerce files with the WordPress standard are fixed in 0.32 seconds. `phpcbf` takes 12 on four cores and 35 on
  one. Those are times on one Linux machine with four cores.
- `--suffix` writes the fixed code to other files. Without it, your files change, so commit first.
- A file that a link in the same folder leads to is checked once, as in PHP_CodeSniffer. Before, it was checked twice.

Checking works as in 0.2.0: both give the same output for 20,297 files.


