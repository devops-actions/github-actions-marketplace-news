---
title: "CrawlCove SEO Crawl"
date: 2027-01-01 23:39:49 +00:00
tags:
  - "CrawlCove"
  - GitHub Actions
draft: false
repo: "https://github.com/CrawlCove/seo-audit-action"
marketplace: "https://github.com/marketplace/actions/crawlcove-seo-crawl"
version: "v1.1.9"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The SEO audit GitHub Action crawls a staging or preview URL on every pull request to detect and fix SEO regressions such as broken links, missing titles, noindex pages, and redirect chains. It posts the findings as comments on the PR if any issues are found, helping maintain high search engine visibility by ensuring that all pages have proper metadata and no harmful indexing directives."
---


Version updated for **https://github.com/CrawlCove/seo-audit-action** to version **v1.1.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crawlcove-seo-crawl) to find the latest changes.

## Action Summary

The SEO audit GitHub Action crawls a staging or preview URL on every pull request to detect and fix SEO regressions such as broken links, missing titles, noindex pages, and redirect chains. It posts the findings as comments on the PR if any issues are found, helping maintain high search engine visibility by ensuring that all pages have proper metadata and no harmful indexing directives.

## What's Changed

- Runs seo-crawler-cli v1.2.11 by default. A link the site writes to itself with `http://`, or with or
  without `www`, is now followed, so the page behind it is checked. A site with such links may see
  more pages checked, and faults on them, than before.


