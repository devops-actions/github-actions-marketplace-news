---
title: "HAR Kit (Validate & Redact HAR 1.2)"
date: 2027-01-01 23:58:27 +00:00
tags:
  - "vovanmix-oss"
  - GitHub Actions
draft: false
repo: "https://github.com/vovanmix-oss/har-kit"
marketplace: "https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2"
version: "v0.1.4"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "The GitHub Action `har-kit` is a zero-dependency tool designed to validate and sanitize HAR 1.2 files for Node.js, Bun, Deno, and Web-Standards runtimes. It provides structure-preserving secret redaction and OPSEC hygiene features such as scrubbing sensitive information like authorization headers, cookies, and inline JWTs, while preserving cookie names and security attributes. The action is particularly useful for handling browser traces and ensuring that CI artifacts are safe to upload without exposing sensitive credentials or personal information."
---


Version updated for **https://github.com/vovanmix-oss/har-kit** to version **v0.1.4**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2) to find the latest changes.

## Action Summary

The GitHub Action `har-kit` is a zero-dependency tool designed to validate and sanitize HAR 1.2 files for Node.js, Bun, Deno, and Web-Standards runtimes. It provides structure-preserving secret redaction and OPSEC hygiene features such as scrubbing sensitive information like authorization headers, cookies, and inline JWTs, while preserving cookie names and security attributes. The action is particularly useful for handling browser traces and ensuring that CI artifacts are safe to upload without exposing sensitive credentials or personal information.

## What's Changed

Adds RFC 3927 link-local/IMDS 169.254.x.x and embedded wss:// URL secret redaction, adds --json support to validate/redact with strict exit code 2 for CLI usage/IO/parse errors, ships llms.txt, rebuilds action/cli.mjs, and publishes directly to npm with SLSA provenance.
