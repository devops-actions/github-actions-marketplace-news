---
title: SBOM Inventory Diff
date: 2026-12-31 01:54:04 +00:00
tags:
  - prateek121
  - GitHub Actions
draft: false
repo: https://github.com/prateek121/sbom-inventory-diff
marketplace: https://github.com/marketplace/actions/sbom-inventory-diff
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action compares two CycloneDX or SPDX JSON snapshots to identify added, removed, and upgraded packages. It solves problems related to dependency management by automating the review of package changes between two versions, such as identifying new features or vulnerabilities in software updates. The key capabilities include offline comparison of inventory files, support for various SBOM formats, and integration with a local MCP server for faster processing.
---


Version updated for **https://github.com/prateek121/sbom-inventory-diff** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sbom-inventory-diff) to find the latest changes.

## Action Summary

This GitHub Action compares two CycloneDX or SPDX JSON snapshots to identify added, removed, and upgraded packages. It solves problems related to dependency management by automating the review of package changes between two versions, such as identifying new features or vulnerabilities in software updates. The key capabilities include offline comparison of inventory files, support for various SBOM formats, and integration with a local MCP server for faster processing.

## What's Changed

Compare saved GitHub dependency graph or SPDX 2.2 and 2.3 JSON exports as well as CycloneDX.

Across six synthetic comparisons, whole-document equality raised two false alarms and matching names and versions missed one change. The checker matched all six expected outcomes.

[Install the CLI](https://github.com/prateek121/sbom-inventory-diff/blob/v1.1.0/README.md#install) · [Use the GitHub Action](https://github.com/prateek121/sbom-inventory-diff/blob/v1.1.0/README.md#github-actions) · [Configure local MCP](https://github.com/prateek121/sbom-inventory-diff/blob/v1.1.0/README.md#local-mcp-server)

The wheel supports Python 3.9+. For agent clients, install the optional MCP extra with Python 3.10+ or use the MCPB 0.4 bundle with uv. The server reads operator-selected local inputs and returns a structured summary. The example configuration requires local fixture paths.

Verify downloads against SHA256SUMS. The synthetic benchmarks cover only the documented cases.

