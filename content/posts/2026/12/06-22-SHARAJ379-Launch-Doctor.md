---
title: Launch Doctor
date: 2026-12-06 22:44:29 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.7
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is an AI-powered tool that automates a pre-launch checkup for web apps, providing A-F grades on security basics and launch readiness. It identifies common problems such as leaked API keys, database access issues, payment vulnerabilities, and non-compliant legal pages. The action checks various aspects of the app's setup without requiring the app to be running or signed in. Users can generate fixes directly from the output for AI tools like Claude Code, Cursor, Lovable, Bolt, and Windsurf, reducing manual effort in addressing issues after launch.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.7**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is an AI-powered tool that automates a pre-launch checkup for web apps, providing A-F grades on security basics and launch readiness. It identifies common problems such as leaked API keys, database access issues, payment vulnerabilities, and non-compliant legal pages. The action checks various aspects of the app's setup without requiring the app to be running or signed in. Users can generate fixes directly from the output for AI tools like Claude Code, Cursor, Lovable, Bolt, and Windsurf, reducing manual effort in addressing issues after launch.

## What's Changed


A trust release, from an outside-style review in December 2026 that tried the tool on real apps and found it overclaimed. It pins what it runs, says what its grade does not cover, fixes the five cases the review proved wrong, and publishes measured accuracy on 12 hand-labelled apps ([docs/accuracy.md](docs/accuracy.md)).

### Changed

- **Exact versions, never a range.** The hooks (`init --hooks`), the `init` CI workflow, the `init --monitor` workflow and the `init --mcp` setup now run `launch-doctor@0.4.7`, not `launch-doctor@^0.4.0`. A hook runs on every AI edit and every commit, so a range ran whatever was published to npm next. `init --hooks --upgrade` moves hooks from older releases (ranges or exact versions) to the running version and prints the lines it changed. Existing hooks keep working until you upgrade them.
- **Every GitHub Action is pinned by commit SHA** (with its tag in a comment) in the workflows, `action.yml`, the generated workflows and the `docs/ci.md` examples. A test fails on any action ref that isn't a SHA.
- **"Security" is now "Security basics"** in the terminal report, `report.md`, the job summary, the PR comment and the MCP scan result. It covers keys, database rules, access patterns, payments and AI costs, never injection, XSS or dependencies. When it is A or B, one line says so and points to `npx launch-doctor --report`, whose `report.md` now has a "What it cannot see" section. The job summary and PR comment show both grades. `--json` (`grades.security`) and the grading are unchanged.
- **Secret-looking public variables** (`VITE_`, `NEXT_PUBLIC_`, ...) are judged by what the project proves:
  - a real-looking value in an env file is still critical and leaked, with the rotate link;
  - code that reads one is still critical, but reported at that code, and says it *will* be public once set, without claiming a leak;
  - a name that only appears in a template with an empty or placeholder value, and that no code reads, is a warning.
  On bolt.diy the five criticals moved from `.env.example` to the browser code that reads each token.
- The README starts with what Launch Doctor checks and what it does not check, before the quick start.

### Fixed

- A private key written on one line in a string with escaped `\r\n` (as in OWASP Juice Shop's `lib/insecurity.ts`) is found. Juice Shop goes from Security B to F.
- Supabase policies written `using (auth.role() = 'authenticated')` (or with `(select auth.role())`) get the same signed-in read and write warnings as `to authenticated using (true)`.
- A `for select using (true)` policy no longer leaves its table in "Row Level Security is on for all tables". It is judged by the table's name, like a public bucket: on a personal-sounding table (orders, messages, profiles and similar) it is a warning (new rule `supabase-public-read-policy`); on other tables it stays a reminder.
- The Stripe webhook fix prompt for a Deno file or Supabase Edge Function follows Supabase's official example: `await req.text()`, `Stripe.createSubtleCryptoProvider()`, `await constructEventAsync(...)` and `Deno.env.get`, plus `--no-verify-jwt`. The synchronous `constructEvent` it suggested throws on Deno.

### Added

- `scripts/ground-truth/` (labels for 12 corpus apps), `scripts/accuracy.mjs` (`npm run accuracy`, with `--check`) and [docs/accuracy.md](docs/accuracy.md):
  - 91% of judged findings were real (88% in the security categories);
  - 7 false alarms and 5 unsure;
  - recall is known only against the problems the labeller found;
  - the real problems it doesn't look for are listed.
- CONTRIBUTING.md: a release checklist. The npm trusted publisher must be configured, and a release is only done when `npm view launch-doctor@<version> dist.attestations` shows provenance. 0.4.4 and 0.4.6 were published by hand because the Release workflow failed with `ENEEDAUTH`, so they have no provenance, and 0.4.5 was never published.


