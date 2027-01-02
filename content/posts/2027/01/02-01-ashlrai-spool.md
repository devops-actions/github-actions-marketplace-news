---
title: "Spool checks"
date: 2027-01-02 01:24:12 +00:00
tags:
  - "ashlrai"
  - GitHub Actions
draft: false
repo: "https://github.com/ashlrai/spool"
marketplace: "https://github.com/marketplace/actions/spool-checks"
version: "v0.1.62"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Spool is an open-source tool that automates the process of creating and testing software. It simplifies bug fixing by automatically selecting a suitable worker, evaluating fixes, and providing a Git patch for review. This action helps streamline the development workflow, reducing the time and effort required to address bugs effectively."
---


Version updated for **https://github.com/ashlrai/spool** to version **v0.1.62**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/spool-checks) to find the latest changes.

## Action Summary

Spool is an open-source tool that automates the process of creating and testing software. It simplifies bug fixing by automatically selecting a suitable worker, evaluating fixes, and providing a Git patch for review. This action helps streamline the development workflow, reducing the time and effort required to address bugs effectively.

## What's Changed

Spool turns the coding agents, models and computers you already have into one team. You can move the Leader chat to keep your work in view and check your limits from the desktop companion.

## Get it

| System | App | Command line |
| --- | --- | --- |
| Mac, Apple chip | [Spool.app](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-aarch64-apple-darwin.dmg) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-aarch64-apple-darwin) |
| Mac, Intel | [Spool.app](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-x86_64-apple-darwin.dmg) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-x86_64-apple-darwin) |
| Windows, x64 | [Setup](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-x86_64-pc-windows-msvc-setup.exe) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-x86_64-pc-windows-msvc.exe) |
| Windows, Arm | [Setup](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-aarch64-pc-windows-msvc-setup.exe) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-aarch64-pc-windows-msvc.exe) |
| Debian and Ubuntu, x64 | [.deb](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-x86_64-unknown-linux-gnu.deb) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-x86_64-unknown-linux-gnu) |
| Debian and Ubuntu, Arm | [.deb](https://github.com/ashlrai/spool/releases/download/v0.1.62/Spool-v0.1.62-aarch64-unknown-linux-gnu.deb) | [spool](https://github.com/ashlrai/spool/releases/download/v0.1.62/spool-v0.1.62-aarch64-unknown-linux-gnu) |

For the command line alone, one line is enough, also to update:

```sh
curl -fsSL https://spoolsf.com/install.sh | sh
```

On Windows it is `irm https://spoolsf.com/install.ps1 | iex`.

To update the app, put the new one in the place of the old one, or [let Spool do it](https://github.com/ashlrai/spool/blob/v0.1.62/docs/releases.md#keep-spool-up-to-date). Your pool, limits and jobs stay. Your system may ask before it opens the app: [what to do then](https://github.com/ashlrai/spool/blob/v0.1.62/docs/releases.md#open-the-app-for-the-first-time).

## New

- **Move and resize Leader.** Open the chat from its avatar. Drag the title to move it or an edge to resize it. With the corner grip selected, use the arrow keys to resize, hold Shift with the arrows to move, or press Home to reset.
- **Check your resource pool.** Open the arrow beside the companion status to see how many limits you have and the lowest percentage left. The meter disappears when the reading expires.
- **Follow the team mailbox.** When your team shares its mailbox, the open Shared memory view refreshes as local messages arrive.

## Repaired

- Replies in the local mailbox keep their place when the clock moves back.
- If you run `adapters/offers.py` by hand, it tells you whether the Claude labels were invalid JSON or the input was cut short.
- The tool catalog now makes clear that Spool Cloud is a paid private beta and requires an invitation.

[Read the docs](https://github.com/ashlrai/spool/tree/v0.1.62/docs) or [talk to us on Discord](https://discord.gg/rtBcPuDJxG).

---

Built from ashlrai/spool@6722ee423c430eb884486b50de8facdb48a468d2.

[Verify the downloads](https://github.com/ashlrai/spool/blob/6722ee423c430eb884486b50de8facdb48a468d2/docs/releases.md) before installing. This build has GitHub provenance. It has no Developer ID notarization or Authenticode signature. Spool can update supported installations from verified GitHub releases. [Update requirements](https://github.com/ashlrai/spool/blob/6722ee423c430eb884486b50de8facdb48a468d2/docs/releases.md#keep-spool-up-to-date).
