---
title: GitHub App Bot User
date: 2026-12-09 07:01:19 +00:00
tags:
  - simbo-actions
  - GitHub Actions
draft: false
repo: https://github.com/simbo-actions/github-app-bot-user
marketplace: https://github.com/marketplace/actions/github-app-bot-user
version: v1.0.7
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  A GitHub Action that retrieves the bot user associated with a GitHub App, including their user ID, login, name, and email. It provides this information as outputs to automate tasks such as setting Git identities or creating commits on behalf of the app, enhancing collaboration in workflows. The action is useful for integrating apps into CI/CD pipelines by ensuring they use the correct Git identity.
---


Version updated for **https://github.com/simbo-actions/github-app-bot-user** to version **v1.0.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-app-bot-user) to find the latest changes.

## Action Summary

A GitHub Action that retrieves the bot user associated with a GitHub App, including their user ID, login, name, and email. It provides this information as outputs to automate tasks such as setting Git identities or creating commits on behalf of the app, enhancing collaboration in workflows. The action is useful for integrating apps into CI/CD pipelines by ensuring they use the correct Git identity.

## What's Changed


### Patch Changes

- 6537a69: Run the action with `runAction` from `@simbo/github-actions-utils`
  ^1.0.2.

  - A failure reports its message followed by one `Caused by:` line for each
    error in its cause chain.
  - The stack trace of a failure appears in the debug log.

- 6537a69: Create the GitHub API client with `@simbo/github-actions-octokit`
  ^1.0.2 instead of an own copy.

  - Requests that hit a rate limit still wait as long as GitHub asks for and are
    retried up to 4 times, with the same warnings.
  - `@actions/github` and `@octokit/plugin-throttling` are no longer direct
    dependencies; the package brings them.


