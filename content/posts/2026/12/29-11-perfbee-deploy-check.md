---
title: PerfBee deploy check
date: 2026-12-29 11:29:18 +00:00
tags:
  - perfbee
  - GitHub Actions
draft: false
repo: https://github.com/perfbee/deploy-check
marketplace: https://github.com/marketplace/actions/perfbee-deploy-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates a site check after a deployment using the PerfBee platform. It performs a crawl, compares it with previous data, and reports on issues such as errors, warnings, and broken links, allowing the job to pass or fail based on specified settings. The action is useful for monitoring website performance and ensuring that live sites are functioning correctly post-deployment.
---


Version updated for **https://github.com/perfbee/deploy-check** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/perfbee-deploy-check) to find the latest changes.

## Action Summary

This GitHub Action automates a site check after a deployment using the PerfBee platform. It performs a crawl, compares it with previous data, and reports on issues such as errors, warnings, and broken links, allowing the job to pass or fail based on specified settings. The action is useful for monitoring website performance and ensuring that live sites are functioning correctly post-deployment.

## What's Changed

The first release. After a deploy, PerfBee crawls your site, compares it with the previous crawl and writes on the run's page what got worse: pages that became noindex, were closed by robots.txt or answer an error, canonicals that name another address, and new broken links.

It only reports unless you set `fail-on`. A check that cannot finish says so and never fails the job.

Use it as `perfbee/deploy-check@v1`. The script behind it runs in Azure Pipelines, GitLab CI and any other runner with bash, curl and jq: see `examples/`.
