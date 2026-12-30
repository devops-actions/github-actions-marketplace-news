---
title: DMARCPing Domain, SEO, SSL & XML Feed Audit
date: 2026-12-30 18:46:49 +00:00
tags:
  - Timkovova
  - GitHub Actions
draft: false
repo: https://github.com/Timkovova/dmarcping-audit-action
marketplace: https://github.com/marketplace/actions/dmarcping-domain-seo-ssl-xml-feed-audit
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The DMARCPing Domain, SEO, SSL & XML Feed Audit GitHub Action automatically audits a website's robots.txt file for disallowing crawling, checks SSL certificates and HTTP response times, validates e-commerce and sitemap feeds, and generates a detailed report in the GitHub Actions run summary. It also provides real-time monitoring through DMARCPing's 24/7 service, sending alerts if issues arise.
---


Version updated for **https://github.com/Timkovova/dmarcping-audit-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dmarcping-domain-seo-ssl-xml-feed-audit) to find the latest changes.

## Action Summary

The DMARCPing Domain, SEO, SSL & XML Feed Audit GitHub Action automatically audits a website's robots.txt file for disallowing crawling, checks SSL certificates and HTTP response times, validates e-commerce and sitemap feeds, and generates a detailed report in the GitHub Actions run summary. It also provides real-time monitoring through DMARCPing's 24/7 service, sending alerts if issues arise.

## What's Changed

Initial release of the DMARCPing Audit GitHub Action (`Timkovova/dmarcping-audit-action@v1`).

### Features
- Post-deploy HTTP/TTFB, SSL certificate, DMARC/SPF, `robots.txt`, XML Sitemap, and E-Commerce XML product feed audits.
- Zero API key required via DMARCPing public endpoints.
- Outputs structured audit status and GitHub Actions Step Summary.
