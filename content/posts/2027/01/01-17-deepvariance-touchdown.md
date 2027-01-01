---
title: Touchdown ref
date: 2027-01-01 17:25:43 +00:00
tags:
  - deepvariance
  - GitHub Actions
draft: false
repo: https://github.com/deepvariance/touchdown
marketplace: https://github.com/marketplace/actions/touchdown-ref
version: v0.16.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Touchdown is an open-source coding agent that automates code writing, testing, and debugging by interacting with various AI models through the command line. It helps developers quickly fix issues or complete tasks by providing suggestions based on their project's needs, while also running tests to ensure changes have resolved the problem.
---


Version updated for **https://github.com/deepvariance/touchdown** to version **v0.16.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/touchdown-ref) to find the latest changes.

## Action Summary

Touchdown is an open-source coding agent that automates code writing, testing, and debugging by interacting with various AI models through the command line. It helps developers quickly fix issues or complete tasks by providing suggestions based on their project's needs, while also running tests to ensure changes have resolved the problem.

## What's Changed

- `touchdown ref` and the check of the agent name the failed tests of Jest also when two tests in one file have the same name. Before, no test was named at all
- `touchdown ref` works in projects where git ignores a file of code that the tests need, such as a `_version.py` that the build writes. A break there is `NO GOOD` with its tests and no longer `NO CALL`. A test that fails at the commit too stays `NO CALL` there, because the file could be the reason, however old it is. Files that we recognise as secret are not taken along. When the copy for the comparison lacks something, the ref now names it
- When a step before the tests fails, now and at the earlier commit, `touchdown ref` names the command that runs the tests alone, if it knows the test tool. It stays `NO CALL`
- `touchdown ref` no longer lists a Rust file under "test files changed" when it only holds `mod tests;` and the tests are in another file. When that line or the lines around it change, the file is still listed
- When a test that fails is in a file that runs `git status` or `git diff`, `NO GOOD` of `touchdown ref` comes with a note that the test may look at uncommitted changes
- When the agent wants to add a skill from an address that you did not type, the address is checked before the download: in Auto mode by the second model, in Ask mode by you. Before, you were only asked after the download. "Add this skill?" comes as before
- The question before a note is saved also comes when the agent read web pages or used tool servers in a long conversation that was shortened and then opened again
- That question also comes when a helper read web pages or used tool servers and reported back
- Before you install a plugin that may use the internet, Touchdown says that this includes what the agent gives it. Plugins work as before

