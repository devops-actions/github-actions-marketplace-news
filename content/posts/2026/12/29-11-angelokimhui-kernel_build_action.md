---
title: Android Kernel Build Action-test
date: 2026-12-29 11:20:24 +00:00
tags:
  - angelokimhui
  - GitHub Actions
draft: false
repo: https://github.com/angelokimhui/kernel_build_action
marketplace: https://github.com/marketplace/actions/android-kernel-build-action-test
version: python2
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of building an Android kernel. It simplifies the workflow by handling the cloning and configuration of the necessary source code and tools required for compiling a kernel. The action supports various configurations such as architecture, GCC or Clang versions, AOSP compatibility, and Android version. Users can specify the URL and branch of the kernel source code and optionally additional vendor source code, making it versatile for different devices and requirements.
---


Version updated for **https://github.com/angelokimhui/kernel_build_action** to version **python2**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/android-kernel-build-action-test) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building an Android kernel. It simplifies the workflow by handling the cloning and configuration of the necessary source code and tools required for compiling a kernel. The action supports various configurations such as architecture, GCC or Clang versions, AOSP compatibility, and Android version. Users can specify the URL and branch of the kernel source code and optionally additional vendor source code, making it versatile for different devices and requirements.

## What's Changed

- Update action.yml (61ada1a)
- actions: fix(dep): add ccache (f6ad8b4)
- actions: fix(dep): fix dep (2e83ed5)
- actions: fix(build): try fix build err while using 3rd clang (0a66c57)
- build(deps): bump typescript from 4.9.5 to 5.6.2 in /tests (#35) (3d807d9)
- ci: fix: fix ci (692747a)
- actions: fix(input): fix input (eeecce9)
- actions: fix(input): fix typo (dd2bb45)
- actions: feat: add ksu-url input option (14eba09)
- [skip ci]actions: fix: fix typo (a3b629a)
