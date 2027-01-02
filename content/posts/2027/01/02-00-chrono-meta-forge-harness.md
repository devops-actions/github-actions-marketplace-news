---
title: "fh-gate — typed AI code-review verdict"
date: 2027-01-02 00:13:24 +00:00
tags:
  - "chrono-meta"
  - GitHub Actions
draft: false
repo: "https://github.com/chrono-meta/forge-harness"
marketplace: "https://github.com/marketplace/actions/fh-gate-typed-ai-code-review-verdict"
version: "v3.51.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**Summary:** The `forge-harness` GitHub Action helps developers build and verify harnesses and skills for Claude Code projects. It includes a gate before merge to check changes against rules and gates, memory that carries over sessions, and a tool to diagnose and accelerate project development based on approved items. The action is designed to help teams avoid repeating themselves by automating the setup of coding environments and ensuring code quality through typed checks."
---


Version updated for **https://github.com/chrono-meta/forge-harness** to version **v3.51.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fh-gate-typed-ai-code-review-verdict) to find the latest changes.

## Action Summary

**Summary:** The `forge-harness` GitHub Action helps developers build and verify harnesses and skills for Claude Code projects. It includes a gate before merge to check changes against rules and gates, memory that carries over sessions, and a tool to diagnose and accelerate project development based on approved items. The action is designed to help teams avoid repeating themselves by automating the setup of coding environments and ensuring code quality through typed checks.

## What's Changed


Minor by the version policy: what a newly built harness does changes. No gate refuses or asks more than in 3.50.0. A harness built from the shipped template to *make* something no longer weighs an overall verdict, and its everyday work no longer opens its worked examples. Also: `harness-doctor` counts characters and says `UNMEASURED` for what it could not read, and several scripts take their background child with them when they are stopped. Items marked «not in the npm package» come from the marketplace or a repository checkout.

**Upgrading from 3.50.0.** Most users need to do nothing. Check these cases:
- How to update: `claude plugin update fh-meta@forge-harness` for the plugin, `git pull` in a clone, or install the npm package again. The template `templates/harness_birth_core.md` comes with a clone or the npm package, not with the plugin.
- Harnesses you already built do not change. Only a harness built after the update follows the new template.
- A new harness that makes something (a table, a draft, a summary) no longer gives its output one overall word such as «send» or «fill-then-send». Its reply names what is still open instead. A script that reads that word will not find it in a newly built harness.
- `harness-doctor`'s size numbers were bytes and are now characters. For text that is not English they are smaller, so do not compare them with an earlier report. The limits (40k and 80k) did not move, so a harness can drop a tier without having changed. The size block now needs `python3`; without it each file is reported as `UNMEASURED`.
- `cart-ocr pdf` now stops with exit code 2, before writing anything, when a file it is about to write is a symbolic link. Use an empty output folder. (Not in the npm package.)

### Changed
- `templates/harness_birth_core.md`: how a new harness works once it is built.
  - A job that makes something has no overall verdict to choose and no severity to weigh. It checks the result once, and the reply names what is still open. A job that reviews keeps its rules. A job that does both follows the review rules for the judging and the making rules for the draft; what waits for a verdict gets only a short mark in the draft. If the result should not be sent before a point is settled, the reply itself says so. `calibration/verdict_log.md` is kept only for reviews. This replaces the one-word verdict for drafts that came with 3.50.0 (#1249).
  - Everyday work does not open the worked examples. They are for the check after the build, for an edit that changes how a value is decided, and for a new kind of input.
  - Every choice written into a harness has a default. Two things never fall to a default: a step that cannot be undone, and a missing or disputed value.
  - A list of reasons to reject does not by itself settle that the rest is accepted, so an «accept» example that the builder made up stays unconfirmed until the person confirms it.
  - Measured on one local model (Qwen 3.8): 24 runs, criteria sealed before the start, on six made-up monthly jobs that earlier versions of this text had already been tuned on, so this is not an unseen test. Machine time for three monthly jobs fell from 699 to 416 seconds (40% less), with no more corrections and answers by the person (1.58 before, 1.50 after, per run). The build itself was not faster. Only making jobs were measured, later review edits to the text were not timed again, and the trial does not say which of the changes saved the time. (#1344)
- `templates/harness_birth_core.md`: six small holes closed. «Make it look like this file» counts as naming the form. An example for a making job is the raw material, not a finished result. When the person changes a standing criterion, the expected answer is set anew. A kept copy never overwrites an earlier copy, and if no copy can be made the file is left as it is. A value that a source disputes is marked. The checklist no longer lets the `UNCALIBRATED` line stand in for the first run. Looked at in two blind builds; not compared with the old text. (#1345)
- The npm package no longer carries this repository's own dispatch log (`knowledge/shared/learnings/subagent_invocations_log.yaml`). The steps that use it expect a log you keep yourself. (#1337)

### Fixed
- `harness-doctor`, size of the always-loaded text: it counted bytes and called them characters, so a Korean harness looked up to three times its size. A file that cannot be read as UTF-8 is now named, and the block no longer says «footprint ok» then. (#1340)
- `harness-doctor`, hooks and skill use: on today's `settings.json` shape the hook block counted events instead of hooks and hid its own crash, and a file it could not parse became «no hooks configured». It now lists the hooks or prints `UNMEASURED`. It reads `.claude/settings.json` only, not `settings.local.json` or a plugin's hooks, and it no longer imports a Python file from the project it looks at. The skill-activity block now looks at every `plugins/*/skills` folder under the place you run it and matches whole names, so `/qp-run` is no longer counted as `/qp`. (#1338)
- `AGENTS.md` and `.claude/registry/agent_cards.json` list all 14 agents. The six `*-lens` agents of `persona-cast` were missing, which read as «no tool restriction». A lane now compares the lists with the agent files. (#1338)
- The `finding_*` scripts you run by hand no longer import a Python file from the folder you are in. 3.50.0 fixed this for the hooks and named these as left. Other scripts you run by hand are still unchanged. (#1338)
- Stopping a script no longer leaves its work running: `sidecar_wait.sh` passes the stop on to the command it wraps (usually a paid model call), `stale_clone_guard.sh` to its `git fetch`, and `retro_age_check.sh` and `post_squash_verify.sh` remove their temp files and worktree. In a checkout, `selfdev_loop.sh` does the same for its unattended builder and `frontier_digest_daily.sh` for its model run (not in the npm package). Not covered: a command that ignores the stop, a KILL, an INT that a background launch already ignores, processes more than one layer down, and the `--rerun` command of `post_squash_verify.sh`. (#1342)
- `scripts/selfcheck.sh` no longer fails because of the calendar. The fixtures of `test_consent_registry.sh` held a grant that ended on 2026-12-31, so from 2027-01-01 the check is red in an installed copy of 3.50.0 and earlier, although nothing is broken. They are now dated from the day of the run. (#1346)
- The session-start load (`fh_session_load.sh`) leaves no temp folder and no second load behind when it is stopped right after it starts. (#1336, #1341)
- `cart-ocr pdf` no longer writes through a symbolic link in its output folder. A link put there by another program while the pages are being read is still followed. Not in the npm package. (#1337)

Hub-internal, nothing in the npm package changes for users (release ledger, a measurement record): #1339, #1343.


— CHANGELOG: plugins/fh-meta/CHANGELOG.md · npm: @chrono-meta/fh-gate@3.51.0

