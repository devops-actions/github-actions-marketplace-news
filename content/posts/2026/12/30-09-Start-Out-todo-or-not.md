---
title: Run todoon
date: 2026-12-30 09:48:51 +00:00
tags:
  - Start-Out
  - GitHub Actions
draft: false
repo: https://github.com/Start-Out/todo-or-not
marketplace: https://github.com/marketplace/actions/run-todoon
version: v0.15.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  TODO Or Not (todoon) is a tool that checks for TODOs and FIXMEs in your project files, identifying where they are located. It can also be integrated into GitHub workflows to automatically generate issues from these findings. The tool helps maintain code quality by ensuring all tasks and bugs are properly tracked and addressed.
---


Version updated for **https://github.com/Start-Out/todo-or-not** to version **v0.15.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-todoon) to find the latest changes.

## Action Summary

TODO Or Not (todoon) is a tool that checks for TODOs and FIXMEs in your project files, identifying where they are located. It can also be integrated into GitHub workflows to automatically generate issues from these findings. The tool helps maintain code quality by ensuring all tasks and bugs are properly tracked and addressed.

## What's Changed

# BREAKING

On 1 March 2027, versions older than and including v0.14.11 will stop working. 

I'm shutting down the old token broker. Every version from v0.15.0 onward will have the `token_broker_url` input, and will soon default to one that I provide from through @creekstreetdigital, which I recommend you use ahead of the cutover to avoid interruptions: 

```
token_broker_url: https://token.creekstreet.digital/api/v1/todoon
```

You can also roll your own if you're leery, I won't be upset.

## What's Changed
* fix(action): default python_version to 3.11 instead of pinned 3.11.7 by @trentonyo in https://github.com/Start-Out/todo-or-not/pull/446
* feat(action): add checkout input (default unchanged) by @trentonyo in https://github.com/Start-Out/todo-or-not/pull/447
* feat(action): optional token broker input and OIDC auth path by @trentonyo in https://github.com/Start-Out/todo-or-not/pull/448
* Bump to 0.15.0 by @trentonyo in https://github.com/Start-Out/todo-or-not/pull/451


**Full Changelog**: https://github.com/Start-Out/todo-or-not/compare/v0.14.11...v0.15.0
