---
title: mabl change validation
date: 2026-12-31 09:45:37 +00:00
tags:
  - mablhq
  - GitHub Actions
draft: false
repo: https://github.com/mablhq/change-validation-action
marketplace: https://github.com/marketplace/actions/mabl-change-validation
version: v1.1.9
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates validation of changes across different stages of your workflow using Mabl. It checks your code against predefined policies, ensuring that any changes pass certain tests before being deployed. The action sends necessary information to Mabl, including the policy file and details about the changes, which helps in identifying potential issues early in the development cycle.
---


Version updated for **https://github.com/mablhq/change-validation-action** to version **v1.1.9**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mabl-change-validation) to find the latest changes.

## Action Summary

This GitHub Action automates validation of changes across different stages of your workflow using Mabl. It checks your code against predefined policies, ensuring that any changes pass certain tests before being deployed. The action sends necessary information to Mabl, including the policy file and details about the changes, which helps in identifying potential issues early in the development cycle.

## What's Changed

Use `@v1` to stay on the newest 1.x release.

[CHANGELOG.md](https://github.com/mablhq/change-validation-action/blob/v1.1.9/CHANGELOG.md)

## 1.1.9

- With `comment: true`, the job now ends once the requested checks have their results when no impact analysis is coming: the stage runs no impacted tests, mabl refused the pull request's mabl branch, or the analysis failed. Before, it ran until `comment-wait-minutes`, though the comment was already final.

## 1.1.8

- With `comment: true`, the action now also waits for checks that the mabl GitHub App or another workflow requested on the same pull request. Before, it stopped once its own checks finished, so the comment could keep showing the others as running. The job can run longer, still up to `comment-wait-minutes`.
- With `comment: true`, a comment's stage request mabl took (`accepted` or `duplicate`) keeps the pull request's comment current for up to `comment-wait-minutes`, as a push's does. The comment used to stay at the result before the request, so a test mabl's agent updated on request still showed as failed after its run passed. If your workflow follows a comment's request with a second step that has `send: false`, remove one of the two waits: together they can outlast the job's `timeout-minutes`, and steps after the first start only when its wait ends.


