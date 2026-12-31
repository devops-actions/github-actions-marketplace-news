---
title: cloudg cloud security scan
date: 2026-12-31 17:49:02 +00:00
tags:
  - morpheuslord
  - GitHub Actions
draft: false
repo: https://github.com/morpheuslord/cloudg
marketplace: https://github.com/marketplace/actions/cloudg-cloud-security-scan
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The cloudg GitHub Action maps and analyzes infrastructure from AWS, Azure, and GCP providers into a graph, automates security scanning, and generates comprehensive reports. It supports inventory mapping without security tools and provides an MCP server for AI agents to work with the data. The action outputs interactive HTML reports, GraphML, RDF, RAG chunks, Terraform files, and can be used to recreate live infrastructure.
---


Version updated for **https://github.com/morpheuslord/cloudg** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cloudg-cloud-security-scan) to find the latest changes.

## Action Summary

The cloudg GitHub Action maps and analyzes infrastructure from AWS, Azure, and GCP providers into a graph, automates security scanning, and generates comprehensive reports. It supports inventory mapping without security tools and provides an MCP server for AI agents to work with the data. The action outputs interactive HTML reports, GraphML, RDF, RAG chunks, Terraform files, and can be used to recreate live infrastructure.

## What's Changed


New metadata, one repaired edge and newer dependencies. Every command, option and finding is what it was in 1.0.2, and files that 1.0.x wrote are read as before. Upgrade with `pipx upgrade cloudg` or `pip install -U "cloudg[all]==1.1.0"`, or pull `ghcr.io/morpheuslord/cloudg:1.1.0`.

Metadata that decides who can reach a resource, for tools that read cloudg's exports. Only new fields: every finding, edge type and existing field stays what it was, except for one edge that was lost before.

- AWS: `public_statements` on queues, topics, functions, repositories, buckets, OpenSearch domains and REST APIs holds the policy statements about everybody, with their conditions; it is `null` where the policy could not be read. Buckets have `acl_allows_public`, Classic Load Balancers `listeners`, instances `ipv6_addresses`, REST APIs `has_policy` and `execute_endpoint_disabled`. VPCs and subnets have `internet_gateway_block_mode` and `internet_gateway_exclusion` (VPC Block Public Access).
- Azure: `firewall_rules` and `allow_azure_services` on SQL, PostgreSQL and MySQL servers and on Redis; `network_default_action`, `ip_rules` and `public_network_access` on Service Bus and Event Hubs namespaces.
- Google Cloud: rules of firewall policies say what narrows them (`narrowed_by`, `targets`, `target_service_accounts`, `target_secure_tags`), networks have `firewall_policy_order`, clusters `dns_endpoint_external`, and instances `created_by`, the name of the instance group manager that made them, or an empty string.
- Fixed: a hierarchical firewall policy is linked to the organization or folder that it governs. The edge pointed at a name that does not exist and was dropped.

The new calls are `ec2:DescribeVpcBlockPublicAccessOptions` and `ec2:DescribeVpcBlockPublicAccessExclusions` on AWS, and the `firewallRules` and `networkRuleSets` children on Azure. All of them read only, and a call that is refused leaves the field `null` or away.

## What's Changed
* deps: bump the python-minor-patch group with 7 updates by @dependabot[bot] in https://github.com/morpheuslord/cloudg/pull/57
* ci: bump the actions-minor-patch group with 4 updates by @dependabot[bot] in https://github.com/morpheuslord/cloudg/pull/56
* feat(inventory): write down what decides who can reach a resource by @morpheuslord in https://github.com/morpheuslord/cloudg/pull/58
* chore: release 1.1.0 by @morpheuslord in https://github.com/morpheuslord/cloudg/pull/59


**Full Changelog**: https://github.com/morpheuslord/cloudg/compare/v1.0.2...v1.1.0
