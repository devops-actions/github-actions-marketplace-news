---
title: Enterprise PQC Evidence Review
date: 2026-12-31 09:51:06 +00:00
tags:
  - prateek121
  - GitHub Actions
draft: false
repo: https://github.com/prateek121/enterprise-pqc-migration
marketplace: https://github.com/marketplace/actions/enterprise-pqc-evidence-review
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Enterprise PQC migration kit automates the planning, testing, and reviewing of post-quantum cryptography (PQC) migrations in one connection or signing workflow at a time. It allows PKI teams to exercise real algorithms locally and monitor which systems still lack evidence for a rollout. The tool provides synthetic records and checks missing interoperability, negative tests, rollbacks, and approvals.
---


Version updated for **https://github.com/prateek121/enterprise-pqc-migration** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/enterprise-pqc-evidence-review) to find the latest changes.

## Action Summary

The Enterprise PQC migration kit automates the planning, testing, and reviewing of post-quantum cryptography (PQC) migrations in one connection or signing workflow at a time. It allows PKI teams to exercise real algorithms locally and monitor which systems still lack evidence for a rollout. The tool provides synthetic records and checks missing interoperability, negative tests, rollbacks, and approvals.

## What's Changed

Check CycloneDX 1.6 and 1.7 algorithm mappings alongside stage-specific migration evidence.

In four synthetic cases, matching names alone missed two mapping changes. Comparing references and names flagged all three changes and passed the unchanged control.

[Install the CLI](https://github.com/prateek121/enterprise-pqc-migration/blob/v1.1.0/README.md#install) · [Use the GitHub Action](https://github.com/prateek121/enterprise-pqc-migration/blob/v1.1.0/README.md#github-actions) · [Configure local MCP](https://github.com/prateek121/enterprise-pqc-migration/blob/v1.1.0/README.md#local-mcp-server)

The wheel supports Python 3.9+. For agent clients, install the optional MCP extra with Python 3.10+ or use the MCPB 0.4 bundle with uv. The server reads operator-selected local inputs and returns a structured summary. The example configuration requires local fixture paths.

Verify downloads against SHA256SUMS. The synthetic benchmarks cover only the documented cases.

