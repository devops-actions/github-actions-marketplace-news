---
title: Portwright Arm64 check
date: 2027-01-01 01:40:07 +00:00
tags:
  - kim-fung
  - GitHub Actions
draft: false
repo: https://github.com/kim-fung/portwright
marketplace: https://github.com/marketplace/actions/portwright-arm64-check
version: v0.11.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Portwright is a GitHub Action that checks if a Windows application you have built can run natively on Arm64 hardware. It does this by analyzing the app's build and identifying any necessary changes or issues to ensure compatibility with Arm64 architecture. Portwright helps developers identify which of their builds are truly compatible with Arm64, allowing them to focus on releasing native versions when possible.
---


Version updated for **https://github.com/kim-fung/portwright** to version **v0.11.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/portwright-arm64-check) to find the latest changes.

## Action Summary

Portwright is a GitHub Action that checks if a Windows application you have built can run natively on Arm64 hardware. It does this by analyzing the app's build and identifying any necessary changes or issues to ensure compatibility with Arm64 architecture. Portwright helps developers identify which of their builds are truly compatible with Arm64, allowing them to focus on releasing native versions when possible.

## What's Changed

# Portwright 0.11.0

**`suggest` now works for many more Electron apps, including those made with Electron Forge.**

Run `portwright suggest .` in your project. It shows the smallest change it can find for Arm64, and what to check afterwards. It never changes your files.

## What's new

- **Electron Forge:** if GitHub Actions already builds your Windows app, it can write the change that adds an Arm64 build. It also says which files would get the same name for x64 and Arm64. Keep those apart, or people can get an update for the wrong one.
- **`electron-builder.json` and `.json5`:** it changes only the lines that matter. Your comments and layout stay as they are.
- **Several electron-builder files,** such as one for the Microsoft Store: it looks at your build commands to find the one that builds your installer. If that isn't clear, it stops and says so.
- **Two new warnings:** when a command such as `electron-builder --win nsis` ignores the architectures in your settings, and when `npmRebuild: false` can put x64 files in the Arm64 app.

## How we tested it

We ran it on 200 open source projects with these setups. It wrote a change for 97 of them, and all 97 apply without conflicts. For the others, it says why it stopped.

We also tried to build seven of these apps on GitHub's Arm64 machines, with the changes applied:

- **One worked.** AI Gist installed and started as a native Arm64 app. Its installer sometimes crashes, but it does that without our change too.
- **Two were built, but we didn't see them work.** One started without showing a window, because a package had no Arm64 files. Our test couldn't install the other.
- **Four stopped during the build,** mostly on packages that couldn't be installed or compiled for Arm64.

For Electron Forge apps, we ran the build commands ourselves, not the changed workflow. So treat a suggestion as the first step, and test the app you build.

## Also new, on the web

- [Which popular apps have an Arm64 version?](https://kim-fung.github.io/portwright/apps/) now lists 218 open source apps.

[See the full list of changes](https://github.com/kim-fung/portwright/blob/v0.11.0/CHANGELOG.md).

## Check your download

`SHA256SUMS` below lists the hash of each file. To compare it, run this in the folder with both files:

```powershell
$hash = (Get-FileHash portwright.pyz -Algorithm SHA256).Hash.ToLower()
if ((Get-Content SHA256SUMS) -contains "$hash  portwright.pyz") { 'The file is fine' } else { 'The file is different' }
```

