---
title: buckettrace — S3/GCS/R2 Write Guard & Cost Gate
date: 2026-12-30 10:45:56 +00:00
tags:
  - systemsinproduction
  - GitHub Actions
draft: false
repo: https://github.com/systemsinproduction/buckettrace
marketplace: https://github.com/marketplace/actions/buckettrace-s3-gcs-r2-write-guard-cost-gate
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:**
  
  buckettrace is a tool that provides a local/CI seatbelt to detect accidental writes and excessive requests to production buckets. It stops scripts, notebooks, and tests from writing to shared buckets and blocks storage calls before they are made, providing detailed line of code information in the event of a write. The action counts requests per line of code and fails builds when they exceed specified limits, complementing IAM and billing alerts by providing precise error reporting before any actual writes occur.
---


Version updated for **https://github.com/systemsinproduction/buckettrace** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/buckettrace-s3-gcs-r2-write-guard-cost-gate) to find the latest changes.

## Action Summary

**Summary:**

buckettrace is a tool that provides a local/CI seatbelt to detect accidental writes and excessive requests to production buckets. It stops scripts, notebooks, and tests from writing to shared buckets and blocks storage calls before they are made, providing detailed line of code information in the event of a write. The action counts requests per line of code and fails builds when they exceed specified limits, complementing IAM and billing alerts by providing precise error reporting before any actual writes occur.

## What's Changed

**Upgrade if you rely on the write guard or on receipts.** 0.1.0 could let protected writes through and still report `VERIFIED`. Receipts written by 0.1.0 are now rejected by `verify-receipt`.

### Most important fixes
- Writes by pandas and pyarrow (`df.to_parquet("s3://prod-...")`) are now blocked. 0.1.0 could not see them.
- `guard()`, `pytest --buckettrace`, and the notebook magics now pass their rules on to Python child processes. Programs that cannot be checked, such as `curl` or `aws`, are named in the report, and the receipt is not verified.
- `--proxy-upstream` works with MinIO and other servers that check signatures.
- Call sites show your own line of code instead of a line inside `s3fs`, `gcsfs`, pandas, or boto3.
- Calls of forked and terminated workers are no longer lost.
- Ctrl-C and other signals reach the wrapped command, and the report is still written.

### Before you upgrade
- `buckettrace run` and `pytest --buckettrace` now **fail** when write rules or limits are on and something ran that could not be checked. 0.1.0 only printed a warning. Accept known cases by name with `--allow-untraced`.
- The summary of `buckettrace run` goes to standard error, so it no longer ends up in the output of your command.
- `buckettrace report` refuses traces written by 0.1.0.

### New
- `httpcore`, `httpx2`, and `tornado.httpclient` are checked and counted.
- `buckettrace.install_hooks()` for scripts that import pyarrow before their first `guard()`.
- Many more native engines are detected and named, for example `obstore`, `datafusion`, `daft`, and GDAL.

Tested with real boto3, s3fs, gcsfs, pandas, and pyarrow against a local S3 server, not against real cloud accounts.

`pip install --upgrade buckettrace`

Every change is listed in the [changelog](https://github.com/systemsinproduction/buckettrace/blob/v0.2.0/CHANGELOG.md).

