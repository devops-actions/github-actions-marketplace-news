---
title: review-pantheon gate
date: 2027-01-01 18:23:35 +00:00
tags:
  - G-Schumacher44
  - GitHub Actions
draft: false
repo: https://github.com/G-Schumacher44/review-pantheon
marketplace: https://github.com/marketplace/actions/review-pantheon-gate
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action uses AI to automate code review by checking both whether a pull request's changes are correct and if the PR description accurately reflects what is being implemented. It separates these tasks into independent agents (Artemis, Apollo) and uses a spec file (like `DESIGN.md`) as a contract for the PR description. The action is designed to be used in teams where a written specification is the contract for development changes, providing an additional layer of verification beyond manual review.
---


Version updated for **https://github.com/G-Schumacher44/review-pantheon** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/review-pantheon-gate) to find the latest changes.

## Action Summary

This GitHub Action uses AI to automate code review by checking both whether a pull request's changes are correct and if the PR description accurately reflects what is being implemented. It separates these tasks into independent agents (Artemis, Apollo) and uses a spec file (like `DESIGN.md`) as a contract for the PR description. The action is designed to be used in teams where a written specification is the contract for development changes, providing an additional layer of verification beyond manual review.

## What's Changed

Reviewers now work through four read-only tools that this project provides. The CLI and the GitHub Action run the same code. Upgrade both.

## What you need to do

- **`uses: ...@v1`:** add `edited` to the `types` under `pull_request` in your workflow, as in the [example](https://github.com/G-Schumacher44/review-pantheon/blob/v0.6.0/examples/review-gate.yml). The checkout step needs `fetch-depth: 0`, as it does there. A self-hosted runner has to be able to reach `registry.npmjs.org`.
- **`uses:` with a fixed commit:** move it to this release's commit, and add `edited` as above. If `install.sh` made the workflow, first delete the files in `.github/review-agents/` that you never edited. Then make a fresh clone of this repo and run its `install.sh` again. Afterwards, the workflow's header should say `v0.6.0`. The `install.sh` in this release's download still sets up 0.5.3 of the Action.
- **CLI:** `pipx upgrade review-pantheon`, or `brew update && brew upgrade review-pantheon`.
- **You used `install.sh --claude`, `--cursor`, `--codex` or `--gemini`:** upgrade the CLI, make a fresh clone of this repo, and run its `install.sh` again with the same flags.

## What changes

In the CLI and the Action:

- An approval is yellow when the reviewer wasn't given all the text of the change, and the result says which files. [SECURITY.md](https://github.com/G-Schumacher44/review-pantheon/blob/v0.6.0/SECURITY.md) says what that leaves out.
- A change that adds or edits a program, an archive, or a file over 10 MB is yellow at best. Yellow doesn't fail the check.
- A verdict has to be a message of its own, after every answer the reviewer asked for. Any other is UNVERIFIED, and you can run the review again.
- A review stops, with the reason, if git can't tell where the change started. Merging the base branch into yours, or a full clone, settles it.
- Apollo also reviews a change to Markdown files alone if it touches a spec, the house rules, a persona or a file that instructs an agent, such as `CLAUDE.md`.
- Each reviewer gets 30 minutes. `REVIEW_GATE_TIMEOUT` changes that.

In the Action:

- It runs again when the title, description or base branch of a pull request is edited, once `edited` is in your workflow. Each review gets a comment of its own.
- The comment names the base branch. That branch is read from the checkout. If every commit is on it already, the action stops and says so, and the check fails.
- Each agent's line in the comment now starts with `Summary:`. Change any script that reads those lines.
- `execution` and `github_token` do nothing any more. Workflows that set them still run, and you can remove the lines.
- `mode` has to be `gate` or `counsel`, in lower case.
- Pull requests that a bot opens are reviewed too, and use your plan or your API credit like any other. Dependabot's still can't be.

In the CLI:

- `pantheon gate --branch` and `pantheon counsel --branch` are the commands. Without a branch name they use the remote's default branch. If your clone doesn't know it, they ask you to name one.
- `--pr` is gone. Fetch the pull request and name its commit with the new `--commit`, which checks nothing out. [docs/CLI.md](https://github.com/G-Schumacher44/review-pantheon/blob/v0.6.0/docs/CLI.md#what-gets-reviewed) has the command. Or let the Action review it.
- `--execution trusted` is gone, and so are the `codex`, `gemini` and `cursor` providers.
- `pantheon-git-readonly` is gone.
- It keeps no record of earlier reviews, so every run reviews the whole change. It no longer needs `gh`.
- The README had promised to keep CLI flags and `gate.conf` keys within `v1`. This release breaks that, and the promise now covers the action's inputs only.
- Every `gate.conf` key is read from the base branch, `model` too.

More detail is under [Upgrading to 0.6.0](https://github.com/G-Schumacher44/review-pantheon/blob/v0.6.0/docs/SETUP.md#upgrading-to-060).

## What it still can't do

A reviewer can be wrong, and text in a change can try to persuade it. Treat green as a second opinion. [SECURITY.md](https://github.com/G-Schumacher44/review-pantheon/blob/v0.6.0/SECURITY.md) has the full list.


## What's Changed
* chore: re-pin Way A to v0.5.3 by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/125
* fix: run a stricter public-text check beside the current one by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/126
* feat: give reviewers only four read-only tools of our own (0.6.0) by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/127
* test: run the huge search on macOS too by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/128
* release: promote v0.6.0 to main by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/129
* Add --commit, and review again when a pull request is edited by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/130
* Say which branch names the pull request command takes by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/132
* release: promote dev to main for v0.6.0 by @G-Schumacher44 in https://github.com/G-Schumacher44/review-pantheon/pull/131


**Full Changelog**: https://github.com/G-Schumacher44/review-pantheon/compare/v0.5.3...v0.6.0
