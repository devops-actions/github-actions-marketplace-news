---
title: "📥 Download Artifact(s) (Preserve File Permissions)"
date: 2027-01-02 09:35:38 +00:00
tags:
  - "pyTooling"
  - GitHub Actions
draft: false
repo: "https://github.com/pyTooling/download-artifact"
marketplace: "https://github.com/marketplace/actions/download-artifact-s-preserve-file-permissions"
version: "v1.12.0"
dependentsNumber: "70"
actionType: "Composite"
actionSummary: "This composite action downloads and extracts artifacts from a GitHub Actions run, preserving file permissions, which is not natively supported by GitHub. It provides options to specify the artifact name, download path, glob pattern, and behavior when multiple artifacts match."
---


Version updated for **https://github.com/pyTooling/download-artifact** to version **v1.12.0**.

- This action is used across all versions by **70** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/download-artifact-s-preserve-file-permissions) to find the latest changes.

## Action Summary

This composite action downloads and extracts artifacts from a GitHub Actions run, preserving file permissions, which is not natively supported by GitHub. It provides options to specify the artifact name, download path, glob pattern, and behavior when multiple artifacts match.

## What's Changed

> [!NOTE]
> * ✨ The action transferring the artifact can be selected: GitHub's or a faster one by Zipline. By default, nothing changes.
> * 📖 *Competing Actions* lists one more action.

# ✨ New Features

* Input parameter `backend` selects the action transferring the artifact (#53):
  * `actions` (default): `actions/download-artifact`, as before.
  * `zipline-ci`: [zipline-ci/download-artifact](https://github.com/zipline-ci/download-artifact), which transfers an artifact in parallel parts. Where it can't be used, the step fails with a message naming the reason.
  * `auto`: `zipline-ci`, where it's supported, otherwise `actions`. The log names the reason.
* `auto` selects `actions` on Windows, on processors other than x86-64 and AArch64, and in Linux containers based on musl (Alpine). It's also used, if `pattern` has an extended glob or a character class, which `zipline-ci` refuses. (#53)
* Output parameter `backend` names the used backend. (#53)


# 📖 Documentation

* README, *Backends*: new section with a table of the 6 platforms, the selected backend, and the limitations of `zipline-ci`. (#53)
* README, *Dependencies*: lists both backends, and the current version of `actions/download-artifact`. (#53)
* README, *Competing Actions*: added [zipline-ci/download-artifact](https://github.com/zipline-ci/download-artifact). Thanks to @shmuelhizmi for the contribution. (#51)


# 🧪 Unit Tests

* New job `Verify-Backend` on the 6 platforms: downloads by the default, by each backend, and by a pattern with a single match. It checks the selected backend, the content, and the file permissions. (#53)


# Known Issues

* GitHub's runner downloads `zipline-ci/download-artifact` in each job using this action, also if backend `actions` is selected. An organization restricting the allowed actions has to allow it.
* `merge-multiple: true` extracts only one of the matched artifacts (#46).


----------
# Related Issues and Pull-Requests

* #51 - List zipline-ci/download-artifact under Competing Actions.
* #53 - Input parameter `backend` selects the action transferring the artifact.
* Companion release: pyTooling/upload-artifact v1.12.0.
* Previous release: v1.11.0 (#49).
