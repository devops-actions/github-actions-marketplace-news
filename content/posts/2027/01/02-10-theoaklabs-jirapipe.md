---
title: "JiraPipe - Jira & JSM Cloud Sync"
date: 2027-01-02 10:31:03 +00:00
tags:
  - "theoaklabs"
  - GitHub Actions
draft: false
repo: "https://github.com/theoaklabs/jirapipe"
marketplace: "https://github.com/marketplace/actions/jirapipe-jira-jsm-cloud-sync"
version: "v1.2.22"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "JiraPipe automates the synchronization of Jira & JSM Cloud data into various warehouses, such as Postgres, Parquet, S3/R2, BigQuery, and Snowflake. It ensures zero outbound phone-home by only communicating with your configured Jira site and target destinations, uses pagination and backoff to handle rate limits, reconstructs initial state rows for accurate historical queries, and provides deterministic schema evolution for `customfield_*` columns. The action supports scoped token and service account authentication and offers a suite of normalized output tables for analytics."
---


Version updated for **https://github.com/theoaklabs/jirapipe** to version **v1.2.22**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/jirapipe-jira-jsm-cloud-sync) to find the latest changes.

## Action Summary

JiraPipe automates the synchronization of Jira & JSM Cloud data into various warehouses, such as Postgres, Parquet, S3/R2, BigQuery, and Snowflake. It ensures zero outbound phone-home by only communicating with your configured Jira site and target destinations, uses pagination and backoff to handle rate limits, reconstructs initial state rows for accurate historical queries, and provides deterministic schema evolution for `customfield_*` columns. The action supports scoped token and service account authentication and offers a suite of normalized output tables for analytics.

## What's Changed

JiraPipe v1.2.22 is the structural wrap-up release: Snowflake MERGE row lookup upgraded from O(C^2) to O(C), exact runtime secret scrubbing expanded with URL-encoded and base64 variants, DB DSN password redaction hardened, strict ASCII float validation and underflow-to-zero checks added across Postgres/BigQuery/Snowflake, S3 partition pruning anchored to /issues/, mixed-scale Decimal PK widening fixed in Parquet, structural NFKC host checks added, and fail-fast validation added for empty --output-dir on parquet. Verified with 223 Python tests (3.11 + 3.12), signed container digest, CycloneDX SBOM attestation, and SLSA build provenance.
