---
title: Launch Doctor
date: 2026-12-10 14:52:16 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.13
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is an automated tool that performs a comprehensive security check on apps built with AI coding tools, providing actionable insights to fix common issues such as leaked keys and unverified payment messages. It provides a plain English explanation of each problem and offers prompt templates for fixing them. The action supports offline checks by default but can also gather online information to ensure more comprehensive vulnerability assessments.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.13**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is an automated tool that performs a comprehensive security check on apps built with AI coding tools, providing actionable insights to fix common issues such as leaked keys and unverified payment messages. It provides a plain English explanation of each problem and offers prompt templates for fixing them. The action supports offline checks by default but can also gather online information to ensure more comprehensive vulnerability assessments.

## What's Changed


A release about dependencies and a gap in webhook detection. Nothing changes unless you ask for it (`--online`), except the points under Fixed. `--json` field names are unchanged.

### If you used 0.4.12

- **`--online` is new and opt-in.** It sends package names and versions, and nothing else, to OSV.dev and the npm registry. Without it, nothing changes: a scan still makes no request except the email DNS lookups.
- **The short report says "warnings" where it said "polish items".** A script that reads the text of the report should look for the new word. `--json` is the same.
- **If you installed hooks, run `npx launch-doctor@0.4.13 init --hooks --upgrade`.** Hooks you already have keep the old version until you do.

### Added

- **Ready for the official MCP Registry:** `package.json` has `mcpName` (`io.github.SHARAJ379/launch-doctor`) and the repository has a `server.json`. A test fails if their names or versions differ, and the release checklist now includes bumping `server.json`. New keywords: `mcp`, `mcp-server`.
- **`--online`: an opt-in dependency check.** It looks up the npm packages your code imports (versions from `package-lock.json`, or the lowest version `package.json` allows) in OSV.dev and reports known vulnerabilities with the fixed version and a fix prompt (`dependency-vulnerable`, a warning; critical only for a package OSV lists as malware), and flags unscoped dependencies that do not exist on npm, which AI tools sometimes invent (`dependency-not-on-npm`). Only package names and versions are sent (to `api.osv.dev` and `registry.npmjs.org`); nothing else. It is off by default, and the MCP server, hooks, `--demo`, `--changed` and `--staged` never use it. If the network fails, the report says the dependency check was not done and gives no grade or pass for it. It adds a `Dependencies` category to Security basics only when you run it. `pnpm-lock.yaml`, `yarn.lock` and Python packages are not read.

### Fixed

- **Listing every user is not flagged inside an `examples/` folder** (`api-list-no-auth`), like the samples rule for secrets.
- **One title per finding.** `LAUNCH_FIXES.md` used a longer title than the short report for the same finding ("Stripe live secret key is written directly in your code" against "Anyone can use your Stripe account..."). It now uses the short report's. The verbose report and `--json` keep theirs.
- **The short report says "warnings", not "polish items"** (text only; `--json` is unchanged), and the "Also" line shows one warnings count.
- **`--demo` ends with "This was a built-in sample app, not your project."**
- **docs/limits.md names a known gap:** a `/webhook` route whose own file never mentions Stripe is not flagged.
- **A Stripe webhook that names no Stripe event is no longer missed.** A handler such as `app.post('/webhook', ...)` that does `const event = req.body` and never calls `constructEvent` was reported as "No Stripe webhook found" and passed. Now a route whose path says webhook (Express, Fastify, Hono, a router mounted at `/webhook`, or `app/api/**/webhook/route.ts`), in a file that uses Stripe and reads the request body with no signature check, is critical like any other unverified Stripe webhook. A webhook for another service in the same app is left alone, and when a webhook-looking route exists the "no webhook" warning no longer claims there is none.


