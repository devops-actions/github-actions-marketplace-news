---
title: AI Site Launch Check
date: 2027-01-01 10:45:59 +00:00
tags:
  - kenblack322
  - GitHub Actions
draft: false
repo: https://github.com/kenblack322/ai-site-check
marketplace: https://github.com/marketplace/actions/ai-site-launch-check
version: v1.8.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `ai-site-check`, automates various checks on a website to ensure it is ready for deployment. It identifies potential issues such as dead backends, broken forms, leaked keys, AI crawler access, and missing llms.txt entries, sitemap validation, Webflow redirect CSV checks, and CMS CSV validation before deployment. The action provides an easy-to-use CLI tool and an MCP (MCP server) for developers to perform these checks during the development process, ensuring a smooth transition from preview to production.
---


Version updated for **https://github.com/kenblack322/ai-site-check** to version **v1.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-site-launch-check) to find the latest changes.

## Action Summary

This GitHub Action, `ai-site-check`, automates various checks on a website to ensure it is ready for deployment. It identifies potential issues such as dead backends, broken forms, leaked keys, AI crawler access, and missing llms.txt entries, sitemap validation, Webflow redirect CSV checks, and CMS CSV validation before deployment. The action provides an easy-to-use CLI tool and an MCP (MCP server) for developers to perform these checks during the development process, ensuring a smooth transition from preview to production.

## What's Changed

Uses ai-site-check 0.4.9. New public conformance suite and the spec fixes it found.

- Conformance suite in conformance/: 1614 synthetic cases for robots.txt, llms.txt, sitemap, page meta and JSON-LD, and answer readiness. CC0 data (JSONL), a deterministic generator, hand-written edge cases and a runner (`npm run conformance`) with an adapter interface so other tools can run it too.
- robots.txt: CR-only line endings, byte order mark, /robots.txt always allowed, percent-encoding normalization per RFC 9309 2.2.2.
- noindex: content="none", googlebot meta, all robots meta tags, X-Robots-Tag scoped to another crawler.
- llms.txt: the H1 must come first, a file with only an H1 and no links is valid, links with a title are accepted.
- JSON-LD: Article, BlogPosting, NewsArticle and Organization fields are now recommended, not required.
- sitemap: namespace-prefixed root is found, the root element is case-sensitive (uppercase URLSET not accepted).
- New README with logo, demo GIF and Simplified Chinese translation.

