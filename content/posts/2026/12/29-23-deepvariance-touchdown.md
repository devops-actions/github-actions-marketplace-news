---
title: Touchdown ref
date: 2026-12-29 23:58:17 +00:00
tags:
  - deepvariance
  - GitHub Actions
draft: false
repo: https://github.com/deepvariance/touchdown
marketplace: https://github.com/marketplace/actions/touchdown-ref
version: v0.11.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Touchdown is an open-source coding agent that automates testing and refactoring code using AI models. It helps developers quickly identify and fix bugs by running tests, refining their code, and providing suggestions. The action supports multiple model providers like OpenAI, Anthropic, and Google, making it versatile for various development needs.
---


Version updated for **https://github.com/deepvariance/touchdown** to version **v0.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/touchdown-ref) to find the latest changes.

## Action Summary

Touchdown is an open-source coding agent that automates testing and refactoring code using AI models. It helps developers quickly identify and fix bugs by running tests, refining their code, and providing suggestions. The action supports multiple model providers like OpenAI, Anthropic, and Google, making it versatile for various development needs.

## What's Changed

- `touchdown ref --last 20` tests each of the last 20 commits and shows the record: which ones broke a test, which commit repaired it, and the most commits in a row where all tests passed. It names no authors. See [The record of the last commits](docs/guide.md#the-record-of-the-last-commits)
- In PHP projects, Touchdown uses the `test` script of `composer.json` when the packages are installed. Before, it started Pest or PHPUnit directly and missed the options in that script. Thanks to @jay23606
- `composer test` counts as running tests and not as a download, and Composer no longer ends it after five minutes
- In Java projects with their own Maven (`mvnw`), Touchdown runs the tests with it, so Maven does not have to be installed. Thanks to @jay23606
- A Java project whose `gradlew` or `mvnw` is not executable, as happens when it was committed from Windows, is checked by starting the wrapper with `sh` instead of failing with "Permission denied". Thanks to @sarthakshetty94
- Projects with a [Taskfile](https://taskfile.dev) are checked with `task test` when it has a `test` task. Thanks to @wndi1130-dot. The ref does not read the steps in it, so when a test failed before too, it makes no call
- Failed tests of RSpec and PHPUnit are shown by name, also to the model, and `touchdown ref` can compare them with those that failed before. Thanks to @wndi1130-dot
- The map of the code knows definitions in GraphQL and Protocol Buffers files. Thanks to @wndi1130-dot
- `just test` is also found when the file is called `Justfile` or `.justfile`. Thanks to @wndi1130-dot
- When `make test` or `just test` failed before too and the ref cannot see its steps, for example because they are in an included file, it makes no call. It said FAILED BEFORE TOO, although a new failure could be hidden in a later step
- A search result with a link in its text could make the web search crash. Links that begin with `?`, or that carry another address inside, now lead to the right page. Thanks to @wndi1130-dot
- If you have a rule that always allows a command, another command in the same line could use files outside the project without asking you, when the line had a quoted `&` in it. Now you are asked. This is also from @wndi1130-dot
- A provider with one model is "ready: 1 model" now, not "1 models". Thanks to @sarthakshetty94

