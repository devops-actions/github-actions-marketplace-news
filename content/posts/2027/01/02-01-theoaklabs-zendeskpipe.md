---
title: "ZendeskPipe - Zendesk Support & SLA Sync"
date: 2027-01-02 01:30:35 +00:00
tags:
  - "theoaklabs"
  - GitHub Actions
draft: false
repo: "https://github.com/theoaklabs/zendeskpipe"
marketplace: "https://github.com/marketplace/actions/zendeskpipe-zendesk-support-sla-sync"
version: "v1.1.11"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "ZendeskPipe is a zero-egress GitHub Action that automates the extraction and synchronization of Zendesk Support and SLA data into various storage systems including Postgres, Parquet, S3/R2, BigQuery, or Snowflake. It uses confidential OAuth (`client_credentials`) for secure access to Zendesk without exposing credentials on GitHub Actions runners. The action supports first-party incremental exports, automatic token refreshes, and zero-dbt BI-ready tables."
---


Version updated for **https://github.com/theoaklabs/zendeskpipe** to version **v1.1.11**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zendeskpipe-zendesk-support-sla-sync) to find the latest changes.

## Action Summary

ZendeskPipe is a zero-egress GitHub Action that automates the extraction and synchronization of Zendesk Support and SLA data into various storage systems including Postgres, Parquet, S3/R2, BigQuery, or Snowflake. It uses confidential OAuth (`client_credentials`) for secure access to Zendesk without exposing credentials on GitHub Actions runners. The action supports first-party incremental exports, automatic token refreshes, and zero-dbt BI-ready tables.

## What's Changed

Hotfix release replacing the complex `password=` redaction regex in `cli.py` with a simple, linear-time scanner.

### Fix
- **Linear-time `password=` redaction scanner (`cli.py`):** Replaced the hand-unrolled regex with `_redact_password_kv()`, eliminating the `4k+2` backslash regression from `v1.1.10` while keeping guaranteed $O(n)$ performance across plain, quoted, doubled-quote, escaped-outer-quote, multiline, and truncated values.

### Container Image
- `ghcr.io/theoaklabs/zendeskpipe:1.1.11` (and `:v1`)
- Digest: `sha256:ec2ccd000d02ae6e6ba4236420cf85b49781cd3ab56752de90918eb23fbb466e`
- Signed with Cosign OIDC, SLSA build provenance, and CycloneDX SBOM attestations (2 Sigstore bundles).
