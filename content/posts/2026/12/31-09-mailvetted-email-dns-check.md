---
title: Email DNS Check SPF, DKIM, DMARC
date: 2026-12-31 09:27:09 +00:00
tags:
  - mailvetted
  - GitHub Actions
draft: false
repo: https://github.com/mailvetted/email-dns-check
marketplace: https://github.com/marketplace/actions/email-dns-check-spf-dkim-dmarc
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action checks the email DNS records of specified domains, including SPF, DKIM, DMARC, MX, and additional blocklists like Spamhaus DBL and SURBL. It ensures that the DNS configuration is correct and follows best practices, providing clear issues if any problems are found. The action also supports creating tracking issues in GitHub for better organization and management of DNS checks.
---


Version updated for **https://github.com/mailvetted/email-dns-check** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/email-dns-check-spf-dkim-dmarc) to find the latest changes.

## Action Summary

This GitHub Action checks the email DNS records of specified domains, including SPF, DKIM, DMARC, MX, and additional blocklists like Spamhaus DBL and SURBL. It ensures that the DNS configuration is correct and follows best practices, providing clear issues if any problems are found. The action also supports creating tracking issues in GitHub for better organization and management of DNS checks.

## What's Changed

First release.

- SPF: follows includes and redirects, counts DNS lookups (limit 10) and void lookups (limit 2), names the email services it finds
- DMARC: policy, pct, report address; subdomains inherit the parent's policy
- DKIM: key size, test mode, wildcard records; your own selectors or those of 65 common services
- Blocklists: domain on Spamhaus DBL / SURBL, sending IPs on Spamhaus ZEN, Barracuda, SpamCop, UCEPROTECT
- Optional tracking issue: opens when something breaks, closes itself when it's fixed
- No account or API key: DNS only
