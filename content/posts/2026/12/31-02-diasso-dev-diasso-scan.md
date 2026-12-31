---
title: Diasso Scan
date: 2026-12-31 02:22:25 +00:00
tags:
  - diasso-dev
  - GitHub Actions
draft: false
repo: https://github.com/diasso-dev/diasso-scan
marketplace: https://github.com/marketplace/actions/diasso-scan
version: v0.5.42
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The Diasso Scan GitHub Action analyzes a codebase to identify AI vendors and models used in the code, along with the specific lines of code where they are called. It also provides information on when certain AI models might be shut down by the vendor and gives details on which data is sent to each model. The tool helps in understanding the AI dependencies of a project and can assist in security reviews by providing comprehensive reports on AI usage.
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.42**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

The Diasso Scan GitHub Action analyzes a codebase to identify AI vendors and models used in the code, along with the specific lines of code where they are called. It also provides information on when certain AI models might be shut down by the vendor and gives details on which data is sent to each model. The tool helps in understanding the AI dependencies of a project and can assist in security reviews by providing comprehensive reports on AI usage.

## What's Changed


- You can use `fail-on-added` in the GitHub Action without a baseline file now. It scans your base branch and compares with that. Before, it just passed if you didn't have the file. I think that was easy to miss.
- The GitLab component does the same. A merge request is compared with its target branch, and a push to another branch with your default branch.
- We find a lot more in Java, Kotlin, C# and PHP now. If your code called an API by its address and not with the vendor's SDK, we often said "mentioned" when it was a real call. So a plain `PostAsync` or `HttpRequest` counts now. It works for Spring, Retrofit and Ktor too.
- WaveSpeedAI is found in Python and JavaScript, and when you call its API directly. Thanks @ds0008 (#165).



