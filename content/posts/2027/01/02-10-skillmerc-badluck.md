---
title: "badluck: make a flaky test fail every time"
date: 2027-01-02 10:20:04 +00:00
tags:
  - "skillmerc"
  - GitHub Actions
draft: false
repo: "https://github.com/skillmerc/badluck"
marketplace: "https://github.com/marketplace/actions/badluck-make-a-flaky-test-fail-every-time"
version: "v0.2.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "badluck is a GitHub Action designed to identify and reproduce failures in tests that may intermittently fail. It leverages virtax to spin up multiple virtual machines (futures) to test the same code under various conditions, helping users pinpoint issues not immediately apparent by re-running the test alone. The action can delete unnecessary tools from private repositories for better performance and efficiency."
---


Version updated for **https://github.com/skillmerc/badluck** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/badluck-make-a-flaky-test-fail-every-time) to find the latest changes.

## Action Summary

badluck is a GitHub Action designed to identify and reproduce failures in tests that may intermittently fail. It leverages virtax to spin up multiple virtual machines (futures) to test the same code under various conditions, helping users pinpoint issues not immediately apparent by re-running the test alone. The action can delete unnecessary tools from private repositories for better performance and efficiency.

## What's Changed

Three things that stopped a first test are gone.

**`localhost` works in Ubuntu's images,** and in images built on them, such as Temurin's for Java. Ubuntu leaves `/etc/hosts` empty, so a test that looked up the name failed there every time, with or without bad luck. Now it finds 127.0.0.1. If your `run` still has the line from our README, `echo 127.0.0.1 localhost > /etc/hosts`, you can leave it there: then badluck packs the case as 0.2.0 did.

**Private repositories: add `make-room: true`.**

```yaml
      - uses: skillmerc/badluck@v0.2.1
        with:
          case: tests/my-case
          minutes: 60
          make-room: true
```

GitHub's standard machine for private repositories has too little free disk for virtax. badluck now says so before it installs anything. With this line it deletes the tools for Android, .NET, Haskell and CodeQL first, for this one job. That takes a minute or two. On a runner of your own it deletes nothing.

**A file of a case can have a name of more than 100 characters.**

The kernel is the one of 0.2.0, from the release `kernel-6`. The five lines in [known](https://github.com/skillmerc/badluck/blob/v0.2.1/known/README.md) are the same as in 0.2.0, and we lived each of them again with this version. For a line of your own we promise only the version that found it, so after an update hunt again.

