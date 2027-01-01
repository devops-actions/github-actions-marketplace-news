---
title: Supercov Coverage Comment
date: 2027-01-01 03:15:51 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v5.4.3
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Supercov is a free and open-source CLI tool that automates code verification for coding agents. It provides coverage metrics, security risk identification using Jev, and generates actionable test or refactor suggestions based on uncovered paths in the codebase. The action helps developers measure their code quality, identify security risks, and improve their coding practices by focusing on specific areas of concern.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v5.4.3**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

Supercov is a free and open-source CLI tool that automates code verification for coding agents. It provides coverage metrics, security risk identification using Jev, and generates actionable test or refactor suggestions based on uncovered paths in the codebase. The action helps developers measure their code quality, identify security risks, and improve their coding practices by focusing on specific areas of concern.

## What's Changed

**Changed**

- Bun records test updates in a short journal on the host. On Elysia, the median repeat fell from 6.61 to 5.96 seconds in five paired runs with the same test outcomes.
- Bun publishes each test snapshot immediately and waits for disk sync only when you set `SUPERCOV_DURABLE_EVIDENCE_EACH_TEST=1`. The last complete snapshot stays readable if the test process stops. A machine crash can lose a recent unsynced snapshot.
- In C, Supercov records each branch of a static function with a shared helper so a debug build has less code to compile.
- C and C++ runs remove the previous workspace while the new build and tests run.
- Saving a run of a suite with thousands of short tests takes less time, most
  of all for Dart.
- Direct `./gradlew` test runs can now reuse the compiled root Kotlin build script. The first measured run of KotlinPoet took 62.28 seconds, down from 66.65 seconds.
- PHP mutation testing tries short test classes first when they have the same priority, so a failure can end the run of a mutant sooner.
- Python spends less time recording coverage inside generator loops. When a generator resumes, each hit still belongs to the test that resumed it, including when a test raises an exception into the generator or closes it.
- Speed up repeated calls to Python functions with loops by skipping writes for statements the current test has already covered.
- Rust records ordered test events more compactly. On ripgrep, saving a run took about 40 ms instead of 80 ms. Supercov still reads older runs. To read or merge new Rust runs that use this encoding, use this release or later.
- Rust runs remove temporary recordings in the background once the evidence archive is written.
- Swift compiles Supercov's source rewriter faster on the first run. On Rainbow, the median first run on Linux fell from 11.98 s to 11.50 s across three rounds. All 129 tests ran.
- Swift mutation testing runs four mutants at once by default on Linux with four to seven processors. For short suites with enough memory, up to four more can start while slow tests finish. Set `SUPERCOV_STRONG_WORKERS` to choose a fixed limit.
- A first `swift test` on Linux builds Supercov’s test observer while the source rewriter compiles. That saved about three seconds each on Rainbow and swift-log in three paired runs.
- Swift tries a short group of XCTest cases first when the full selection is slow. An early detection must repeat in isolation and both selections must pass without the change.
- `supercov mutants` on PHP finds sooner what kills a mutant in suites whose data providers use the code they test. The tests that ran the code go first, and a mutant that only shows in what the providers make is tried there before every other test is.

**Fixed**

- A C# test that clears trace listeners no longer hides failed debug assertions in later tests during mutation testing.
- C# mutation testing keeps named EF Core in-memory databases separate across copies of the test code. Rows left by a previous copy could make a test fail without the mutation and hide a real kill.
- C# mutation testing rechecks a failed control in a new process if the worker has tried other mutations. A test that fails without one mutation can still catch another. Failures in Microsoft’s dependency injection library get a separate process to rule out conflicts between copies of an assembly.
- Dart and Flutter now credit a finished test for lines its callback reaches even when the running test has already reached them.
- Changing the test command on an unchanged checkout no longer reuses the last mutation score. A command that produces no new run cannot supply an old score. Go mutation testing respects `-run` and `-skip` in the control and for every change.
- Java and Kotlin coverage keeps the earlier operands of a condition when a later operand calls the same method recursively.
- Java and Kotlin no longer report a measurement gap for a single type or null check when both branch outcomes are measured. Compound conditions still report missing condition vectors.
- Java and Kotlin now keep conditions from different worker threads separate when they evaluate the same expression during one test.
- Java and Kotlin mutation testing keeps every result when several threads compare different values at the same place in one test. A lost comparison could hide the only value that distinguishes an edit.
- A Python, Ruby or Swift run no longer fails and loses its coverage when a test kills a program just as it starts, and a Go run no longer does when a test binary is killed while writing its results.
- Node.js can now find a workspace builder through a shared CommonJS export even when a deeper reference comes first. This keeps the measured run's cache separate in both property orders.
- JavaScript stack traces follow the running Node version when a source map ends with an unmapped column.
- `supercov mutants` no longer says of a PHP mutant that a loop did not end where it takes many turns of loops just to build the test suite, as with thousands of computed data sets. Its tests now run and decide.
- Python coverage preserves the number and order of calls to custom truth methods when an `and` or `or` expression returns an operand.
- Python coverage waits for a generator expression to request its first item. It also preserves calls to custom iterators in ordinary and async comprehensions.
- JavaScript keeps arrays passed to `on("request", handlers)` intact. Frameworks that inspect a handler’s source see the handler again. Two Elysia tests failed before this fix.
- Ruby coverage now measures both paths through a final conditional return with a value in a `begin` body, including `return value if condition` and `return value unless condition`.
- Ruby now keeps the conditions evaluated by each call in deeply recursive predicates and when fibers resume out of order.
- When a Rust toolchain selected with `cargo +stable test` or another selector changes, Supercov now rebuilds its recorder with the new compiler.
- Rust coverage and mutation testing run Cargo targets with `harness = false` as one test per executable. Previously, a program that used the first argument as a filter could silently skip its tests.
- A Rust run no longer fails with `invalid Rust probe header`, losing its coverage, when a test kills a program just as it starts. A process that ended before it could record anything counts as one that recorded nothing.
- An interrupted Rust decision record could count as false when the process stopped just before writing its result. Supercov now ignores that partial record, rejects malformed outcomes and checks for extra records only where the process wrote them.
- Swift mutation testing rechecks a passing Swift Testing group after the other workers finish. A new failure must recur with the change and pass checks against the original code.
- Swift mutation testing checks individual tests when an unrelated failure in a group could hide a test that reliably catches a change.
- Swift mutation testing checks passing XCTest groups one test at a time after a change to a `guard` condition. This catches failures that another test can hide by changing the state of the process.
- Swift coverage now distinguishes the statement that trapped from the statements that never ran, including those after the call in the caller.

