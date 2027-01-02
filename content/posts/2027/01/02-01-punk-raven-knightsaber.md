---
title: "knightsaber-ai"
date: 2027-01-02 01:53:30 +00:00
tags:
  - "punk-raven"
  - GitHub Actions
draft: false
repo: "https://github.com/punk-raven/knightsaber"
marketplace: "https://github.com/marketplace/actions/knightsaber-ai"
version: "v0.2.2"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Knightsaber is a GitHub Action that automates code reviews by identifying potential issues such as bugs, security vulnerabilities, and missing tests. It provides line comments, one-click fixes, and summarizes changes with a score, helping teams enforce coding standards and catch errors early in the development process. The action can be run either on a local server or as a GitHub Action, offering flexibility based on team needs and resource availability."
---


Version updated for **https://github.com/punk-raven/knightsaber** to version **v0.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/knightsaber-ai) to find the latest changes.

## Action Summary

Knightsaber is a GitHub Action that automates code reviews by identifying potential issues such as bugs, security vulnerabilities, and missing tests. It provides line comments, one-click fixes, and summarizes changes with a score, helping teams enforce coding standards and catch errors early in the development process. The action can be run either on a local server or as a GitHub Action, offering flexibility based on team needs and resource availability.

## What's Changed

## Upgrade a server

Back up the database first, as [the server guide](https://github.com/punk-raven/knightsaber/blob/v0.2.2/docs/server.md#backup-and-upgrade) says. Then set `KNIGHTSABER_VERSION` in `.env` to `0.2.2`, or to `0.2.2-scanners` on a server that checks code patterns and setup files, and run `docker compose pull && docker compose up -d --wait`.

## What's Changed
* Say that the scores come from the offline benchmark of Code Review Bench by @punkadillo in https://github.com/punk-raven/knightsaber/pull/84
* Say in every release how to upgrade a server with the scanners by @punkadillo in https://github.com/punk-raven/knightsaber/pull/85
* Prepare version 0.2.2 by @punkadillo in https://github.com/punk-raven/knightsaber/pull/86


**Full Changelog**: https://github.com/punk-raven/knightsaber/compare/v0.2.1...v0.2.2
