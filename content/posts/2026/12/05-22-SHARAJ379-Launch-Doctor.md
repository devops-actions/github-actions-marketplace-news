---
title: Launch Doctor
date: 2026-12-05 22:33:24 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is a tool designed to help developers identify potential issues in their app's code before it goes live. It automates a pre-launch checkup, providing an A-F grade and fix prompts for common problems such as leaked API keys, insecure databases, and endpoints that can expose user data. The action helps developers ensure their apps are secure and ready for production.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is a tool designed to help developers identify potential issues in their app's code before it goes live. It automates a pre-launch checkup, providing an A-F grade and fix prompts for common problems such as leaked API keys, insecure databases, and endpoints that can expose user data. The action helps developers ensure their apps are secure and ready for production.

## What's Changed


The MCP server is now a fix-workflow engine: six new tools (13 in all, the most there will be), two prompts, and reliability work on every tool. The design is in [docs/mcp-tools.md](docs/mcp-tools.md). It changes no rule, severity, finding id, ref, fingerprint or grade: the 50 apps of the corpus scan exactly as before. Nothing the tools do writes to your project. A real session in Claude Code on the demo app is recorded in [docs/audits/2026-12-mcp-real-client-check.md](docs/audits/2026-12-mcp-real-client-check.md).

### Added

- **`fix_plan`**: the findings grouped by root cause into tasks (the same key in several files is one task; Row Level Security off plus a policy on one table is one task), in the order they must be done (a leaked key is rotated before it is removed from the code; server-side checks before a browser-only check), each marked `code change` or `needs a human`, with an effort band and the finding ids. The same scan always gives the same plan.
- **`verify_fix`**: one fix checked against the whole project: `fixed`, `still_present`, `moved`, `fixed_but_new_findings` or `could_not_check`. It never says `fixed` when the rule did not look (the check was skipped or no longer applies, the file was not read, or the finding is silenced); a finding id the server never handed out is an error.
- **`grade_path`**: what holds the grade down and the fewest findings to fix for each better grade, with the resulting score, for the overall grade or the Security or Launch readiness grade. It asks `src/grade.ts` for every number and checks each answer against it; its tests compare it with every set of fixes on small reports.
- **`compare`**: new, fixed and unchanged findings since the first scan of the session, or since what the project recorded (`.launchdoctor/grades.json` for the grade and counts, `.launchdoctor-baseline.json` for the findings). It says plainly when nothing is recorded.
- **`list_findings`**: every finding a page at a time, with filters and an opaque cursor.
- **`coverage`**: which categories ran, which did not and why, the files read and left out, the limits that were hit, the network checks not made, the blind spots of the README section "What it cannot do" that apply to the project, and the checklist.
- **MCP prompts `fix-my-app` and `launch-check`.** The server instructions carry the same loop, so a client without prompt support loses only the shortcut.
- New optional fields in `--json`: `subjects` on findings (what the finding is about: a masked key, an environment variable, a table; never a secret or a hash of one), and `coverage` on the report (counts from the file walk). A scan asked for it also reports `probed` and `silenced`; no normal scan does.

### Changed

- Every MCP tool's arguments are checked by one checker driven by the tool's own JSON Schema. The messages that existed are unchanged; a missing `id` used to show a `TypeError` text and is now "Missing required argument".
- A scan pauses between categories, so the server answers other calls while one runs; `notifications/cancelled` stops a request at the next category and no answer is sent for it; calls for the same scan share one scan. The server remembers the first and latest scan of each folder and the ids it handed out, in memory only.
- The descriptions of `rescan` and `fix_plan` point to `verify_fix`, and the `initialize` instructions describe the new loop.

### Fixed

- A JSON-RPC request whose `id` was an object or `null` was answered with that `id`, which is not valid JSON-RPC; it is now "Invalid Request". Notifications no longer run tools. A closed output pipe ends the server quietly instead of crashing it, and anything a tool throws is a tool error, never an internal protocol error. Found by the new protocol fuzz test.


