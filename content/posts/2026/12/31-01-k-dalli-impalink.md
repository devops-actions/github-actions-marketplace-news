---
title: Impalink, SAS impact analysis
date: 2026-12-31 01:56:02 +00:00
tags:
  - k-dalli
  - GitHub Actions
draft: false
repo: https://github.com/k-dalli/impalink
marketplace: https://github.com/marketplace/actions/impalink-sas-impact-analysis
version: v1.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Impalink is a GitHub Action that automates SAS impact analysis and data lineage by identifying affected tables and files in pull requests. It helps users ensure data integrity during code changes by providing details on critical links between programs, outputs, and files. The action runs locally on the repository's runner and does not send any confidential data unless configured otherwise.
---


Version updated for **https://github.com/k-dalli/impalink** to version **v1.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/impalink-sas-impact-analysis) to find the latest changes.

## Action Summary

Impalink is a GitHub Action that automates SAS impact analysis and data lineage by identifying affected tables and files in pull requests. It helps users ensure data integrity during code changes by providing details on critical links between programs, outputs, and files. The action runs locally on the repository's runner and does not send any confidential data unless configured otherwise.

## What's Changed

**New: describe a change before coding it.** Open an issue, give it the `impalink` label, and Impalink answers with what to change, then everything that would be affected, with the graph.

- **An exact name** (`dm.sales.amount`) needs no AI, and nothing is sent anywhere.
- **A plain sentence or a document** (Word, PowerPoint, PDF or text) needs AI help: `ai: request`, with your own key. It is off by default. The AI only suggests what to change. A suggestion is kept only if the name exists in your repository and a passage of the request supports it. What is affected next is always computed by Impalink, without AI.

**What is sent to your AI provider with `ai: request`:** the text of the issue and of its documents, the names of your tables, columns and files, and the links between them. No line of code.

**To turn it on:** add the [second workflow](https://github.com/k-dalli/impalink/blob/main/README.md#before-coding-describe-the-change). Your current workflow does not change. If you already use `ai: all`, it also covers requests, but only once you add that second workflow.

**Good to know**
- The AI sees names, not the code: a name such as `TX_A` does not tell it “VAT”.
- In a private repository, add the document to the repository and paste its link, or paste its text. GitHub does not give Actions the files dropped into an issue.
- Images, scanned documents and Excel files are not read.

The license agreement is now also available [in English](https://github.com/k-dalli/impalink/blob/main/LICENSE.en.txt); the French version prevails.

Price and free limit do not change. Documentation in [English](https://github.com/k-dalli/impalink/blob/main/README.md) and [French](https://github.com/k-dalli/impalink/blob/main/README.fr.md).
