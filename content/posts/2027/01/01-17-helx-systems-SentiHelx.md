---
title: SentiHelx security scan
date: 2027-01-01 17:46:29 +00:00
tags:
  - helx-systems
  - GitHub Actions
draft: false
repo: https://github.com/helx-systems/SentiHelx
marketplace: https://github.com/marketplace/actions/sentihelx-security-scan
version: v0.7.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SentiHelx automates 12 low-impact security checks on websites or APIs owned by the user. It scans response headers and cookies to identify misconfigurations such as CSP (Content Security Policy) settings that allow unsafe scripts and styles, CORS misconfigurations, authentication bypasses, IDOR (Insecure Direct Object Reference) vulnerabilities, cookie flags issues, SameSite cookie problems, security basic header weaknesses, exposed files, dangerous method usage, TRACE method enabled, open redirect parameters, and more. The action prints detailed reports of any vulnerabilities found and provides guidance on how to fix them.
---


Version updated for **https://github.com/helx-systems/SentiHelx** to version **v0.7.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentihelx-security-scan) to find the latest changes.

## Action Summary

SentiHelx automates 12 low-impact security checks on websites or APIs owned by the user. It scans response headers and cookies to identify misconfigurations such as CSP (Content Security Policy) settings that allow unsafe scripts and styles, CORS misconfigurations, authentication bypasses, IDOR (Insecure Direct Object Reference) vulnerabilities, cookie flags issues, SameSite cookie problems, security basic header weaknesses, exposed files, dangerous method usage, TRACE method enabled, open redirect parameters, and more. The action prints detailed reports of any vulnerabilities found and provides guidance on how to fix them.

## What's Changed

A CI job that is green today can turn red, with exit 5, if the app it scans is broken: see the first entry.

### Changed

- `scan` says when it replaces a report that was there.

### Fixed

- `--fail-on` could exit 0 with the database of the app down. `auth-bypass-admin` said `OK` because `/admin` was refused, which a router can do without the rest of the app. It now asks for the home page first, and a 5xx there makes the check `degraded`. So does one that `exposed-files` and `cors-reflected-credentials` get, which left them `not_run`. An app that always answers a 5xx at `/` needs `[target.paths] headers-security-basic`, set to a path that answers.
- `auth-bypass-admin` and `idor-second-identity` reported a critical finding when a firewall started to block the scan, or the app broke behind a home page that still answers, before the request they compare with. `idor-second-identity` said `OK` when that happened one request earlier. They repeat a request that was served, and are `degraded` if it fails now.
- `exposed-files` listed a file as `fixed` against a baseline when it answered a server error and a random path did too, as in a broken app. It is `not_comparable`, and the evidence says why.


