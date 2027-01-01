---
title: rsGuard
date: 2027-01-01 09:54:27 +00:00
tags:
  - Revengesuzuki
  - GitHub Actions
draft: false
repo: https://github.com/Revengesuzuki/rsGuard
marketplace: https://github.com/marketplace/actions/rsguard
version: v3.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  rsGuard automates the detection and hiding of malicious commands in pull requests, repository issues, and discussions. It helps prevent software vulnerabilities by flagging potentially harmful code execution attempts. rsGuard uses predefined rules to identify dangerous actions without relying on AI or external APIs, ensuring robust protection against malware and similar threats.
---


Version updated for **https://github.com/Revengesuzuki/rsGuard** to version **v3.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rsguard) to find the latest changes.

## Action Summary

rsGuard automates the detection and hiding of malicious commands in pull requests, repository issues, and discussions. It helps prevent software vulnerabilities by flagging potentially harmful code execution attempts. rsGuard uses predefined rules to identify dangerous actions without relying on AI or external APIs, ensuring robust protection against malware and similar threats.

## What's Changed

rsGuard now looks at a whole project before you open it. A "coding test" from a recruiter, or a repository with a fix, can be the trap itself: opening the folder in an editor is enough to start a program.

```bash
npx --allow-git=root github:Revengesuzuki/rsGuard repo owner/name
npx --allow-git=root github:Revengesuzuki/rsGuard folder my-project
```

`repo` reads a repository without cloning it, and `folder` reads a project on your computer. Both list what starts by itself when you open the folder, install, build or test it, use Git or start an AI assistant in it, with the file and the line. What looks like an attack stands on top. They run nothing, write nothing and follow no link. Nothing found does not mean that a project is safe.

On 1,249 packages from npm and PyPI nothing was called an attack. On 1,219 repositories, picked because they start something, 14 were, and eight of these carry a real attack. [How that was measured](https://github.com/Revengesuzuki/rsguard/blob/refs/tags/v3.0.0/docs/accuracy.md#whole-projects)

**Please update: this version also closes gaps in the rules**

- A server named like `10.files.example` or `192.168.files.example` was taken for an address in your own network, so malicious commands and links that lead there got no label.
- Very long addresses, or many harmless lines in front, hid the command that counts.
- `python3 -c "$V"`, `bash <(echo "$V")` and a download piped into `wsl bash` or `tsx` got no label.
- An honest "The login page is on the left. Password: demo" next to a link no longer counts as the password of an archive.

Your workflow files can stay as they are, only change the version in them. If you use the browser extension, please replace it. Download `rsguard-extension.zip` below and follow the [README](https://github.com/Revengesuzuki/rsguard/blob/refs/tags/v3.0.0/README.md#browser-extension).

All changes are in the [changelog](https://github.com/Revengesuzuki/rsguard/blob/refs/tags/v3.0.0/CHANGELOG.md).
