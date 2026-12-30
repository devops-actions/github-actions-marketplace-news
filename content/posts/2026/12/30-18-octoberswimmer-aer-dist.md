---
title: Run AER Tests
date: 2026-12-30 18:09:24 +00:00
tags:
  - octoberswimmer
  - GitHub Actions
draft: false
repo: https://github.com/octoberswimmer/aer-dist
marketplace: https://github.com/marketplace/actions/run-aer-tests
version: v1.6.51
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the execution of Apex tests locally using the `aer` tool. It supports running unit tests, executing anonymous Apex code, and stepping through Apex logic in an interactive debugger. The action helps developers quickly test their Apex applications without needing access to Salesforce orgs or APIs.
---


Version updated for **https://github.com/octoberswimmer/aer-dist** to version **v1.6.51**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-aer-tests) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of Apex tests locally using the `aer` tool. It supports running unit tests, executing anonymous Apex code, and stepping through Apex logic in an interactive debugger. The action helps developers quickly test their Apex applications without needing access to Salesforce orgs or APIs.

## What's Changed

Version v1.6.51

- Report An Inline Query Locator's Access Failure As Its First Bind

- Require Company On Lead Inserts

- Refuse The Same Record Twice In One Insert Or Upsert

- Refuse Records Without An Id In The `Map<Id, SObject>` Constructor

- Report A Subclass's Bare Read Of A Private Superclass Field

- Raise `FinalException` On Changes To Read-Only Trigger Records

- Return Whether The Set Changed From `Set.addAll`

- Find No Record In A Set After Its Fields Change

- Raise `CalloutException` For A Request Without An Endpoint

- Deliver Platform Events Published By Anonymous Apex In `aer exec`

- Start Each Asynchronous Job With Initial Static Variables

- Roll Back A Failed Queueable's Work Before Its Finalizer Runs

- Log Failed Batch Scopes

- Refuse Callouts From Async Jobs That May Not Make Them

- Stop The Debugger On An Exception That Ends An Async Job

- Stop On A Breakpoint In A One-Statement Loop Body On Every Iteration

- Stop Once On A Breakpoint At A Line A Step Stopped At

- Read An Enclosing Class's Field Over A Private Superclass Field
