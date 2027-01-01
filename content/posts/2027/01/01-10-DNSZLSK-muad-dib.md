---
title: MUADDIB Scanner
date: 2027-01-01 10:19:07 +00:00
tags:
  - DNSZLSK
  - GitHub Actions
draft: false
repo: https://github.com/DNSZLSK/muad-dib
marketplace: https://github.com/marketplace/actions/muad-dib-scanner
version: v2.13.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  MUAD'DIB is a free, open-source supply-chain scanner designed to detect known threats in npm and PyPI packages. It combines multiple isolated scanners and detection rules to identify malicious packages, obfuscated payloads, install-time RCE, credential exfiltration, and other suspicious behaviors. The tool uses a deobfuscation engine, inter-module dataflow analysis, and compound scoring to provide comprehensive threat detection capabilities.
---


Version updated for **https://github.com/DNSZLSK/muad-dib** to version **v2.13.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/muad-dib-scanner) to find the latest changes.

## Action Summary

MUAD'DIB is a free, open-source supply-chain scanner designed to detect known threats in npm and PyPI packages. It combines multiple isolated scanners and detection rules to identify malicious packages, obfuscated payloads, install-time RCE, credential exfiltration, and other suspicious behaviors. The tool uses a deobfuscation engine, inter-module dataflow analysis, and compound scoring to provide comprehensive threat detection capabilities.

## What's Changed

## Before you update

- **A project that passed can now fail.** Install commands are read further (launched scripts, pipes, redirections) and `process.env` is followed to a network call. With `--fail-on`, new findings give a non-zero exit code: 1, or the number of findings.
- **The GitHub Action installs the latest version by default**, so it moves to 2.13.0 without a change on your side. To choose the version yourself, set `version`:

  ```yaml
  - uses: DNSZLSK/muad-dib@v2.13.0
    with:
      version: 2.13.0
  ```

  The tag after `@` only fixes the action. `version` fixes the scanner: `2.12.5` keeps the previous one. On the command line: `npm install -g muaddib-scanner@2.12.5`.
- **The second analysis of the PyPI packages runs in the monitor only.** `muaddib scan` does not use it, and reads Python code with the same rules as 2.12.5.

## Changes

- `package.json` is read the way npm does, by every scanner.
- An installation has 7 dependencies instead of 31. The interactive menu uses Node.js only.
- Without a command and without a terminal, `muaddib` prints its usage and exits 1.
- The options, the JSON and SARIF fields and the supported Node.js versions (20 and later) do not change.

Details: [CHANGELOG](https://github.com/DNSZLSK/muad-dib/blob/v2.13.0/CHANGELOG.md).

