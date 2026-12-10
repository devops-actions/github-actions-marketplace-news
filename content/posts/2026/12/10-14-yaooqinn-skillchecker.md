---
title: skillchecker
date: 2026-12-10 14:40:27 +00:00
tags:
  - yaooqinn
  - GitHub Actions
draft: false
repo: https://github.com/yaooqinn/skillchecker
marketplace: https://github.com/marketplace/actions/skillchecker
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is a linter for agent skill files and context files, checking them against the Agent Skills specification and host rules. It supports linting multiple paths, formatting output in various formats, using custom configs, and evaluating skill routing predictions versus actual skill loads.
---


Version updated for **https://github.com/yaooqinn/skillchecker** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillchecker) to find the latest changes.

## Action Summary

This GitHub Action is a linter for agent skill files and context files, checking them against the Agent Skills specification and host rules. It supports linting multiple paths, formatting output in various formats, using custom configs, and evaluating skill routing predictions versus actual skill loads.

## What's Changed

## What's Changed
* Accept the judge on the hosted track; keep Gemma and other models as references (judge 4 of 5, part 4) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/116
* Publish the judge test result: track B misses the FPR bar (judge 5 of 5) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/125
* Read a chat reply with zero choices as a refusal by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/127
* Tell a refusal by HTTP status from a refusal in a reply by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/142
* Design: eval trigger for GitHub Copilot CLI (#119) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/126
* Report only the location finding where a host does not load a file by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/136
* Judge test gate: check the executable bit whatever core.fileMode says by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/128
* CI: run the judge measurement tests that need pyarrow in a bench-judge job by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/134
* Add a top-level exclude that applies to every kind by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/139
* Keep Copilot CLI text out of the captures; read it at run time by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/150
* README: publish the SARIF only after the report step finishes by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/152
* Judge measurement: check a split against the pinned data before any call by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/137
* Quote no credential a link can hold in link findings by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/133
* CI: run macOS nightly on main, not on pull requests by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/159
* Test and state what resume does with a call whose answer was not stored by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/131
* Report baseline entries that match no finding by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/129
* Let a baseline entry accept a size-limit finding only up to a size by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/160
* Render the Copilot CLI skill list; golden test against the captures by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/154
* Hash a line once for its findings; pin the baseline and glob scaling tests by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/130
* Do not walk a folder the top-level exclude leaves out whole by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/163
* Report a frontmatter key Python cannot encode or print, not a crash by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/164
* Report a per-pair confusion table in eval trigger by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/167
* Match schema patterns against non-string keys; build a schema rule's validator once by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/135
* Hash a baseline's reports from its config; report an alias entry at its line by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/162
* Regenerate the Copilot CLI captures in CI and check the rendered sections by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/165
* Reject a repository rule with a built-in id; tell keys 1 and '1' apart in fingerprints by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/161
* Begin a slow or failed Copilot CLI download again by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/170
* Read the Copilot CLI's skill-list texts at run time from the pinned CLI by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/171
* Keep the hash of a long line only; follow the line in the retention test by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/174
* Have a schema Rule build its own validator; test host and pack rule reuse by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/175
* Check multipleOf exactly where jsonschema's float division raises by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/173
* Design: fingerprints that do not reveal a short secret (#132) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/176
* Add eval trigger --host copilot by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/177
* Add a CI recipe for eval trigger --host copilot by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/180
* Release 0.8.0 by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/183


**Full Changelog**: https://github.com/yaooqinn/skillchecker/compare/v0.7.0...v0.8.0
