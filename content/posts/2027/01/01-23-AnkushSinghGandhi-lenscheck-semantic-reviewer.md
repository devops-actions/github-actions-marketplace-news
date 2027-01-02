---
title: "Lenscheck Semantic Reviewer"
date: 2027-01-01 23:29:01 +00:00
tags:
  - "AnkushSinghGandhi"
  - GitHub Actions
draft: false
repo: "https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer"
marketplace: "https://github.com/marketplace/actions/lenscheck-semantic-reviewer"
version: "v5.8.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Lenscheck is a semantic reviewer tool that analyzes pull requests on web backends, identifying changes in endpoints, login checks, tables, and outside calls. It helps reviewers identify potential issues such as new public endpoints, write operations without login, personal data exposure, weakening safety checks, and violations of team rules."
---


Version updated for **https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer** to version **v5.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lenscheck-semantic-reviewer) to find the latest changes.

## Action Summary

Lenscheck is a semantic reviewer tool that analyzes pull requests on web backends, identifying changes in endpoints, login checks, tables, and outside calls. It helps reviewers identify potential issues such as new public endpoints, write operations without login, personal data exposure, weakening safety checks, and violations of team rules.

## What's Changed

Measured against 5.7.0 on the 28 public evaluation repos (8,131 endpoints): no endpoint, login result or Critical
or High finding changed. 78 facts were added (outside calls and tables, listed below), and 9 `<instance>` reads on
taiga-back now name their table.

### Added

- **A desktop workspace for your own repos.** Open **Lenscheck** from the applications menu or run
  `lenscheck serve --desktop`:
  - An Overview of several local repos.
  - Review changes, Findings, Repo map, Trace flow, Architecture and Repository rules.
  - Saved APIs, with their history, watched changes and a side-by-side compare.
  - Saved traces, notes, scan activity, search across evidence, and repository collections.
  - An optional AI assistant, off by default.

  Everything stays on your computer ([#136], [#137], [#140], [#141], [#143], [#147]).
- **Review your uncommitted work**: Review changes compares a base with the files on disk, before you commit ([#144]).
- **`ignore_paths` in `.lenscheck/config.json`** skips files Python cannot parse, such as old copies or Python 2 files,
  which otherwise mark every scan incomplete. It is never silent:
  - A scan lists the skipped files.
  - An endpoint whose code is in a skipped file says so, and its login stays unknown.
  - A PR that changes a skipped file gets a "Partial review" verdict.

  A PR is checked with its base branch's config, so it cannot skip its own files. In the desktop app, an incomplete
  scan offers "Skip these files" ([#147]).
- **Mode in the desktop Preferences**: strict, balanced or quiet for every local scan and review. A connected team
  policy still decides for the repos it names ([#147]).
- **Incremental analysis (Beta, off by default)**: a repeat local map can reuse endpoints whose files did not change.
  Turn it on in Preferences. Findings, reviews and branch scans still run in full ([#147]).
- **`lenscheck review --evidence FILE`** writes a small, versioned record of what a review analyzed:
  - the revisions and engine
  - the mode and config digests
  - the unread and skipped files
  - the verdict counts

  The Action uploads it with the other review files. The schema and examples ship in `lenscheck/contracts/` ([#153]).
- **More outside calls are found**:
  - Kafka producers, with the topic as the destination ([#86], thanks @Square-4).
  - Slack SDK clients, and a call on a client built in the same expression, such as
    `boto3.client("s3").get_object()` ([#90], thanks @guirbmuller).
  - Twilio REST resources ([#91], thanks @guirbmuller).
  - HTTP clients typed as `Optional[...]`, `Union[...]` or `X | None` ([#89], thanks @guirbmuller).

  On the public evaluation repos this adds outside calls to 9 endpoints (sentry 1, zulip 8). The other libraries are
  not used that way there.
- **Tables loaded with `apps.get_model("app", "Model")`** are read like a direct import ([#92], thanks @yogesh2902).
  On taiga-back, 52 endpoints gain 69 table facts, with no severity change.
- **`lenscheck flow --max-readers N`**: a flow skips a table read by more than N endpoints, unless `--follow` names
  it ([#88], thanks @adarshdesigner-in).
- Security rules are tagged with their OWASP Top 10:2025 category ([#98]).
- A GitLab CI recipe in SETUP.md ([#106], thanks @himanshu748).
- The dashboard pages through rule findings with more than 200 routes ([#115], thanks @wenayy).
- The PR feed can filter checks that did not run ([#149]).

### Changed

- **Faster scans**: each file is read and parsed once per run. A full map takes 12.6 → 9.6 s on netbox, 5.7 → 3.9 s
  on saleor and 22.5 → 20.3 s on zulip. Results are identical ([#146]).
- A new outside call on a changed endpoint whose route mentions `invoice` or `coupon` ranks 🟠, like payment and
  order ([#84], thanks @namanraii).
- The landing page and dashboard have a new look ([#125]), and the README demo has a dark version ([#129]). The
  dashboard respects `prefers-reduced-motion` ([#87], thanks @adarshdesigner-in).
- The digest counts a repo as live when any workflow uses the Action ([#135], thanks @A2-37).
- The Action docs say `inline` is off by default and list `upload_sarif` ([#154]).
- The website leads with the desktop app and says plainly what is free (the engine, desktop app, Action and team
  dashboard) and what Lenscheck Org, a paid service for organisations in early pilot, adds.

### Fixed

- `lenscheck review --out` crashed on Windows, where files defaulted to cp1252; `lenscheck invariants` could fail the
  same way. Both now read and write UTF-8 ([#139], thanks @Loki-27).
- The digest counted a repo it could not read as "not adopted". It now says how many it could not read ([#135]).
- The PR feed showed a skipped or neutral Lenscheck check as passed ([#134], thanks @adarshdesigner-in).
- A dashboard job that finished late could replace a newer result ([#127], thanks @Primaverah).
- A multi-table endpoint's tables came out in a different order in each process ([#145]).

### Maintenance

- User docs moved to `guides/`, `demo/` was removed, and packaging files moved ([#108]).
- New PRs get a welcome comment ([#107]).
- A flaky cache test is isolated ([#109]).
- Images are smaller ([#94]).
- Two code scanning alerts are closed ([#148]).

[#84]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/84
[#86]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/86
[#87]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/87
[#88]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/88
[#89]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/89
[#90]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/90
[#91]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/91
[#92]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/92
[#94]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/94
[#98]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/98
[#106]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/106
[#107]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/107
[#108]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/108
[#109]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/109
[#115]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/115
[#125]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/125
[#127]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/127
[#129]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/129
[#134]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/134
[#135]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/135
[#136]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/136
[#137]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/137
[#139]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/139
[#140]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/140
[#141]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/141
[#143]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/143
[#144]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/144
[#145]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/145
[#146]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/146
[#147]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/147
[#148]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/148
[#149]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/149
[#153]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/153
[#154]: https://github.com/AnkushSinghGandhi/lenscheck-semantic-reviewer/pull/154

