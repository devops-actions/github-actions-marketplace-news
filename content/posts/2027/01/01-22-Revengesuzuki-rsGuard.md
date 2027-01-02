---
title: "rsGuard"
date: 2027-01-01 22:57:48 +00:00
tags:
  - "Revengesuzuki"
  - GitHub Actions
draft: false
repo: "https://github.com/Revengesuzuki/rsGuard"
marketplace: "https://github.com/marketplace/actions/rsguard"
version: "v3.1.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "rsGuard is an open-source tool that detects and hides potentially malicious or deceptive responses in GitHub issues. It uses fixed rules to identify suspicious commands based on predefined criteria such as danger, lure, and proof. The action helps maintain the integrity of repositories by preventing users from executing harmful code snippets posted as bug fixes."
---


Version updated for **https://github.com/Revengesuzuki/rsGuard** to version **v3.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rsguard) to find the latest changes.

## Action Summary

rsGuard is an open-source tool that detects and hides potentially malicious or deceptive responses in GitHub issues. It uses fixed rules to identify suspicious commands based on predefined criteria such as danger, lure, and proof. The action helps maintain the integrity of repositories by preventing users from executing harmful code snippets posted as bug fixes.

## What's Changed

Corrections only, nothing new to set up. If you use the browser extension, please replace it.

Commands that got no label:

- A download that a pipe hands to `nu`, `elvish`, `xonsh`, `make -f -`, `script -c bash`, `chroot / sh` or `flock x sh`, to `awk` with `system`, or to `sed` with its `e`. The same for `env -S bash`, `run0 bash`, `pkexec sh` and `parallel`.
- A shell that gets its text from `links`, `host`, `lwp-request` or `gh gist view`.
- A download that is written to a file which the next terminal, the login or a clock starts, such as `~/.bashrc` or `/etc/profile.d/a.sh`.
- `X=$(curl ...); $X`, and a variable that went through one more program before it was run.
- `bash <<EOF` with a download in it, `sh *.sh` after a download, and a file name that `xargs sh` gets.
- A file that `scp`, `rsync`, `sftp`, `tftp`, `ftp` or `lftp` brings and the next step runs, a saved file whose name is one letter, and one that `screen` or `tmux` starts.

In `rsguard repo` and `rsguard folder`:

- Code that runs what a server sends was missed when the file gave the library another name, such as `import requests as r` or `const h = require('https')`, took one function out of it, used a session, or handed the answer to a shell.
- A download that runs in `binding.gyp`, `build.rs`, a `Gemfile` or a `Makefile` is named with its line. Until now only the file was listed.
- `links check | node report.js`, `curl ... > page.html && open page.html` and a command that asks a server on your own computer no longer look like an attack.
- The parts of an item that are a path, such as `%(FullPath)`, were empty in Visual Studio projects.

Honest commands that got a label: a script of your own behind a pipe (`curl ... | sh ./check.sh`), and a PDF, picture or table that is downloaded and opened.

`rsguard` said nothing about an option that the command does not know, such as `scan --ref`. Now it stops and says so.
