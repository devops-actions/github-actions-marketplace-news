---
title: Launch Doctor
date: 2026-12-08 14:36:33 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.10
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is an AI coding tool that provides a pre-launch checkup by analyzing the code and configurations of apps built with AI tools. It identifies potential problems such as leaked API keys, database permissions, access patterns that could expose sensitive data, payments that can be faked, AI costs, launch readiness issues, and exposed files on live sites. The action outputs a report in plain English along with fix prompts for each issue, allowing developers to quickly address potential security flaws before launching their applications.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.10**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is an AI coding tool that provides a pre-launch checkup by analyzing the code and configurations of apps built with AI tools. It identifies potential problems such as leaked API keys, database permissions, access patterns that could expose sensitive data, payments that can be faked, AI costs, launch readiness issues, and exposed files on live sites. The action outputs a report in plain English along with fix prompts for each issue, allowing developers to quickly address potential security flaws before launching their applications.

## What's Changed


The main rule: Launch Doctor must never say "all good" about something that is open or was not checked. From a review of 0.4.9 on five apps it had not seen.

### Added

- **`open-admin-endpoint`:** a route, Server Action or Supabase Edge Function with no sign-in check that uses the service role, `auth.admin.*` or another server-secret admin client. Critical when it deletes, updates or lists; a warning when it reads one record. It is reported whether or not accounts were detected.
- **`open-email-relay`** (warning): an open handler that emails an address taken from the request. A sign-in check or a verified captcha clears it; a rate limit alone does not.
- **`hardcoded-fallback-secret`:** `process.env.X || "literal"`, `??` and `os.getenv("X", "literal")` (warning), and a literal `ADMIN_PASSWORD` or `JWT_SECRET` style value (critical). The value is never shown.
- New `--json` fields: `notChecked`, `outside`, `ungraded` and `historyCut`. Existing field names are unchanged.

### Changed

- **SQL is replayed in run order.** A later `drop table`, `drop policy`, `alter policy` or enable/disable of Row Level Security counts. `auth.uid() is not null`, `auth.role() = 'authenticated'` and `1 = 1` are treated like `true`. Row Level Security switched by SQL built at run time is reported as "can't tell". Database fix prompts ask for a new migration, never an edit to an applied one.
- **Not checked is not passed.** A category where nothing was verified has no grade and says "not checked". The line under the grade names only what ran. A `--changed` or `--staged` scan never says "all good". A folder with next to no code is not graded. Categories that were not checked no longer count as 100 in the overall score.
- **Error tracking and AI use count only from code.** A package that is only listed in `package.json` no longer counts.
- **Names from the scanned project are untrusted data.** Fix prompts, hook output, MCP results and `LAUNCH_FIXES.md` label them, and wording that reads like an instruction is withheld.
- The secrets "passed" line says what was looked for, not that no keys or passwords are hard-coded.

### Fixed

- Open routes were hidden by a helper file named `middleware.ts`, or by a middleware that skips `/api`.
- Next.js middleware no longer counts as protecting a Supabase Edge Function.
- `auth.admin.getUserById` no longer counts as a sign-in check; `validateApiKey()` and similar now do.
- A rule that lists only some of its findings now says "and N more".
- A `--history` scan that hits a limit says so in every output, and no longer reports that no removed keys were found.
- Files are written to a temporary file and renamed, so an interrupted run does not leave a half-written file.

### Grades can change

On the 50-app test set, NodeGoat's grade goes from B to F (a cookie secret written in its config). Your grade can drop for the same kinds of reason, with no change to your code.


