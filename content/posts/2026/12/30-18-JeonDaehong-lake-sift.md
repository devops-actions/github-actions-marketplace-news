---
title: lake-sift data diff
date: 2026-12-30 18:14:06 +00:00
tags:
  - JeonDaehong
  - GitHub Actions
draft: false
repo: https://github.com/JeonDaehong/lake-sift
marketplace: https://github.com/marketplace/actions/lake-sift-data-diff
version: v0.7.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The lake-sift action compares two tables row by row and cell by cell across different data formats (Parquet, Iceberg, Delta) and databases (PostgreSQL). It reports differences between the tables, including added rows, removed rows, and changed cells. The action is useful for validating migrations, backfills, or exports, and can be integrated into CI workflows or GitHub Actions to ensure data integrity.
---


Version updated for **https://github.com/JeonDaehong/lake-sift** to version **v0.7.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lake-sift-data-diff) to find the latest changes.

## Action Summary

The lake-sift action compares two tables row by row and cell by cell across different data formats (Parquet, Iceberg, Delta) and databases (PostgreSQL). It reports differences between the tables, including added rows, removed rows, and changed cells. The action is useful for validating migrations, backfills, or exports, and can be integrated into CI workflows or GitHub Actions to ensure data integrity.

## What's Changed

**Compare many tables in one run.** `lake-sift batch` reads a list of table pairs and reports on one page which are equal, which differ and which could not be checked.

```ini
# tables.ini
[defaults]
left = postgres:old/public.{name}
right = iceberg:lake/sales.{name}
key = id

[orders]
[customers]
```

```bash
lake-sift batch tables.ini
```

Install it with `pip install -U lake-sift` ([PyPI](https://pypi.org/project/lake-sift/0.7.1/)). In a workflow, use `JeonDaehong/lake-sift@v0.7.1`.

## Before you upgrade

- **PyArrow 14.0.1 or later is required** (before: 14.0.0). PyArrow 14.0.0 and older can run code from a crafted file (CVE-2023-47248).
- **The `iceberg` extra needs PyArrow 17 or later, the `delta` extra PyArrow 16 or later.** With an older one these sources ended in an error. If you pin PyArrow, raise the pin first.
- How a single pair is compared has not changed since 0.7.0.

## New

- **One table that could not be checked does not stop the others.** The exit code is then 2. Two empty tables count as "not checked" unless you allow it.
- **`--results DIR` and `--resume`** keep every result and go on after an interruption. A table is not compared again while its inputs, its options and the library versions are the same.
- **`group-by`** in the list counts rows per day or value on both sides and names days without rows.
- **One memory limit for the whole run**, with `--jobs`, `--max-connections` and `--timeout`.
- **Python API:** `diff(..., threads=N, group_by=COLUMN)`, `DiffResult.row_counts()` and `DiffResult.groups`.

See [Many tables](https://github.com/JeonDaehong/lake-sift/blob/v0.7.1/docs/batch.md) and the [changelog](https://github.com/JeonDaehong/lake-sift/blob/v0.7.1/CHANGELOG.md).

## Good to know

- `--resume` always compares PostgreSQL, Redshift and Databricks tables again. For local files it looks only at size and times.
- `--resume` with files on S3 was tested with a local stand-in, **not yet with a real bucket**.
- Redshift and Databricks sources are **not yet verified against the real services**. Try them on a table whose answer you know first.

