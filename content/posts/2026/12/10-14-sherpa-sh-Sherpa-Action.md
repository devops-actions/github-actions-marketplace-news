---
title: Sherpa.sh
date: 2026-12-10 14:51:37 +00:00
tags:
  - sherpa-sh
  - GitHub Actions
draft: false
repo: https://github.com/sherpa-sh/Sherpa-Action
marketplace: https://github.com/marketplace/actions/sherpa-sh
version: v1.0.0-alpha.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sherpa.sh is an AI-driven infrastructure automation tool that simplifies deployment by translating developer intent into cloud-native resources. It solves the problem of developers needing to manually configure and manage infrastructure using YAML files, providing a seamless experience by understanding plain English descriptions. Key capabilities include automatic configuration of servers, DNS, SSL certificates, CDN, databases, backups, load balancing, and more, with support for any cloud provider and framework. The action can be integrated into GitHub Actions and the Claude Code CLI for local testing and deployment automation.
---


Version updated for **https://github.com/sherpa-sh/Sherpa-Action** to version **v1.0.0-alpha.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sherpa-sh) to find the latest changes.

## Action Summary

Sherpa.sh is an AI-driven infrastructure automation tool that simplifies deployment by translating developer intent into cloud-native resources. It solves the problem of developers needing to manually configure and manage infrastructure using YAML files, providing a seamless experience by understanding plain English descriptions. Key capabilities include automatic configuration of servers, DNS, SSL certificates, CDN, databases, backups, load balancing, and more, with support for any cloud provider and framework. The action can be integrated into GitHub Actions and the Claude Code CLI for local testing and deployment automation.

## What's Changed

 AI-powered deployments in plain English

  Sherpa transforms any cloud provider into a deployment platform. Just describe what you want and let the AI handle the infrastructure.

  prompt: "Deploy my Next.js app on AWS Lambda with CloudFront CDN"

  ## Highlights

  - **Plain English Infrastructure** - No YAML configs, no Terraform, no DevOps expertise required
  - **Multi-Cloud** - AWS and Cloudflare supported, with more providers coming
  - **GitHub Actions Integration** - Push-to-deploy workflows with memory persistence
  - **Claude Code CLI Support** - Test locally before committing

  ## Supported Features

  | Category | Status |
  |----------|--------|
  | Next.js deployments | ✅ |
  | Static site hosting | ✅ |
  | Serverless functions | ✅ |
  | VM provisioning (EC2) | ✅ |
  | SSL certificates | ✅ |
  | CDN configuration | Partial |

  ## Quick Start

  ```yaml
  - uses: sherpa-sh/sherpa-action@v1.0.0-alpha
    with:
      anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}
      prompt: "Deploy my app to Cloudflare"
    env:
      CLOUDFLARE_API_TOKEN: ${{ secrets.CLOUDFLARE_API_TOKEN }}

  Alpha Notice

  This is an early release. Expect breaking changes and rough edges. We'd love your feedback—please https://github.com/sherpa-sh/sherpa-action/issues or https://discord.com/invite/Pn7N2Wwbjy.
