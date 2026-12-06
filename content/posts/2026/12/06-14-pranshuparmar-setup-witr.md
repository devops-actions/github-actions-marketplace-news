---
title: Setup witr
date: 2026-12-06 14:52:12 +00:00
tags:
  - pranshuparmar
  - GitHub Actions
draft: false
repo: https://github.com/pranshuparmar/setup-witr
marketplace: https://github.com/marketplace/actions/setup-witr
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `setup-witr` automates the installation of the witr utility on various runners (Linux, macOS, Windows) and checks its validity against release checksums or build attestations. It is designed to help identify processes running on specific ports, containers, or files by reporting why a job left behind resources. The action provides detailed information about each process, including its parent, container, image, logs, and warnings. Users can specify the version of witr to install and choose whether to check its validity against checksums or build attestations.
---


Version updated for **https://github.com/pranshuparmar/setup-witr** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-witr) to find the latest changes.

## Action Summary

The GitHub Action `setup-witr` automates the installation of the witr utility on various runners (Linux, macOS, Windows) and checks its validity against release checksums or build attestations. It is designed to help identify processes running on specific ports, containers, or files by reporting why a job left behind resources. The action provides detailed information about each process, including its parent, container, image, logs, and warnings. Users can specify the version of witr to install and choose whether to check its validity against checksums or build attestations.

## What's Changed

First release of setup-witr: GitHub Actions for [witr](https://github.com/pranshuparmar/witr) ("Why Is This Running?"), which explains why a process is running: what holds a port, what started a process, and what keeps it running.

## Install witr

```yaml
- uses: pranshuparmar/setup-witr@v1
- run: witr --port 5432 || true
```

- Runs on Linux, macOS and Windows runners, x64 and ARM64, including container jobs and self-hosted runners.
- Installs the latest witr release, or the one you pin with `version` (such as `0.4.0`). Outputs the installed `version` and its `path`.
- Checks the download against the release's `SHA256SUMS` and, from witr 0.4.0 on, its build attestations with `gh attestation verify`, requiring that witr's own release workflow built the file for that release's tag. A file that fails either check isn't installed. `attestation: required` refuses anything unverified; `skip` turns the attestation check off.
- Only installs: apart from `witr --version`, it doesn't run witr, and it never uses sudo.

## Report what a job left behind

```yaml
- uses: pranshuparmar/setup-witr/report@v1
  if: always()
  with:
    ports: 5432 6379
    fail-on: listening
```

- Puts witr's explanation of each port in `ports` into the job summary: what holds it and what started that, or that it's free.
- Lists every process the job started that is still running, and which of them listen on a port (witr 0.4.0 or later). Useful on self-hosted runners, where leftovers get in the way of the next job. It leaves out its own processes, the services macOS starts for itself, and the user's D-Bus session bus on Linux.
- `fail-on` fails the step on `left-running`, `listening`, `busy` or `warnings`. The outputs `busy`, `warnings`, `left-running` and `listening` are there for later steps.
- Only reads: it never stops anything and never runs witr with sudo.

## Recipes

The README has recipes for:
- explaining a busy port when a step fails;
- stopping early when a port is already taken;
- listing what a job left running;
- saving a snapshot of every process as an artifact;
- seeing root's processes on Linux with sudo;
- installing witr in a FreeBSD VM, since GitHub has no FreeBSD runners.

## Compatibility

- Tested with witr 0.3.4 and 0.4.0 on `ubuntu-latest`, `ubuntu-24.04-arm`, `macos-latest`, `macos-15-intel`, `windows-latest` and `windows-11-arm`, in container jobs and with service containers. Listing what a job left running needs witr 0.4.0.
- Self-hosted runners and container images need `bash`, `curl`, and `sha256sum` or `shasum` (plus `unzip` on Windows). Checking attestations also needs the GitHub CLI; without it, the setup action says so in a notice.

## Versions

`@v1` follows the latest 1.x release, for both `setup-witr` and `setup-witr/report`. Pin `@v1.0.0` or a commit SHA to stay on this one. witr's own version is separate and chosen with `version`.
