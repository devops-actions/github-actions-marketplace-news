---
title: SpecStream Backlink and Authority Check
date: 2026-12-05 06:48:53 +00:00
tags:
  - Specstreamai
  - GitHub Actions
draft: false
repo: https://github.com/Specstreamai/open-backlink-check-action
marketplace: https://github.com/marketplace/actions/specstream-backlink-and-authority-check
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The SpecStream Backlink and Authority Check GitHub Action provides a free, open-source tool to check the domain authority, global rank, and top referring domains of up to 50 websites. It offers a quick start with configuration options for filtering, outputting results, and handling errors. The main function is to automate SEO audits and link building efforts by providing real-time insights into website performance and linking activity.
---


Version updated for **https://github.com/Specstreamai/open-backlink-check-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specstream-backlink-and-authority-check) to find the latest changes.

## Action Summary

The SpecStream Backlink and Authority Check GitHub Action provides a free, open-source tool to check the domain authority, global rank, and top referring domains of up to 50 websites. It offers a quick start with configuration options for filtering, outputting results, and handling errors. The main function is to automate SEO audits and link building efforts by providing real-time insights into website performance and linking activity.

## What's Changed

First release of the SpecStream Backlink and Authority Check.

* Domain authority from 0 to 100, global rank as a share of 223.9M scored domains, referring domains and outbound hosts, for up to 50 domains in one free call with no key.
* The strongest referring domains of the domains you pick.
* A Step Summary table, a JSON report, a `min-authority` gate that fails the step below your threshold, and a live authority badge for your README.
* Optional `api-key` for up to 100 domains per call on the SpecStream Link Graph API.

```yaml
- uses: Specstreamai/open-backlink-check-action@v1
  with:
    domains: yourcompany.com, competitor.com
```

