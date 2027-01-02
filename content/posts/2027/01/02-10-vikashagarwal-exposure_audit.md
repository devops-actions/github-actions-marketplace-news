---
title: "Exposure Audit"
date: 2027-01-02 10:23:01 +00:00
tags:
  - "vikashagarwal"
  - GitHub Actions
draft: false
repo: "https://github.com/vikashagarwal/exposure_audit"
marketplace: "https://github.com/marketplace/actions/exposure-audit"
version: "v0.9.5"
dependentsNumber: "?"
actionType: "Docker"
actionSummary: "**Summary:**\nThe exposure_audit action helps identify and list open vulnerabilities affecting an application by analyzing packages, libraries, Ruby versions, and more. It provides insights on whether the app uses vulnerable parts, identifies known exploits, detects malicious packages, and recommends fixes to address security risks. The tool also generates CycloneDX SBOM and VEX for integration with other security tools."
---


Version updated for **https://github.com/vikashagarwal/exposure_audit** to version **v0.9.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/exposure-audit) to find the latest changes.

## Action Summary

**Summary:**
The exposure_audit action helps identify and list open vulnerabilities affecting an application by analyzing packages, libraries, Ruby versions, and more. It provides insights on whether the app uses vulnerable parts, identifies known exploits, detects malicious packages, and recommends fixes to address security risks. The tool also generates CycloneDX SBOM and VEX for integration with other security tools.

## What's Changed

Why 0.9.5: one fix, to the version that Fix first suggests for npm packages. The findings, their severities, the verdicts and what fails a run are the same.

Fixed:

- **Fix first no longer suggests an npm version that npm marks as deprecated.** For lodash 4.17.20 it gave `npm install lodash@4.18.0`, the lowest version that fixes its four advisories, which npm calls a "Bad release". It now gives 4.18.1 and says why: "npm marks 4.18.0 as deprecated". The same goes for yarn, pnpm and bun, and for copied and CDN libraries. It takes the next version of the same major version that is not deprecated; when there is none, the suggestion stays and the row says so.

New request: the names of the vulnerable npm packages and the suggested versions go to `registry.npmjs.org`. `--skip npm_audit` turns it off, together with `npm audit`. Without an answer the suggestions are as before, and a note says so.

Run time: one small request for each vulnerable npm package, a few at a time, cached for a day: about 0.2 seconds for four packages.

Upgrade: `gem update exposure_audit`; `~> 0.9.0` in the Gemfile takes it with `bundle update exposure_audit`. GitHub Action: `vikashagarwal/exposure_audit@v0.9.5`.


