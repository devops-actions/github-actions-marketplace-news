---
title: Rollcall for Agent Readiness
date: 2027-01-01 02:10:47 +00:00
tags:
  - andrewconnell
  - GitHub Actions
draft: false
repo: https://github.com/andrewconnell/agentic-rollcall
marketplace: https://github.com/marketplace/actions/rollcall-for-agent-readiness
version: v0.5.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `agentic-rollcall` checks a site's readiness for AI agents by running three scanners (isitagentready, isagentready, and afdocs) in aggregate mode or using its own scanner in own mode. It generates a JSON report, markdown scorecard, HTML page, list of failing pages, fix prompts file, and an SVG badge. The action can be used as a step in GitHub Actions jobs or via the CLI.
---


Version updated for **https://github.com/andrewconnell/agentic-rollcall** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rollcall-for-agent-readiness) to find the latest changes.

## Action Summary

The GitHub Action `agentic-rollcall` checks a site's readiness for AI agents by running three scanners (isitagentready, isagentready, and afdocs) in aggregate mode or using its own scanner in own mode. It generates a JSON report, markdown scorecard, HTML page, list of failing pages, fix prompts file, and an SVG badge. The action can be used as a step in GitHub Actions jobs or via the CLI.

## What's Changed

## [0.5.0](https://github.com/andrewconnell/agentic-rollcall/compare/v0.4.1...v0.5.0) (2026-12-31)


### Features

* add add-ons, with Ahrefs Site Audit as the first (PR [#60](https://github.com/andrewconnell/agentic-rollcall/issues/60)) ([82a596e](https://github.com/andrewconnell/agentic-rollcall/commit/82a596e757a7bcdbde439d94325145b8530d6f0a)), refs [#52](https://github.com/andrewconnell/agentic-rollcall/issues/52) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* add an own scanner mode as a preview (PR [#53](https://github.com/andrewconnell/agentic-rollcall/issues/53)) ([17899cc](https://github.com/andrewconnell/agentic-rollcall/commit/17899cc3f5cca98c1641b4029f3631fcce1a7838)), refs [#45](https://github.com/andrewconnell/agentic-rollcall/issues/45) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* add rules for listings, content age and AI crawler access (PR [#58](https://github.com/andrewconnell/agentic-rollcall/issues/58)) ([8ebbd31](https://github.com/andrewconnell/agentic-rollcall/commit/8ebbd3174262ef25977474bffa53e968230bbe11)), refs [#50](https://github.com/andrewconnell/agentic-rollcall/issues/50) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* check the agent payment rules natively (PR [#56](https://github.com/andrewconnell/agentic-rollcall/issues/56)) ([741b534](https://github.com/andrewconnell/agentic-rollcall/commit/741b534037dc98ace911848bc008e3bdf7f15f26)), refs [#49](https://github.com/andrewconnell/agentic-rollcall/issues/49) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* check the app profile natively (PR [#57](https://github.com/andrewconnell/agentic-rollcall/issues/57)) ([d8b4ff2](https://github.com/andrewconnell/agentic-rollcall/commit/d8b4ff2b2c70ab45176a33ade818ee0a871c7954)), refs [#48](https://github.com/andrewconnell/agentic-rollcall/issues/48) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* check the content profile's rules natively (PR [#54](https://github.com/andrewconnell/agentic-rollcall/issues/54)) ([df281af](https://github.com/andrewconnell/agentic-rollcall/commit/df281af762f3ca87d4d0505fa9239b89b83a8a4c)), refs [#46](https://github.com/andrewconnell/agentic-rollcall/issues/46) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* check the docs profile's rules natively (PR [#55](https://github.com/andrewconnell/agentic-rollcall/issues/55)) ([ba059ef](https://github.com/andrewconnell/agentic-rollcall/commit/ba059efda1e3e226d2b7641f710d50095995e514)), refs [#47](https://github.com/andrewconnell/agentic-rollcall/issues/47) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* write a fix prompt for each failing rule and job (PR [#59](https://github.com/andrewconnell/agentic-rollcall/issues/59)) ([36d93ff](https://github.com/andrewconnell/agentic-rollcall/commit/36d93ff0c31faa7b17e58d154bb6b79913957d1a)), refs [#51](https://github.com/andrewconnell/agentic-rollcall/issues/51) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)


### Bug Fixes

* map one more Ahrefs issue and name the project id in its 403 hint (PR [#66](https://github.com/andrewconnell/agentic-rollcall/issues/66)) ([d38687e](https://github.com/andrewconnell/agentic-rollcall/commit/d38687e854e9bb329114cf530d142e0083bcc386)), refs [#52](https://github.com/andrewconnell/agentic-rollcall/issues/52) [#44](https://github.com/andrewconnell/agentic-rollcall/issues/44)
* read sloppy HTML as browsers do (parser 9) (PR [#67](https://github.com/andrewconnell/agentic-rollcall/issues/67)) ([8d34a63](https://github.com/andrewconnell/agentic-rollcall/commit/8d34a634abb12c6d1325849467cfa5400f8ab5f6)), refs [#64](https://github.com/andrewconnell/agentic-rollcall/issues/64) [#65](https://github.com/andrewconnell/agentic-rollcall/issues/65)
