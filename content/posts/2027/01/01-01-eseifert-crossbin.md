---
title: Crossbin
date: 2027-01-01 01:42:36 +00:00
tags:
  - eseifert
  - GitHub Actions
draft: false
repo: https://github.com/eseifert/crossbin
marketplace: https://github.com/marketplace/actions/crossbin
version: v0.8.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Crossbin checks the compatibility of compiled binaries across different operating systems without running them. It identifies missing system dependencies such as runtime libraries or specific versions of libraries, helping developers ensure their programs work on various platforms.
---


Version updated for **https://github.com/eseifert/crossbin** to version **v0.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crossbin) to find the latest changes.

## Action Summary

Crossbin checks the compatibility of compiled binaries across different operating systems without running them. It identifies missing system dependencies such as runtime libraries or specific versions of libraries, helping developers ensure their programs work on various platforms.

## What's Changed

- `crossbin check` and `compare` open disk images for macOS (`.dmg`), with few exceptions. Before, they had to be unpacked first.
- New rule `linux-cpu-too-new`: glibc refuses to load a file on older processors. Many programs built on GitHub's `ubuntu-latest` need AVX2 since November 2026, mostly without intention.
- New rules `linux-not-executable` and `mac-not-executable`: nobody can start a program after unpacking, because its package lost the mark for this.
- New rule `mac-library-validation`: a program with the hardened runtime needs a library that another team has signed, so macOS refuses to load it.
- New rule `mac-unsealed-app`: macOS says that an app is damaged, because only its main program is signed.
- `mac-api-too-new` finds programs that need a library of Swift from a newer macOS than they ask for, such as `libswiftCompatibilitySpan.dylib`.
- `linux-missing-library` also warns if a package has a library only under another name than a program looks for, as without the link `libfoo.so.1`.
- `crossbin check` warns if a name promises another processor than the program is for, as in `tool-linux-arm64.tar.gz` with a program for x86-64.
- `crossbin check` no longer says that there are no binaries if it could not open a package.
- `crossbin check` skips files for iOS and similar systems. Before, it judged them like those for macOS.
- `crossbin check` finds libraries that a package only has behind a link to a directory, as apps made with cx_Freeze do. Before, it reported them as missing.
- `crossbin check` and `compare` no longer call a package compressed with Zstandard damaged because it is inside another package.
- `crossbin check` and `compare` skip static libraries for macOS with several processors, as they do with others. Before, they called them damaged.
- The downloads and the container image contain the licences of everything that is part of the program.


