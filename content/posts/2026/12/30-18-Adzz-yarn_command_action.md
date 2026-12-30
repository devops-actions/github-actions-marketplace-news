---
title: Run a yarn or npm command
date: 2026-12-30 18:10:10 +00:00
tags:
  - Adzz
  - GitHub Actions
draft: false
repo: https://github.com/Adzz/yarn_command_action
marketplace: https://github.com/marketplace/actions/run-a-yarn-or-npm-command
version: v3.0.1
dependentsNumber: "51"
actionType: Docker
actionSummary: |
  This GitHub Action automates the process of running commands defined in a `package.json` file, such as `yarn test` or `npm test`, by installing necessary packages if they are not already installed. It supports using either Yarn or npm and can be configured to run specific scripts within the `package.json`. The action is designed to handle Jest tests effectively and can also be used for linting tasks before running tests.
---


Version updated for **https://github.com/Adzz/yarn_command_action** to version **v3.0.1**.

- This action is used across all versions by **51** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-a-yarn-or-npm-command) to find the latest changes.

## Action Summary

This GitHub Action automates the process of running commands defined in a `package.json` file, such as `yarn test` or `npm test`, by installing necessary packages if they are not already installed. It supports using either Yarn or npm and can be configured to run specific scripts within the `package.json`. The action is designed to handle Jest tests effectively and can also be used for linting tasks before running tests.

## What's Changed

- Merge pull request #15 from Adzz/yarn-berry (b340c0b)
- Support yarn 2 and up (9097db2)
- Merge pull request #14 from Adzz/node-22 (58790e3)
- Bump node to 22.24.0 (1d7b035)
- Bump node version (ad5d559)
- Official V1 launch (56ed36b)
- Make the command required as that seems sensible (34cda1f)
- Make it a generic command action (2a23fc4)
- Make entrypoint executable (3b2a07d)
- initial test (937e686)
