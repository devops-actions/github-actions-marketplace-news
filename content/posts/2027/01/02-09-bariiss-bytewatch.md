---
title: "Bytewatch network usage"
date: 2027-01-02 09:17:32 +00:00
tags:
  - "bariiss"
  - GitHub Actions
draft: false
repo: "https://github.com/bariiss/bytewatch"
marketplace: "https://github.com/marketplace/actions/bytewatch-network-usage"
version: "v0.20.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Bytewatch is a macOS/Linux/Windows network bandwidth monitor that provides real-time insights into the apps using your internet connection, including download/upload speeds, usage history, geographic data, and more. It automates tasks such as monitoring internet usage, identifying slow apps, and detecting potential connectivity issues."
---


Version updated for **https://github.com/bariiss/bytewatch** to version **v0.20.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bytewatch-network-usage) to find the latest changes.

## Action Summary

Bytewatch is a macOS/Linux/Windows network bandwidth monitor that provides real-time insights into the apps using your internet connection, including download/upload speeds, usage history, geographic data, and more. It automates tasks such as monitoring internet usage, identifying slow apps, and detecting potential connectivity issues.

## What's Changed

## Traffic accuracy

- The traffic map now shows the latest sample when several updates arrive within a second. An idle sample clears the live rate.
- IPv4 addresses and their IPv6-mapped equivalents share one peer entry, with byte counts and ports preserved.
- Replay pauses while you inspect a connection. Historical connections no longer offer a live route trace.
- History excludes future minutes after a clock change and counts each VPN minute once. Empty history files no longer extend report coverage.

## Alerts and network changes

- Clicking or dismissing an alert now follows the original event even if a new card arrives while the mouse is down. Grouped notifications open the correct app.
- Upload alerts track each app independently. A second spike that starts during the cooldown can trigger an alert once the cooldown expires.
- With automatic public IP refresh enabled, network changes during a lookup trigger one follow-up check for the latest network.

## Small window

- Reordering uses the final drop position. Dropping outside the list or on an unselected app cancels the move.
- On macOS, the picker follows the small window when moving between displays.

