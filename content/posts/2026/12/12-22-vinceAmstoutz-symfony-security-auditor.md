---
title: Symfony Security Auditor
date: 2026-12-12 22:43:19 +00:00
tags:
  - vinceAmstoutz
  - GitHub Actions
draft: false
repo: https://github.com/vinceAmstoutz/symfony-security-auditor
marketplace: https://github.com/marketplace/actions/symfony-security-auditor
version: 1.24.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action, Symfony Security Auditor, is an AI-powered tool designed to identify security flaws in Symfony applications that traditional static analysis tools cannot detect. It employs an adversarial "Attacker" and "Reviewer" mechanism to perform a multi-agent audit, targeting application-level logic flaws that SAST tools may miss. The auditor supports various output formats including console, JSON, SARIF, HTML, and Markdown, providing users with a comprehensive report on detected vulnerabilities.
---


Version updated for **https://github.com/vinceAmstoutz/symfony-security-auditor** to version **1.24.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/symfony-security-auditor) to find the latest changes.

## Action Summary

This GitHub Action, Symfony Security Auditor, is an AI-powered tool designed to identify security flaws in Symfony applications that traditional static analysis tools cannot detect. It employs an adversarial "Attacker" and "Reviewer" mechanism to perform a multi-agent audit, targeting application-level logic flaws that SAST tools may miss. The auditor supports various output formats including console, JSON, SARIF, HTML, and Markdown, providing users with a comprehensive report on detected vulnerabilities.

## What's Changed

## New Features ✨

- `doctor` names, on a highlighted `[NEW]` line, a newer release of each configured model's family when the pricing catalog lists one, with how its input price compares, so an upgrade is a choice you make in `config.yaml`. It skips previews, dated snapshots, models of another family and catalog ids that are not plain model ids ([#791](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/791), [#796](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/796)) by @vinceAmstoutz
- `audit:run` names the same newer releases in one line on stderr before an interactive run whose report a person reads (console, executive, HTML or Markdown), at most once a week and each release once; `notify_new_models: false` stops these notices ([#791](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/791)) by @vinceAmstoutz
- An audit reports a project whose `composer.json` allows only PHP versions past their security support as a `critical` `unsupported_php_version` finding, read from `config.platform.php` or else `require.php` and checked against the PHP release calendar the auditor ships, without a model call. It counts toward the risk score and `audit.fail_on` like any finding; `audit.excluded_types` or a baseline mutes it ([#795](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/795)) by @vinceamstoutz-github-ai-bot

## Core 🧱

- `init` names only `0` when it refuses an instance name the config file cannot be read back with ([#792](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/792)) by @vinceAmstoutz

- `symfony/yaml` 7.4.26 or 8.1.14 is now the minimum and `symfony/yaml` 8.0 is no longer supported ([#792](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/792)) by @vinceAmstoutz

**Full Changelog**: https://github.com/vinceAmstoutz/symfony-security-auditor/compare/1.23.0...1.24.0

