---
title: SonarQube OIDC Authentication
date: 2026-12-10 14:49:27 +00:00
tags:
  - SonarSource
  - GitHub Actions
draft: false
repo: https://github.com/SonarSource/sonarqube-auth-action
marketplace: https://github.com/marketplace/actions/sonarqube-oidc-authentication
version: v1.2.0
dependentsNumber: "187"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of authenticating with SonarQube Cloud during a workflow run without storing any secrets. It uses ephemeral OAuth tokens provided by GitHub Actions to securely authenticate and analyze code in SonarQube Cloud, ensuring that no sensitive information is exposed or stored. The action simplifies the setup by exporting an environment variable `SONAR_TOKEN` for use with the SonarQube scan action, thereby eliminating the need for additional configuration or secrets.
---


Version updated for **https://github.com/SonarSource/sonarqube-auth-action** to version **v1.2.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **187** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sonarqube-oidc-authentication) to find the latest changes.

## Action Summary

This GitHub Action automates the process of authenticating with SonarQube Cloud during a workflow run without storing any secrets. It uses ephemeral OAuth tokens provided by GitHub Actions to securely authenticate and analyze code in SonarQube Cloud, ensuring that no sensitive information is exposed or stored. The action simplifies the setup by exporting an environment variable `SONAR_TOKEN` for use with the SonarQube scan action, thereby eliminating the need for additional configuration or secrets.

## What's Changed

## What's Changed
* SC-60293 Support AU region in SonarQube auth action by @sarath-nair-sonarsource in https://github.com/SonarSource/sonarqube-auth-action/pull/11

**Full Changelog**: https://github.com/SonarSource/sonarqube-auth-action/compare/v1.1.0...v1.2.0

