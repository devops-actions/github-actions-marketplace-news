---
title: "crumble check"
date: 2027-01-02 02:05:51 +00:00
tags:
  - "b1scu1td3stroy3r"
  - GitHub Actions
draft: false
repo: "https://github.com/b1scu1td3stroy3r/crumble-action"
marketplace: "https://github.com/marketplace/actions/crumble-check"
version: "v1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks for dangerous pickles, Java objects, .NET BinaryFormatter, Ruby Marshal, PHP ViewState, and other serialised data in a pull request using the `crumble` library. It provides comments on the pull request indicating what it found and sets an output `severity`. The action is designed to help prevent attacks by identifying files that might contain harmful serialized data without actually loading or running them."
---


Version updated for **https://github.com/b1scu1td3stroy3r/crumble-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crumble-check) to find the latest changes.

## Action Summary

This GitHub Action checks for dangerous pickles, Java objects, .NET BinaryFormatter, Ruby Marshal, PHP ViewState, and other serialised data in a pull request using the `crumble` library. It provides comments on the pull request indicating what it found and sets an output `severity`. The action is designed to help prevent attacks by identifying files that might contain harmful serialized data without actually loading or running them.

## What's Changed

Somebody sends you a pull request with a model file in it. Is it safe to load?

This checks the files in a pull request for dangerous pickles and other serialised data, then leaves one comment saying what it found. It never loads or runs them.

```yaml
- uses: b1scu1td3stroy3r/crumble-action@v1
```

The [README](https://github.com/b1scu1td3stroy3r/crumble-action#use-it) has the full workflow to copy, including the permissions it needs.

**What it looks in**
- Pickles, including inside PyTorch files, other zips and NumPy arrays
- Java, .NET and Ruby serialised data
- PHP and ViewState, in files named like them
- Any of those compressed with gzip, bz2, xz or zlib

It fails the check when something is rated critical, and you can change that.

A clean result means it found nothing, not that the file is safe. The README lists what it misses.

