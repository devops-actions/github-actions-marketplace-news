---
title: Bytewatch network usage
date: 2027-01-01 09:59:41 +00:00
tags:
  - bariiss
  - GitHub Actions
draft: false
repo: https://github.com/bariiss/bytewatch
marketplace: https://github.com/marketplace/actions/bytewatch-network-usage
version: v0.14.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Bytewatch monitors network usage of applications in real-time, providing detailed information on download/upload speeds, traffic charts, app connections, countries, networks, latency, ports, VPN status, and data limits. It offers local history and alerts for new apps, long uploads, port openings, VPN use, country reach, and daily data limits.
---


Version updated for **https://github.com/bariiss/bytewatch** to version **v0.14.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bytewatch-network-usage) to find the latest changes.

## Action Summary

Bytewatch monitors network usage of applications in real-time, providing detailed information on download/upload speeds, traffic charts, app connections, countries, networks, latency, ports, VPN status, and data limits. It offers local history and alerts for new apps, long uploads, port openings, VPN use, country reach, and daily data limits.

## What's Changed

## Follow a connection

Click an app, switch to **Map** and pick a country to see just that app’s connections there. Open a connection in **Network Inspector** for the address, port, network, traffic and first and last observations. Press Esc to return to the filtered list.

- Double-click the map to zoom, or use **+**, **−** and **0**. Switch between downloads, uploads and total traffic. Hover over a country for its share.
- Live lists hold their order while you point at a row. If that row disappears, the next app won’t take the click.

## Customize the macOS menu

Show, hide or reorder sections in **Settings → Menu bar panel**. Hover over the graph for the time, rates and busiest identified app. Click an app to open its connections. The public IP shortcut uses a recent cached result and masks the address by default.

## Two optional features

- **Small window** can switch profiles based on recent VPN traffic, a metered or mobile connection, an external display or unmetered Wi-Fi. Bytewatch does not read Wi-Fi names.
- **Settings → Timeline** can track possible internet outages, DNS delays and VPN route changes. It shows daily availability for the last seven measured days in the current window. Monitoring checks Cloudflare and, if needed, Google, and times a system DNS lookup for example.com. Privacy mode pauses the checks.

Both features start off. [Read how the checks work](https://github.com/bariiss/bytewatch/blob/v0.14.0/README.md#outage-monitoring).

**Full changelog** [v0.13.1 to v0.14.0](https://github.com/bariiss/bytewatch/compare/v0.13.1...v0.14.0)

