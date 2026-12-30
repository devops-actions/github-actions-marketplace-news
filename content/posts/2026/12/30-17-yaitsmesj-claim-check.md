---
title: claim-check verify AI-built code
date: 2026-12-30 17:21:39 +00:00
tags:
  - yaitsmesj
  - GitHub Actions
draft: false
repo: https://github.com/yaitsmesj/claim-check
marketplace: https://github.com/marketplace/actions/claim-check-verify-ai-built-code
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The claim-check action is a set of tools designed to verify AI-generated code against the request. It splits the request into small claims, tests each one with ordinary code, and provides reports on which files nobody has checked or reviewed. The action helps ensure that AI-generated code meets the requirements and addresses potential issues.
---


Version updated for **https://github.com/yaitsmesj/claim-check** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/claim-check-verify-ai-built-code) to find the latest changes.

## Action Summary

The claim-check action is a set of tools designed to verify AI-generated code against the request. It splits the request into small claims, tests each one with ordinary code, and provides reports on which files nobody has checked or reviewed. The action helps ensure that AI-generated code meets the requirements and addresses potential issues.

## What's Changed

claim-check now also shows who reviewed a change, and what nobody looked at. It is also stricter: several kinds of broken code that could pass before no longer do.

**How well does it work?** It misses many bugs, so use it next to your own tests, not instead of them:

- Of 30 real bugs from public Python projects, it noticed 12. After the fix, 4 to 6 of the 30 still got a false alarm.
- Of 40 wrong AI answers to small tasks, it noticed 23, as many as ordinary tests. It flagged 3 of 40 right answers, the tests 2. That is with the new `core/listed-results`. Without it, on 38 other tasks, it noticed 6, ordinary tests 26, and an AI that read the code 31.

[How we measured, and more](https://github.com/yaitsmesj/claim-check/blob/v0.2.0/docs/evidence.md)

**What may change for you**

- Your claims files from 0.1.0 still work, but a claim that passed by mistake can now fail or say "could not run".
- A claim about an async function or a generator says "could not run", because calling it runs nothing yet.
- Everything a claim started ends with it, also a server. A claim can't read from the keyboard.
- The GitHub action stops on a typing mistake such as `strict: yes`. Before, that quietly turned the option off.

**New**

- **Multi-model review:** a one-line note says which AI model family, or which person, reviewed which files. `claim-check reviews` starts with a number from 0 to 5 that says how widely a change was reviewed. Below it are the gaps, and who would raise the number most. More reviewers means more eyes, not a right change, and a note doesn't prove that the review happened. [How it works](https://github.com/yaitsmesj/claim-check/blob/v0.2.0/docs/review-notes.md)
- **On every pull request:** the GitHub action can show this in the summary and in one comment (`reviews: "true"`). `claim-check reviews --each` lists every change on a branch, and makes a badge.
- **Quicker to start:** `claim-check start <pack> --adapter python` (or `node`) writes the claims file and an adapter to fill in. `suggest` also reads a file, and says so when nothing fits. `run --help` explains the exit codes.
- **For AI agents:** [a guide](https://github.com/yaitsmesj/claim-check/blob/v0.2.0/docs/for-agents.md), and the skill as a Claude Code plugin: `/plugin install claim-check --marketplace yaitsmesj/claim-check`
- **For people who want to help:** our issues say who they suit, and `claim-check issues` lists the ones that suit you. When a check misses a bug, you can send in just that bug, as `missed()` in `examples.py`.
- **A new check for plain wrong answers,** `core/listed-results`: you list inputs, and the answers that the request asks for. The code must give those. It is as good as your list.
- **A new pack for web pages,** `web`. Its first check, `web/form-labels`, looks for form fields without a label.
- **A new check for sign-up,** `signin/taken-name-kept`: signing up with a name that is taken must not give away the account.
- `payments/charge-and-refund` takes `amounts`, and `cache/basic-cache` takes `keys`.

**Fixed**

- Broken code no longer passes when it changes its input in place, when it writes a secret through a logger or another program, or when an adapter has a mistake such as a wrong name.
- A run no longer leaves programs behind, and an answer is used as soon as it is there.
- `claim-check run` no longer crashes when a failing input has letters that the terminal can't show. Files saved by Windows tools can be read.
- The check of upload names tries one more way out of the folder, and `signin/own-data-only` tries an empty session.
- A failure after many steps says when earlier steps are left out.

**Thank you** to the first four people from outside who helped: [@jeremyjpj0916](https://github.com/jeremyjpj0916) ([#27](https://github.com/yaitsmesj/claim-check/pull/27)), [@SuNeK9](https://github.com/SuNeK9) ([#71](https://github.com/yaitsmesj/claim-check/pull/71)), [@Fr0styBox](https://github.com/Fr0styBox) ([#73](https://github.com/yaitsmesj/claim-check/pull/73)) and [@Sinan2114](https://github.com/Sinan2114) ([#78](https://github.com/yaitsmesj/claim-check/pull/78)).


## What's Changed
* Run the macOS tests without blocking merges by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/29
* Add OpenSSF Scorecard workflow by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/17
* Let the daily work start benchmark and research issues by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/26
* Notice when someone signs up with a name that is taken by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/33
* Escape unencodable report characters on non-UTF-8 terminals by @jeremyjpj0916 in https://github.com/yaitsmesj/claim-check/pull/27
* Review notes: which model families reviewed a change, and the gaps by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/41
* Show review gaps on every pull request, and a badge by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/42
* Plan a study of how much a second model family helps by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/43
* Lock outside build tools, and say what is safe and how to reach us by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/50
* Clear answers from reviews outside a repository, and for any file name by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/48
* Let start write the adapter, and say what a result means by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/44
* Add a guide for AI agents, and the score on bugs of real projects by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/45
* Present two parts: claim checks and multi-model review by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/49
* Package the skill as a plugin, and get the package ready for PyPI by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/46
* Make the GitHub action refuse typing mistakes, and count notes more carefully by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/52
* Stop broken code from passing: unread results, shared inputs and unseen output by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/53
* End everything a claim started, and read odd files and answers without trouble by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/54
* Run the tests on Windows without blocking merges by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/55
* Take the answer time off the security page by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/70
* Catch upload names decoded after taking the last path segment by @SuNeK9 in https://github.com/yaitsmesj/claim-check/pull/71
* fix(signin): refuse own data for an empty session by @Fr0styBox in https://github.com/yaitsmesj/claim-check/pull/73
* Outside tests: honest scores on public data, and how to repeat them by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/72
* Show how broadly a change was reviewed, and who would add the most by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/69
* Check form labels in the HTML returned by the shop by @Sinan2114 in https://github.com/yaitsmesj/claim-check/pull/78
* Let a pull request with just a missed bug pass the gate by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/68
* New intent: for each listed input, the code returns the listed result by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/77
* Release 0.2.0 by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/51

## New Contributors
* @yaitsmesj made their first contribution in https://github.com/yaitsmesj/claim-check/pull/29
* @jeremyjpj0916 made their first contribution in https://github.com/yaitsmesj/claim-check/pull/27
* @SuNeK9 made their first contribution in https://github.com/yaitsmesj/claim-check/pull/71
* @Fr0styBox made their first contribution in https://github.com/yaitsmesj/claim-check/pull/73
* @Sinan2114 made their first contribution in https://github.com/yaitsmesj/claim-check/pull/78

**Full Changelog**: https://github.com/yaitsmesj/claim-check/compare/v0.1.0...v0.2.0
