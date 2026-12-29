---
title: BugTrail investigate
date: 2026-12-29 17:12:45 +00:00
tags:
  - GetBugTrail
  - GitHub Actions
draft: false
repo: https://github.com/GetBugTrail/BugTrail
marketplace: https://github.com/marketplace/actions/bugtrail-investigate
version: v1.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  BugTrail is a tool that uses AI to analyze stack traces from production crashes and identify the root cause by comparing the changes made in recent commits to the code in your repository. It helps developers understand which code changes introduced errors by building an evidence graph of the stack trace, connecting it to recent commits, and ranking potential causes based on blame analysis.
---


Version updated for **https://github.com/GetBugTrail/BugTrail** to version **v1.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bugtrail-investigate) to find the latest changes.

## Action Summary

BugTrail is a tool that uses AI to analyze stack traces from production crashes and identify the root cause by comparing the changes made in recent commits to the code in your repository. It helps developers understand which code changes introduced errors by building an evidence graph of the stack trace, connecting it to recent commits, and ranking potential causes based on blame analysis.

## What's Changed

BugTrail 1.1.2.

**What it does.** Paste a stack trace, get the commits that probably caused it, with the evidence. BugTrail reads the trace, walks your git history, ranks the suspects with deterministic rules, and prints the reason behind every score. It runs locally, needs no account, and the AI step is optional: it only writes a summary and never decides the ranking.

**v1.1.2 note.** The runtime code is unchanged from v1.1.1. This release makes the tags, the package metadata and the docs agree with the code:

- `v1` now points at this commit, so `GetBugTrail/BugTrail@v1` runs the same tree as this release. It previously pointed at a commit from before the Marketplace metadata fix.
- The package declares 1.1.2, so `bugtrail --version`, `pyproject.toml` and the tag agree. On a checkout with tags fetched the tree used to say 1.1.0 while v1.1.1 was already tagged, which failed `test_version_is_not_behind_the_newest_tag`.
- The reusable PR-risk workflow's `ref` input now defaults to `v1` instead of `main`, so a consumer installs the released tree. `docs/pr-risk.md` says the same.

**What is new since 1.0.0**

- **Measured accuracy, re-baselined and re-ranked.** 22 replayable bug reports across scikit-learn and pandas, with every miss published: https://github.com/GetBugTrail/BugTrail/blob/main/docs/accuracy.md . On traces that contain a frame from your code, the right file is in the top three 10 of 13 times (77%) and the bug-introducing commit is in the top three 5 of 13 (38%). The ranking weighs evidence that a commit touched a function the trace names above blame, which is what moved the commit number from 2 to 5; that experiment was pre-registered before it was run.
- **`bugtrail study`** replays the corpus from a pinned file so the numbers above can be re-produced rather than trusted, and a workflow guards them on every push to main.
- **`bugtrail hotspots`** ranks the files where fixes keep landing. It ships as a context view, not a claim: on our own study plain churn predicted future bug-fix files better than the composite score, and the docs say so.
- **`bugtrail impacted`** selects the test files a change touches by import reachability, so you know what to run first. Measured recall 0.981 over 53 scikit-learn commits and 0.955 over 22 of ours, with the tree state recorded next to every number.
- **`bugtrail review`** turns a pull request diff into a review checklist: the changed files that are hotspots, the tests to run first, symbols the diff removes while other code still references them, broad-except and guard changes, and changed-line coverage when a Cobertura report is supplied. A reusable workflow posts it as one comment per pull request and updates it in place on each push.
- **Bring your own key.** `bugtrail config set-key` stores a provider key in a 600 file outside the repository, masked everywhere it is printed and never written into a config, a session or a report. With no key, every command still works and the report says the AI summary was skipped.
- **A terminal layer that knows when it is being piped.** Colour and boxes only when a terminal is watching; plain, pure-ASCII output otherwise, so CI logs and `| less` stay readable.
- **Docs that match the code**: an architecture note, nine ADRs, a claims register that records the corpus and tree state behind every published number, and a pre-registration record for the ranking experiment.

**Install and try**

```
pip install "getbugtrail @ git+https://github.com/GetBugTrail/BugTrail.git"
bugtrail demo
```

`bugtrail demo` builds a four-commit repository, plants a real bug, and runs the real investigation on it. Free, local, no account.
