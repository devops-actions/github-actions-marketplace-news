---
title: "spurlos website check"
date: 2027-01-02 01:26:26 +00:00
tags:
  - "mmohrx"
  - GitHub Actions
draft: false
repo: "https://github.com/mmohrx/spurlos"
marketplace: "https://github.com/marketplace/actions/spurlos-website-check"
version: "v0.11.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "*spurlos* is a tool designed to audit websites, revealing their privacy practices in detail before any user interaction. It assesses various aspects such as third-party server usage, cookies set by trackers, cross-domain data sharing, fingerprinting capabilities, permissions requests, and more. The action provides insights into how websites handle personal information and privacy, helping developers identify potential issues early on."
---


Version updated for **https://github.com/mmohrx/spurlos** to version **v0.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/spurlos-website-check) to find the latest changes.

## Action Summary

*spurlos* is a tool designed to audit websites, revealing their privacy practices in detail before any user interaction. It assesses various aspects such as third-party server usage, cookies set by trackers, cross-domain data sharing, fingerprinting capabilities, permissions requests, and more. The action provides insights into how websites handle personal information and privacy, helping developers identify potential issues early on.

## What's Changed


- The MCP tool `scan` describes itself more briefly, with its checks in groups, and now says what it cannot do: tell what loads after accepting or refusing, or log in.
- With `--mobile`, the picture of the page in the HTML and PDF report is about the size of a phone. Before, it filled the width and ran over two pages of the PDF.
- HTML and PDF: when the checked page is an error page or did not finish loading, a yellow box right above the verdict says so. Before, it was a small grey line.
- On an error page, `noindex` is now green instead of yellow, as it is usual there, and the report no longer advises removing it.
- The check “Privacy policy text” is now “Services in privacy policy”, and says “no known services to look for” when there are none. Next to a missing privacy policy, the old words read as if it were fine. The name in `--json` stays `policy`.
- When security headers are missing or the CSP has gaps, the report says what security headers are and who can set them up.
- The accessibility check says “basics in order, nothing more is checked”, so that the one line in the PDF does not promise more.
- HTML and PDF name the phone and GPC visits without the command line option.
- The red, yellow and green text of the light HTML report and PDF is darker: at least 4.5:1 on its background.


