---
title: BOLA / IDOR, SSRF & OAuth 2.1 / JWT Security Gate
date: 2026-12-30 02:18:16 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/bola-ssrf-oauth-gate
marketplace: https://github.com/marketplace/actions/bola-idor-ssrf-oauth-2-1-jwt-security-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `bola-ssrf-oauth-gate` audits API security best practices for various frameworks, including Express, Fastify, Next.js, NestJS, FastAPI, Django, Flask, Spring Boot, Go Gin/Echo, and ASP.NET Core. It checks for vulnerabilities such as BOLA/IDOR, SSRF, OAuth 2.1/PKCE, JWT, CORS, open redirect, and CSRF, providing detailed output in SARIF format and a JSON file with SHA-256 hashes. The action runs locally without dependencies and does not collect any personal data or send network requests.
---


Version updated for **https://github.com/datadock-labs/bola-ssrf-oauth-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bola-idor-ssrf-oauth-2-1-jwt-security-gate) to find the latest changes.

## Action Summary

The GitHub Action `bola-ssrf-oauth-gate` audits API security best practices for various frameworks, including Express, Fastify, Next.js, NestJS, FastAPI, Django, Flask, Spring Boot, Go Gin/Echo, and ASP.NET Core. It checks for vulnerabilities such as BOLA/IDOR, SSRF, OAuth 2.1/PKCE, JWT, CORS, open redirect, and CSRF, providing detailed output in SARIF format and a JSON file with SHA-256 hashes. The action runs locally without dependencies and does not collect any personal data or send network requests.

## What's Changed

Offline OWASP API1/API7 BOLA/IDOR, SSRF & OAuth 2.1 / JWT security gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-bola-ssrf-oauth-gate.html
- Support: https://datadock-labs.github.io/support.html
