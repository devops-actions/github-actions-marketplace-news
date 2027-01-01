---
title: Portwright Arm64 check
date: 2027-01-01 18:16:03 +00:00
tags:
  - kim-fung
  - GitHub Actions
draft: false
repo: https://github.com/kim-fung/portwright
marketplace: https://github.com/marketplace/actions/portwright-arm64-check
version: v0.12.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Portwright checks and helps users convert their existing Windows apps to run natively on ARM64. It provides insights into the compatibility of an app's build target and offers a minimal change to make it Arm64-capable, even if it was initially set up as x64 or only for one architecture. The tool is useful for developers aiming to leverage the performance advantages of running their apps natively on ARM64 devices without needing to rewrite significant portions of their code.
---


Version updated for **https://github.com/kim-fung/portwright** to version **v0.12.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/portwright-arm64-check) to find the latest changes.

## Action Summary

Portwright checks and helps users convert their existing Windows apps to run natively on ARM64. It provides insights into the compatibility of an app's build target and offers a minimal change to make it Arm64-capable, even if it was initially set up as x64 or only for one architecture. The tool is useful for developers aiming to leverage the performance advantages of running their apps natively on ARM64 devices without needing to rewrite significant portions of their code.

## What's Changed

# Portwright 0.12.0

**`suggest` now works for more Electron apps, stops when it could drop your 32-bit version, and tells you more when it can't help.**

Portwright finds the smallest change that gives your Windows app a native Arm64 version. Download `portwright.pyz` below and run `py portwright.pyz suggest .` in your project's folder. It shows you that change, and what to check afterwards. It never changes your files and never runs your code.

## What's new

- **Your 32-bit version stays.** Some projects ask for a 32-bit version in a build command, not in their settings. With 0.11.0, adding Arm64 to the settings could drop that version. Now `suggest` stops and tells you what to write instead.
- **Settings in JavaScript and TypeScript:** electron-builder files can now hold comments, functions and values that are worked out later. If code decides the Windows settings themselves, `suggest` stops and shows you which code.
- **Clearer messages when there's nothing to suggest:** it says what it found, such as an app that is built on another service, and what you can do next.
- **More warnings about your release,** such as when a failed Arm64 build can hold up your x64 release, or when your workflow picks the first `.exe` it finds.

## How we tested it

We ran 0.11.0 and 0.12.0 on the same 158 open source projects. We had used some of them to find and fix problems, so your results can be different.

- **109 projects got a suggestion,** up from 103. For 100 of them it's a patch. The other 9 are .NET apps that need no change in the project, so it gives the build command.
- **All 100 patches apply without conflicts.** The 91 that 0.11.0 wrote too are exactly the same.
- **Nine suggestions are new.** We read each one next to the project's own build files.
- **Three are gone, because they were wrong.** One would have dropped a 32-bit version. One changed a template in the repository, not the app itself. One copied a job that only tests signing, not the one that makes the release.

We didn't build any Arm64 apps for this comparison. A patch that applies can still fail to build, so treat a suggestion as the first step and test the app you build.

[See the full list of changes](https://github.com/kim-fung/portwright/blob/v0.12.0/CHANGELOG.md).

## Check your download

`SHA256SUMS` below lists the hash of each file. To compare it, run this in the folder with both files:

```powershell
$hash = (Get-FileHash portwright.pyz -Algorithm SHA256).Hash.ToLower()
if ((Get-Content SHA256SUMS) -contains "$hash  portwright.pyz") { 'The file is fine' } else { 'The file is different' }
```

