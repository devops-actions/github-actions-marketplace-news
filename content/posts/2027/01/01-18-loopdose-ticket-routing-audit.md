---
title: Support Ticket Classification Audit by LoopDose
date: 2027-01-01 18:40:02 +00:00
tags:
  - loopdose
  - GitHub Actions
draft: false
repo: https://github.com/loopdose/ticket-routing-audit
marketplace: https://github.com/marketplace/actions/support-ticket-classification-audit-by-loopdose
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action "Support Ticket Classification Audit by LoopDose" automates the comparison of different support ticket routing classifiers, helping users identify the most accurate and cost-effective solution. It compares saved predictions with reviewed queues, including paid retries and human review, and provides a JSON file as input. The action is designed to be user-friendly, requiring no installation or API keys, and can handle up to 10,000 tickets per batch.
---


Version updated for **https://github.com/loopdose/ticket-routing-audit** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/support-ticket-classification-audit-by-loopdose) to find the latest changes.

## Action Summary

The GitHub Action "Support Ticket Classification Audit by LoopDose" automates the comparison of different support ticket routing classifiers, helping users identify the most accurate and cost-effective solution. It compares saved predictions with reviewed queues, including paid retries and human review, and provides a JSON file as input. The action is designed to be user-friendly, requiring no installation or API keys, and can handle up to 10,000 tickets per batch.

## What's Changed

Compare support ticket classifiers by accuracy and cost per correctly routed ticket, including retries and human review. Set a minimum accuracy and find the lowest-cost router that meets it.

Try the built-in four-ticket example, then repeat the audit with a reviewed JSON file generated earlier in the same GitHub Actions job. The action reports the decision and aggregate metrics in the job summary.

Requires Linux, Bash and Python 3.9+. No pip install or LoopDose account required.
