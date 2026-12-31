---
title: Quick OCP
date: 2026-12-31 02:09:12 +00:00
tags:
  - palmsoftware
  - GitHub Actions
draft: false
repo: https://github.com/palmsoftware/quick-ocp
marketplace: https://github.com/marketplace/actions/quick-ocp
version: v1.1.4
dependentsNumber: "15"
actionType: Composite
actionSummary: |
  This GitHub Action, quick-ocp, automates the rapid deployment of an OpenShift Cluster using OpenShift Local on GitHub Actions. It simplifies the process of setting up a Kubernetes environment in CI/CD pipelines by requiring only the OCP Pull Secret and providing options for customizing cluster configurations such as version, memory allocation, and operator readiness.
---


Version updated for **https://github.com/palmsoftware/quick-ocp** to version **v1.1.4**.

- This action is used across all versions by **15** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quick-ocp) to find the latest changes.

## Action Summary

This GitHub Action, quick-ocp, automates the rapid deployment of an OpenShift Cluster using OpenShift Local on GitHub Actions. It simplifies the process of setting up a Kubernetes environment in CI/CD pipelines by requiring only the OCP Pull Secret and providing options for customizing cluster configurations such as version, memory allocation, and operator readiness.

## What's Changed

## What's Changed

### 🐛 Bug Fixes
- fix: work around a runner proxy holding host port 443 (#242)
- fix: fall back to the Quay image cache when the OpenShift mirror rejects the runner (#241)

### 📦 Dependencies
- build(deps): bump mfinelli/setup-shfmt from 4.0.1 to 5.0.0 (#240)

**Port 443 conflict.** Most nightly failures since Dec 19 were `crc start` failing with `failed to expose port :443 ... bind: address already in use`. Some hosted runners run an `outbound-proxy` that listens on `127.0.0.2:443`, and `crc start` binds `:443` on every address. A new step runs before CRC setup: if another process holds port 443, it sets `ingress-https-port` to 9443 and redirects `127.0.0.1:443` to it. Console and route URLs are unchanged, and the runner's proxy keeps running. When the port is free the step does nothing. On an affected runner, clients that reach the runner's non-loopback addresses must use port 9443.

**Mirror 403.** Some runners get HTTP 403 from `mirror.openshift.com` on every attempt. With `imageBundleCache: true` (the default):

- An unreachable mirror is a warning in the connectivity check, not a failure.
- A failed CRC binary download falls back to the copy in `quay.io/bapalm/quick-ocp-cache`. Only that image layer (about 40 MB) is fetched, and its digest and `crc_version` label are checked.
- A failed `oc`/`kubectl` download falls back to the `oc` bundled with CRC.

With `imageBundleCache: false`, an unreachable mirror still fails the connectivity check as before. A runner that is refused by both the mirror and `api.github.com` is tracked in #243.

No inputs or outputs changed.

**Full Changelog**: https://github.com/palmsoftware/quick-ocp/compare/v1.1.3...v1.1.4

