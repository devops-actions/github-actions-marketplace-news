---
title: shipall - ship a game to every store
date: 2026-12-12 01:19:45 +00:00
tags:
  - zydziupolska-cmyk
  - GitHub Actions
draft: false
repo: https://github.com/zydziupolska-cmyk/shipall
marketplace: https://github.com/marketplace/actions/shipall-ship-a-game-to-every-store
version: v0.3.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `shipall` is a tool designed to automate the process of uploading game builds to multiple platforms, including Steam, itch.io, Xbox, and Google Play. It streamlines the release workflow by allowing developers to specify build configurations in a YAML file and then executing automated scripts to push these builds to various stores without manual intervention. The action handles each platform's specific requirements, such as setting up credentials, uploading files, and managing game releases on those platforms.
---


Version updated for **https://github.com/zydziupolska-cmyk/shipall** to version **v0.3.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shipall-ship-a-game-to-every-store) to find the latest changes.

## Action Summary

`shipall` is a tool designed to automate the process of uploading game builds to multiple platforms, including Steam, itch.io, Xbox, and Google Play. It streamlines the release workflow by allowing developers to specify build configurations in a YAML file and then executing automated scripts to push these builds to various stores without manual intervention. The action handles each platform's specific requirements, such as setting up credentials, uploading files, and managing game releases on those platforms.

## What's Changed

shipall now ships to Google Play.

- New `play` store: uploads your .aab to a test track (internal by default), then `shipall promote` releases the same version code to production, with an optional staged rollout.
- Signs in with a Google Cloud service account (GOOGLE_PLAY_SERVICE_ACCOUNT: the JSON or a path to it).
- Skips the upload when the same build is already on the track.
- Errors explain the usual Play Console setup problems (API not enabled, app still a draft, version code already used, missing permissions).

First real use: Phase (Flutter game) went to internal testing and then to production on Google Play, and to itch.io, with two commands.

Install: `npm i -g shipall` · GitHub Action: `uses: zydziupolska-cmyk/shipall@v0.3`
