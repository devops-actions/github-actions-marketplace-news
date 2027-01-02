---
title: "Craquelure Fuzzer"
date: 2027-01-01 22:49:33 +00:00
tags:
  - "NissanBoss"
  - GitHub Actions
draft: false
repo: "https://github.com/NissanBoss/Craquelure"
marketplace: "https://github.com/marketplace/actions/craquelure-fuzzer"
version: "v0.10.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Craquelure is a JavaScript library fuzzer designed for auditing and reproducing bugs in npm packages. It automatically finds and provides concise scripts to reproduce bugs without writing harnesses, identifying issues like prototype pollution, ReDoS, command injection, code injection, and path traversal. The tool also helps identify vulnerabilities by fuzzing project dependencies."
---


Version updated for **https://github.com/NissanBoss/Craquelure** to version **v0.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/craquelure-fuzzer) to find the latest changes.

## Action Summary

Craquelure is a JavaScript library fuzzer designed for auditing and reproducing bugs in npm packages. It automatically finds and provides concise scripts to reproduce bugs without writing harnesses, identifying issues like prototype pollution, ReDoS, command injection, code injection, and path traversal. The tool also helps identify vulnerabilities by fuzzing project dependencies.

## What's Changed

Until now an input mostly went in through the arguments of an exported function. It now also goes in through the files a package reads, the answers it gets from a server and the objects its calls give back, and there are five new kinds of finding for what goes wrong after the call.

**More places for the input.**

- A function that reads a path gets a file with the input in it: `loadConfig|file`.
- A client gets the input as the answer of its server, whole, cut short or as a raw HTTP response: `get|reply`. Nothing leaves the machine: the connection is answered inside the worker.
- What a call returns, promises or hands to its callback is fuzzed too, such as `create().parse|str`, and so are the methods of an object that is exported ready made.

**Five new kinds of finding.**

- `never`: a promise that never settles, a callback that never comes or a request nobody answers, with nothing left running that could end it. No timeout decides it.
- `fault`: one file or program the call asks for fails, and nobody is told: the error escapes, the call never ends, or a save that failed says it went well.
- `timing`: the answer changes when one file or program answers after the others.
- `cancel`: an `AbortSignal` is not heeded, or a listener stays on it when the call is over.
- `handle`: a file is still open when the call has ended.

`fault`, `timing` and `cancel` are reported as weak.

**What the report adds.** Which bytes of an input the bug needs and which can be anything, how much of the code ran, and the conditions no input got through, with the most code behind them first. `--mode` spends a whole session on one function.

**Fixed: a real folder on Node 24.4 and later.** A package that called `fs.mkdtempDisposable` made its folder on your disk, and `fs.mkstemp` did the same with a file on the newest Node 26. Any `fs` function this tool does not know is now refused, so the next one Node adds writes nothing either. If you run 0.9.1 or older on those versions, update.

**Also fixed.**

- `--cmin`, `--repro` and `--minimize` had no modes to work with under `--auto`.
- The input that used up the memory could be lost when its worker died.
- An error that came late was put on the next input, and work not finished yet could pass for a leak.
- Memory that grows for a few thousand calls and then stops, as in a large cache or the HTTP client of Node 22, was reported as a `leak`.
- `slow` is now measured twice before it is reported.
- A path with spaces or parentheses hid the place of a finding and stayed whole in the report.

The README says what each of these does not reach. No new benchmark comes with this version: the figures there come from 0.8.0 and earlier.

