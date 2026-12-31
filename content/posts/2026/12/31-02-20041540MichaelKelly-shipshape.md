---
title: Shipshape Kubernetes upgrade checker
date: 2026-12-31 02:44:44 +00:00
tags:
  - 20041540MichaelKelly
  - GitHub Actions
draft: false
repo: https://github.com/20041540MichaelKelly/shipshape
marketplace: https://github.com/marketplace/actions/shipshape-kubernetes-upgrade-checker
version: v1.2.4
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  The Shipshape action automates Kubernetes upgrade checks during pull requests to ensure compatibility between the cluster's current version and the target version. It identifies issues such as deprecated features, removed API versions, incompatible volume mounts, and unsupported annotations. The action fails if any breaking changes are detected, providing a detailed report in the pull request comments. It also offers options for customizing which resources to check and how to handle errors during upgrades.
---


Version updated for **https://github.com/20041540MichaelKelly/shipshape** to version **v1.2.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shipshape-kubernetes-upgrade-checker) to find the latest changes.

## Action Summary

The Shipshape action automates Kubernetes upgrade checks during pull requests to ensure compatibility between the cluster's current version and the target version. It identifies issues such as deprecated features, removed API versions, incompatible volume mounts, and unsupported annotations. The action fails if any breaking changes are detected, providing a detailed report in the pull request comments. It also offers options for customizing which resources to check and how to handle errors during upgrades.

## What's Changed

A check that no longer calls an unchecked resource ready.

- Beta versions that a cluster serves only where someone switched them on are now reported when a release drops them, such as the device claims of `resource.k8s.io/v1beta1` in v1.38.
- Custom resources, and alpha or beta versions without a rule, count as not checked instead of ready. JSON reports have a new field, `summary.notChecked`.
- A document that is indented as a whole is read like any other.

