---
title: badluck make a flaky test fail every time
date: 2027-01-01 09:11:16 +00:00
tags:
  - skillmerc
  - GitHub Actions
draft: false
repo: https://github.com/skillmerc/badluck
marketplace: https://github.com/marketplace/actions/badluck-make-a-flaky-test-fail-every-time
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  badluck is an automated testing tool designed to help developers identify intermittent test failures by running their tests in multiple virtual environments and analyzing the results. It helps uncover issues that may only occur under specific conditions, such as processor-specific bugs. The action is particularly useful for identifying and reproducing complex bugs that may only be triggered on certain hardware configurations.
---


Version updated for **https://github.com/skillmerc/badluck** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/badluck-make-a-flaky-test-fail-every-time) to find the latest changes.

## Action Summary

badluck is an automated testing tool designed to help developers identify intermittent test failures by running their tests in multiple virtual environments and analyzing the results. It helps uncover issues that may only occur under specific conditions, such as processor-specific bugs. The action is particularly useful for identifying and reproducing complex bugs that may only be triggered on certain hardware configurations.

## What's Changed

badluck hunts for the moment in which a flaky test fails. When it has one, it gives you a line of text that brings the same failure back.

**In a workflow:**

```yaml
    runs-on: ubuntu-26.04
    steps:
      - uses: actions/checkout@v5
      - uses: skillmerc/badluck@v0.2.0
        with: { case: tests/my-case, minutes: 60 }
```

**What is new since the first version of 30 December 2026**

- It looks for failures in another way. A hunt now watches a whole run, keeps eight times as many places where tasks meet, and can hold whoever comes to 32 of them. That is what tests of large programs needed.
- A line holds after a new boot. In the first version some lines passed then. In this one 123 of 123 that we tried failed again in 100 of 100 clones.
- We let it hunt in five tests of other projects that it had never seen, one hour in each, with the rules public before. Three of the five failures came back: the message of the issue, in 100 of 100 clones on a new machine. That does not prove that the cause is the same as in the project's CI. One of the three tests, gbrain's, only compares a measured time with a limit. A sixth one failed in badluck's machine by itself and is not counted. And five tests do not tell how often badluck finds something. The [list, the rules and the logs](https://github.com/skillmerc/badluck/blob/v0.2.0/blind/README.md) are in the repository.
- The examples are under 0BSD. Copy one as the beginning of your own test.

**What it cannot do** is [in the README](https://github.com/skillmerc/badluck/blob/v0.2.0/README.md#what-it-cannot-do). A line of the first version means another future here, so hunt again.

It fetches its kernel from the release `kernel-6`.

