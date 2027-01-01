---
title: Symfony Security Auditor
date: 2027-01-01 18:19:58 +00:00
tags:
  - vinceAmstoutz
  - GitHub Actions
draft: false
repo: https://github.com/vinceAmstoutz/symfony-security-auditor
marketplace: https://github.com/marketplace/actions/symfony-security-auditor
version: 1.24.3
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  **Summary:** The Symfony Security Auditor is an AI-powered security auditor designed to catch application-level flaws that traditional static analysis and dependency scanning tools miss. It uses adversarial agents to simulate attacks and reviewer agents to filter false positives, providing a comprehensive report in various formats. This action automates the process of identifying vulnerabilities by running alongside SAST tools, covering business logic, authorization, and multi-file attack chains.
---


Version updated for **https://github.com/vinceAmstoutz/symfony-security-auditor** to version **1.24.3**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/symfony-security-auditor) to find the latest changes.

## Action Summary

**Summary:** The Symfony Security Auditor is an AI-powered security auditor designed to catch application-level flaws that traditional static analysis and dependency scanning tools miss. It uses adversarial agents to simulate attacks and reviewer agents to filter false positives, providing a comprehensive report in various formats. This action automates the process of identifying vulnerabilities by running alongside SAST tools, covering business logic, authorization, and multi-file attack chains.

## What's Changed

## Bugfixes 🐛

- On GitHub Actions, an audit that saves its report to a file no longer lists each finding with its type, file and line in the log of the run, which anyone can read on a public repository. The log keeps the progress, the number of findings and the errors ([#847](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/847)) by @vinceAmstoutz
- With an OpenAI or a Gemini API key, `init` and the newer-model notice offer only the models the provider's bridge runs. By default `init` no longer writes `gpt-6.1-sol-healthcare` or `gemini-helium`, on which every audit failed ([#848](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/848)) by @vinceAmstoutz
- With an Anthropic API key, `init` and the newer-model notice offer only the Claude models the Anthropic bridge runs. They no longer offer `claude-fable-5-2`, `claude-opus-5-6` or `claude-sonnet-5-6`, on which every audit failed. `init` suggests `claude-opus-5-5` again ([#846](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/846)) by @vinceAmstoutz
- A class that implements `CoverageRecorderInterface` with its one method, `recordCoverage()`, loads again instead of failing on the four methods 1.13.0 added to this covered extension point. One written since then also implements `RecoverableFindingRecorderInterface` (`@internal`, outside the BC promise): without it, `#[Override]` on those four fails and their findings no longer arrive ([#839](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/839)) by @vinceAmstoutz
- An audit on a Claude subscription (`claudecode`) no longer leaves the audited code in the session files of Claude Code. This needs version 2.0.63 or later: with an older `claude` the audit now fails, so update it first. To remove what earlier audits left, delete the folders of `~/.claude/projects` whose name contains `symfony-security-auditor-cli-` ([#842](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/842)) by @vinceAmstoutz
- An audit on a Claude or ChatGPT subscription (`claudecode`, `codex`) no longer puts the audited code in the logs and in its error message when the CLI times out or cannot start. A call that timed out is always retried after the usual short wait: words of the prompt no longer lengthen the wait or prevent the retry ([#849](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/849), [#853](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/853)) by @vinceAmstoutz
- The GitHub Action runs the audit when its `output` input is empty or names a file that does not exist yet, instead of failing with exit code `2` before the audit starts ([#844](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/844)) by @vinceAmstoutz
- The GitHub Action leaves `findings-count`, `highest-severity`, `grade` and `complete` empty when the audit wrote no report, instead of reading them from an earlier or committed file at `output` ([#850](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/850)) by @vinceAmstoutz

## Performance Improvements 🚀

- Code slicing (`audit.code_slicing.enabled`, on under the `fast` profile) is two to three times faster on files with accents or other non-ASCII text. Two kinds of line change: one where a combining mark, an emoji modifier or a zero-width joiner follows a security keyword is now kept and one with a zero-width space inside a keyword is left out ([#836](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/836), [#851](https://github.com/vinceAmstoutz/symfony-security-auditor/pull/851)) by @vinceAmstoutz

**Full Changelog**: https://github.com/vinceAmstoutz/symfony-security-auditor/compare/1.24.2...1.24.3

