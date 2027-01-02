---
title: "Radarward Site Check"
date: 2027-01-02 09:11:33 +00:00
tags:
  - "Radarwardbot"
  - GitHub Actions
draft: false
repo: "https://github.com/Radarwardbot/radarward-action"
marketplace: "https://github.com/marketplace/actions/radarward-site-check"
version: "v1.0.1"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The Radarward Site Check GitHub Action automates the process of checking website metrics such as SEO, broken links, SSL, security headers, and speed after each deploy. It writes the results either as a pull request comment or in the job summary and provides detailed output for analysis. The action is designed to be lightweight and doesn't require any account or API keys, making it easy to integrate into GitHub workflows."
---


Version updated for **https://github.com/Radarwardbot/radarward-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/radarward-site-check) to find the latest changes.

## Action Summary

The Radarward Site Check GitHub Action automates the process of checking website metrics such as SEO, broken links, SSL, security headers, and speed after each deploy. It writes the results either as a pull request comment or in the job summary and provides detailed output for analysis. The action is designed to be lightweight and doesn't require any account or API keys, making it easy to integrate into GitHub workflows.

## What's Changed

Check your website after each deploy: on-page SEO, broken links, SSL, security headers and speed.

- No account and no API key
- Fails the job on real problems or below a minimum score
- Job summary, outputs and a JSON report
- Optional pull request comment that is updated on each run
- Downloads nothing while it runs

```yaml
- uses: Radarwardbot/radarward-action@v1
  with:
    url: https://example.com
    min-score: 80
```
