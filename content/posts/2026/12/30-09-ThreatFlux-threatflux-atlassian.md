---
title: ThreatFlux Jira Automation
date: 2026-12-30 09:37:17 +00:00
tags:
  - ThreatFlux
  - GitHub Actions
draft: false
repo: https://github.com/ThreatFlux/threatflux-atlassian
marketplace: https://github.com/marketplace/actions/threatflux-jira-automation
version: v0.8.0
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  This GitHub Action automates the integration of Atlassian Cloud services such as Jira and Confluence using a Rust SDK. It provides a reusable REST API client for various Atlassian products, including projects, users, issues, comments, and more. The action is built on this SDK to simplify event-driven automation tasks in GitHub workflows, allowing developers to manage Atlassian resources directly from their repositories.
---


Version updated for **https://github.com/ThreatFlux/threatflux-atlassian** to version **v0.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/threatflux-jira-automation) to find the latest changes.

## Action Summary

This GitHub Action automates the integration of Atlassian Cloud services such as Jira and Confluence using a Rust SDK. It provides a reusable REST API client for various Atlassian products, including projects, users, issues, comments, and more. The action is built on this SDK to simplify event-driven automation tasks in GitHub workflows, allowing developers to manage Atlassian resources directly from their repositories.

## What's Changed

## Release v0.8.0

### Breaking Changes
- feat!: keep the rate-limit detail of a refused request (73f92fd)
- feat!: send any request, and authenticate with a bearer token (eabff6f)
- feat!: complete the OAuth 2.0 flow and remove the retired MCP client (8337cf9)
- feat!: close the gaps between the SDK and Atlassian's current APIs (ce93b70)

### Features
- feat: add Jira Software boards, sprints, epics and backlogs (f437b01)
- feat: cover issue, collaboration, project and bulk operations in v3 (6ed1bab)
- feat: write tables, panels, mentions and the other rich ADF nodes (290e561)
- feat: add Confluence pages, comments, attachments, spaces and search (f551cee)
- feat: add Jira Service Management requests, request types and organizations (310fab2)

### Bug Fixes
- fix: read issues that have a parent, and keep the key of a created issue (68c7eea)
- fix: search and list projects through the routes Jira Cloud still serves (ded0298)
- fix: close holes found in review of the new API coverage (6860694)
- fix: bound the project list and keep values out of raw request debug output (8e3abbb)
- fix: stop on lists that do not advance, and accept thinner Confluence replies (4669bb3)
- fix: report the count itself when a search asks for no issues (ed1e16e)
- fix: close the gaps the reviews found (44c4e2d)
- fix: keep redirects and sign-outs from leaking what they should not (05b83ed)
- fix: submit a conversion once, and close what another full read found (9baeeca)
- fix: say that a write was accepted wherever its reply is lost (fc2aba7)
- fix: end a waiting sign-in when the user signs out (f096b50)
- fix: send an authorization code once when callbacks overlap (55f9690)

