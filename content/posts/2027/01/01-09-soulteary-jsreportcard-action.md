---
title: JavaScript TypeScript Report Card
date: 2027-01-01 09:40:08 +00:00
tags:
  - soulteary
  - GitHub Actions
draft: false
repo: https://github.com/soulteary/jsreportcard-action
marketplace: https://github.com/marketplace/actions/javascript-typescript-report-card
version: v1.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The JavaScript / TypeScript Report Card GitHub Action is a tool that analyzes the quality of JavaScript and TypeScript projects. It uses ESLint, typescript-eslint, Prettier, and the TypeScript Compiler API to generate JSON, Markdown, and self-contained SVG badges locally without relying on hosted analysis services. The action supports both standard and typed analysis modes and provides options for customizing badge labels, configuration modes, and commit behavior.
---


Version updated for **https://github.com/soulteary/jsreportcard-action** to version **v1.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/javascript-typescript-report-card) to find the latest changes.

## Action Summary

The JavaScript / TypeScript Report Card GitHub Action is a tool that analyzes the quality of JavaScript and TypeScript projects. It uses ESLint, typescript-eslint, Prettier, and the TypeScript Compiler API to generate JSON, Markdown, and self-contained SVG badges locally without relying on hosted analysis services. The action supports both standard and typed analysis modes and provides options for customizing badge labels, configuration modes, and commit behavior.

## What's Changed

## Changes

- Update the Go toolchain to 1.27.5 and pin Go Report Card v1.1.8.
- Share the read-only CI checks between branch builds and tagged releases. Only the default branch writes the report badge.
- Update the default analyzer runtime to Node.js 24 and refresh globals, Prettier and typescript-eslint.

[Full comparison](https://github.com/soulteary/jsreportcard-action/compare/v1.1.1...v1.1.2)

