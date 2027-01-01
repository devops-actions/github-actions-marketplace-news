---
title: Rinvo Text to Speech
date: 2027-01-01 18:52:31 +00:00
tags:
  - Subh10
  - GitHub Actions
draft: false
repo: https://github.com/Subh10/Rinvo-action
marketplace: https://github.com/marketplace/actions/rinvo-text-to-speech
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Rinvo GitHub Action automates the generation of WAV speech files from text using a running Rinvo API. It provides a simple interface to send text to a Rinvo instance, which processes it and returns a generated audio file. The action is designed for use in GitHub Actions workflows to integrate speech synthesis into automated pipelines. Key capabilities include sending text input, specifying output paths, and handling bearer tokens for authentication.
---


Version updated for **https://github.com/Subh10/Rinvo-action** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rinvo-text-to-speech) to find the latest changes.

## Action Summary

The Rinvo GitHub Action automates the generation of WAV speech files from text using a running Rinvo API. It provides a simple interface to send text to a Rinvo instance, which processes it and returns a generated audio file. The action is designed for use in GitHub Actions workflows to integrate speech synthesis into automated pipelines. Key capabilities include sending text input, specifying output paths, and handling bearer tokens for authentication.

## What's Changed

# Rinvo GitHub Action v0.6.0

The first official release of Rinvo's GitHub Action.

Rinvo-action enables developers to generate speech audio directly within GitHub Actions workflows by connecting to a running Rinvo text-to-speech API.

### Features

- Generate WAV speech audio from text in GitHub Actions.
- Connect to an existing Rinvo API endpoint.
- Optional bearer-token authentication.
- Configurable request timeout.
- Configurable output file path.
- Validate API responses and WAV audio.
- Expose the generated audio path as a GitHub Actions output.

### Requirements

A running Rinvo API instance is required. This Action is an API client; it does not install or host the Kokoro model inside GitHub Actions.

### Verification

- Python compilation checks passed.
- Automated unit tests passed.
- GitHub Actions CI passed.

### Main Rinvo project

https://github.com/Subh10/Rinvo

### Licensing

Rinvo source code is licensed under Apache-2.0. See the repository's LICENSE and NOTICE files for licensing information.
