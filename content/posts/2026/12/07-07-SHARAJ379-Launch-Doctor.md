---
title: Launch Doctor
date: 2026-12-07 07:06:48 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.8
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is a pre-launch checkup tool for AI-driven applications. It identifies potential issues such as leaked API keys, database rules vulnerabilities, access patterns, payment risks, AI costs, and launch readiness problems. The action provides clear explanations and fix prompts, automating the process of identifying and addressing these issues before an app goes live.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.8**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is a pre-launch checkup tool for AI-driven applications. It identifies potential issues such as leaked API keys, database rules vulnerabilities, access patterns, payment risks, AI costs, and launch readiness problems. The action provides clear explanations and fix prompts, automating the process of identifying and addressing these issues before an app goes live.

## What's Changed


From a pedantic review of 0.4.7 (every CLI flag, MCP tool, rule and workflow) and from the false alarms measured in [docs/accuracy.md](docs/accuracy.md).

The main rule: Launch Doctor never shows a grade, "Ready" or "all good" when nothing was checked, or when problems are only hidden. What is fixed and what is left is in [docs/audits/2026-12-deep-review-follow-ups.md](docs/audits/2026-12-deep-review-follow-ups.md).

### Fixed

- **Problems hidden by the baseline** no longer read as "Ready". The headline says `NOT READY TO LAUNCH: 7 critical problems are in your baseline`, and a grade row below A says how many findings are in the baseline instead of "all good".
- **A run that checks nothing is refused:**
  - `--only` / `--skip` that leave no category exit 2;
  - MCP `scan_project` with `only: []`, or an `only` that `skip` empties, is a tool error;
  - `runDoctor` with options like that throws.
- **Partial scans** (`--changed`, `--staged`, MCP `rescan`) show no project grade. Their verdict says only some files were checked, and the full report prints "Changed files" instead of "Overall grade". MCP `rescan` with nothing changed says "Nothing changed since the last scan" and returns the last full result.
- **`runDoctor` on a missing folder** throws "Folder not found" instead of returning an empty report graded A.
- **`prompt <n>`** counts each finding once when a baseline exists (it said "only 44 fix prompts" for 22 findings).
- **URL scan:**
  - with `--no-db`, the database check is shown as skipped, not graded A and listed as passed;
  - a page or script cut at the 3 MB limit is named, and the "No API keys found" pass says it covers only the part that was read (new checklist item `live-partly-read`).
- **The release workflow** publishes to npm before it creates the GitHub release and moves `v0`, so a failed publish leaves no release behind.
- **`sqlite-on-serverless`** only fires with a sign of serverless hosting (`vercel.json`, `netlify.toml`, `serverless.yml`, `wrangler.toml`, `amplify.yml` or an adapter package), not on every Next.js app.
- **Six of the 7 false alarms in docs/accuracy.md:**
  - `jwt-not-verified` on a token the server stored itself;
  - `hardcoded-localhost` on a URL being replaced or compared, or an overridden default value, and Angular's development `environment.ts`;
  - `no-description` set through a variable or the shorthand;
  - Stripe's published sample keys reported as `stripe-test-key`;
  - `og:image` in server templates (Pug, EJS, Handlebars and others, which are now read).

  The seventh was a wrong label.
- **Smaller fixes:**
  - a file given as the folder says it is a file;
  - `--sarif -` and `--out -` are refused instead of creating a file named `-`;
  - options that change nothing say so, and `--no-baseline` with `--update-baseline` is refused;
  - `fix_plan` past its last task says so;
  - ids are described as 8 hexadecimal characters;
  - the hook names the rule as a rule;
  - the Action's `comment` input accepts true/false in any case and rejects anything else.

### Added

- Tests for each case above (each fails on 0.4.7), and a positive and a negative test for each of the 27 rules that had no test.

### Changed

- [docs/accuracy.md](docs/accuracy.md) was re-run: on the same 12 apps, 67 real findings, 0 false alarms and 6 unsure (0.4.7: 67, 7 and 5). The page says this number is tuned to that sample, and that 91% (0.4.7) is the honest estimate for apps it hasn't seen until a fresh sample is labelled. It also records two corrected labels.
- `docs/ci.md` recommends a fixed version or a commit SHA for the GitHub Action instead of the moving `v0`.
- Version strings in the docs moved to 0.4.8.
- 0.4.7 was not on npm when this was written; if it is still unpublished, its changes ship in this release.


