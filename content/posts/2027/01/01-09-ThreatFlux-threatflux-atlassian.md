---
title: ThreatFlux Jira Automation
date: 2027-01-01 09:31:38 +00:00
tags:
  - ThreatFlux
  - GitHub Actions
draft: false
repo: https://github.com/ThreatFlux/threatflux-atlassian
marketplace: https://github.com/marketplace/actions/threatflux-jira-automation
version: v0.8.1
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  This GitHub Action automates the integration of Atlassian Cloud services with GitHub repositories by triggering automated Jira workflows based on committed rules. It uses a Rust SDK that provides RESTful APIs for Jira, Confluence, and Service Management, allowing developers to build operator-driven Jira workflows directly from their GitHub repos.
---


Version updated for **https://github.com/ThreatFlux/threatflux-atlassian** to version **v0.8.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/threatflux-jira-automation) to find the latest changes.

## Action Summary

This GitHub Action automates the integration of Atlassian Cloud services with GitHub repositories by triggering automated Jira workflows based on committed rules. It uses a Rust SDK that provides RESTful APIs for Jira, Confluence, and Service Management, allowing developers to build operator-driven Jira workflows directly from their GitHub repos.

## What's Changed

## Release v0.8.1

### Security

- `health_check`, `create_issue` when it cannot read the new issue back, and `search_issues` when the count fails log
  only the HTTP status of the failure. With `DiagnosticsPolicy::JiraErrorFields` or `IncludeBody` they also logged
  Jira's error messages, which are meant for the returned error alone.

