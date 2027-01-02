---
title: "AIVoiceDB ElevenLabs voice ID audit"
date: 2027-01-02 00:02:22 +00:00
tags:
  - "aivoicedb"
  - GitHub Actions
draft: false
repo: "https://github.com/aivoicedb/dec31-audit-action"
marketplace: "https://github.com/marketplace/actions/aivoicedb-elevenlabs-voice-id-audit"
version: "v1.4.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action audits voice IDs in code, configurations, and workflow exports on pull requests. It flags hardcoded voice IDs, especially Adam and Bella, for manual review. The action uses Node 24 and checks local text files up to 2 MiB offline without uploading or editing them. It also warns about potential deprecated models from OpenAI, Cartesia, and Retell, but does not fail the check."
---


Version updated for **https://github.com/aivoicedb/dec31-audit-action** to version **v1.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aivoicedb-elevenlabs-voice-id-audit) to find the latest changes.

## Action Summary

This GitHub Action audits voice IDs in code, configurations, and workflow exports on pull requests. It flags hardcoded voice IDs, especially Adam and Bella, for manual review. The action uses Node 24 and checks local text files up to 2 MiB offline without uploading or editing them. It also warns about potential deprecated models from OpenAI, Cartesia, and Retell, but does not fail the check.

## What's Changed

- Warns about OpenAI, Cartesia and Retell speech models and voices with a shutdown date. These are warnings only. Set `strict: 'true'` to fail on them.
- New `sarif-file` input writes a SARIF 2.1.0 file for GitHub Code Scanning.
- New `other-providers` output with the number of matches.
- The `report`, `phone` and job summary features work as before and now include the new matches.

The bundled scanner is version 1.6.0. It reads text patterns, so a model name quoted in a sentence can occasionally be flagged.

