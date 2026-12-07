---
title: Classroom to sheets integration
date: 2026-12-07 07:01:06 +00:00
tags:
  - SPGC
  - GitHub Actions
draft: false
repo: https://github.com/SPGC/ClassroomToSheetsIntegration
marketplace: https://github.com/marketplace/actions/classroom-to-sheets-integration
version: v0.1.0
dependentsNumber: "?"
actionType: Docker
actionSummary: |
  This GitHub Action integrates GitHub Classroom assignments with Google Sheets, automating the process of updating grade results directly into a Google Sheet. It uses service account credentials and secrets to authenticate with Google Sheets API, enabling real-time updates of students' grades based on their performance in GitHub Classroom tasks. The action is designed to support multiple grading tools through task ID configuration and can adapt to changes in task names over time by automatically adjusting the sheet structure.
---


Version updated for **https://github.com/SPGC/ClassroomToSheetsIntegration** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/classroom-to-sheets-integration) to find the latest changes.

## Action Summary

This GitHub Action integrates GitHub Classroom assignments with Google Sheets, automating the process of updating grade results directly into a Google Sheet. It uses service account credentials and secrets to authenticate with Google Sheets API, enabling real-time updates of students' grades based on their performance in GitHub Classroom tasks. The action is designed to support multiple grading tools through task ID configuration and can adapt to changes in task names over time by automatically adjusting the sheet structure.

## What's Changed

- Updated comments (bf17880)
- Updated .dockerignore (498a6f7)
- Updated readme (bbb6b5a)
- Changed dockerfile to docker pull (8c8584b)
- Changed dockerfile to docker pull (23fa131)
- Fixed inputs (844c583)
- Merge pull request #5 from SPGC/using-result-base64-string (042d99f)
- Fixed input name (92dd201)
- Merge pull request #4 from SPGC/using-result-base64-string (79dad97)
- Code cleanup and fix bug with empty env variables (b474731)
