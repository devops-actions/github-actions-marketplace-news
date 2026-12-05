---
title: Classroom to sheets integration
date: 2026-12-05 06:46:23 +00:00
tags:
  - SPGC
  - GitHub Actions
draft: false
repo: https://github.com/SPGC/ClassroomToSheetsIntegration
marketplace: https://github.com/marketplace/actions/classroom-to-sheets-integration
version: v0.1.0marketplace
dependentsNumber: "?"
actionType: Docker
actionSummary: |
  This GitHub Action integrates Google Sheets with GitHub Classroom to automatically send assignment results. It requires setting up API credentials and sharing the sheet with the service account, then using it in a GitHub Actions workflow to update the sheet based on task results from Graders like `classroom-resources/autograding-command-grader@v1`. The action automates the process of updating Google Sheets with student scores and automatically detects and creates columns for each graded task.
---


Version updated for **https://github.com/SPGC/ClassroomToSheetsIntegration** to version **v0.1.0marketplace**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/classroom-to-sheets-integration) to find the latest changes.

## Action Summary

This GitHub Action integrates Google Sheets with GitHub Classroom to automatically send assignment results. It requires setting up API credentials and sharing the sheet with the service account, then using it in a GitHub Actions workflow to update the sheet based on task results from Graders like `classroom-resources/autograding-command-grader@v1`. The action automates the process of updating Google Sheets with student scores and automatically detects and creates columns for each graded task.

## What's Changed

First working version with basic functionality
