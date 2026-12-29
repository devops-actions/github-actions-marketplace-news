---
title: Set up crab
date: 2026-12-29 11:54:06 +00:00
tags:
  - crabtalk
  - GitHub Actions
draft: false
repo: https://github.com/crabtalk/crabtalk
marketplace: https://github.com/marketplace/actions/set-up-crab
version: v0.2.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of building, testing, deploying, and calling applications (apps) using the CrabTalk platform. It simplifies the development of AI-driven apps by allowing users to define apps in plain words and have them automatically deployed and accessible via ChatGPT, Claude, Cursor, and other AI platforms. The action handles hosting, storage, sign-in, secrets, and scheduling, making it easy for developers to build and deploy apps with minimal setup and configuration.
---


Version updated for **https://github.com/crabtalk/crabtalk** to version **v0.2.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-crab) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building, testing, deploying, and calling applications (apps) using the CrabTalk platform. It simplifies the development of AI-driven apps by allowing users to define apps in plain words and have them automatically deployed and accessible via ChatGPT, Claude, Cursor, and other AI platforms. The action handles hosting, storage, sign-in, secrets, and scheduling, making it easy for developers to build and deploy apps with minimal setup and configuration.

## What's Changed

crab auth login is the one way to sign in, and a deploy prints a link for a person to approve and exits; crab deploy --yes goes live at once when your key may deploy, and prints the same link when it may not.

### Changed

- crab auth login makes this computer's key and exits after printing its link; run crab auth status after the approval to finish. The --device and --name flags are removed, and --key-name works without --device
- crab auth login no longer opens a personal session, so creating organizations and keys and setting spending limits are done on crabtalk.ai
- crab deploy and crab remix print the approval link and exit instead of waiting; crab request CODE --wait follows the deploy and prints how each service ended
- crab deploy --yes prints the approval link when the key lacks deployments:write, in place of failing
- crab ls takes an account, as crab ls acme, and asks Cloud once; its JSON gives each service's status in place of stopped
- crab stop, crab start and crab rm with no name act on the account [image] name names, and crab rm with no name always asks
- crab remix deploys into the account crab.remix.toml names, and crab secret request takes owner/name
- crab context add and CRAB_TOKEN need only a key and act for the person whose it is; --user, CRAB_ORG and CRAB_USER are removed
- --org is taken only by crab secret resource; an organization has no keys of its own, and its billing is on crabtalk.ai
- crabtalk-sdk: Client::list takes an account and answers Owned, and Client::user reads a person's profile
- crabtalk-sdk: ask_login takes the key's name and replaces ask_agent_login
- A tool without access is private, in place of internal: the account running the service and its members call it, and everyone else gets a 404. A tool's access is private, public or anonymous; images that say internal keep running
- The local node's MCP tools have titles
- The services moved to github.com/crabtalk/apps

### Fixed

- crab build and crab deploy work from inside a service's folder in a Cargo workspace

