---
title: Bedrock Resource Pack Builder
date: 2026-12-31 10:56:53 +00:00
tags:
  - newlandpe
  - GitHub Actions
draft: false
repo: https://github.com/newlandpe/bedrock-pack-action
marketplace: https://github.com/marketplace/actions/bedrock-resource-pack-builder
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action validates a Minecraft Bedrock resource pack and builds reproducible `.mcpack` and `.zip` archives with SHA-256 checksums, automating the packaging process to ensure consistency across builds.
---


Version updated for **https://github.com/newlandpe/bedrock-pack-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bedrock-resource-pack-builder) to find the latest changes.

## Action Summary

This GitHub Action validates a Minecraft Bedrock resource pack and builds reproducible `.mcpack` and `.zip` archives with SHA-256 checksums, automating the packaging process to ensure consistency across builds.

## What's Changed

# bedrock-pack-action v1.1.0

This release strengthens default resource pack validation and adds a build summary with details for each generated pack.

## New Features

- **Default Manifest Validation:** Checks the pack name, minimum engine version, resource module, UUIDs, and version formats. Format version 3 manifests must include `metadata.authors`.
- **PNG and Glyph Sheet Validation:** Rejects PNGs with invalid headers or zero dimensions. Files named `font/glyph_*.png` must have dimensions divisible by 16.
- **Build Summary:** Lists each generated pack's version, UUID, file count, size, and SHA-256 in the GitHub Actions step summary.

## Usage

```yaml
steps:
  - uses: actions/checkout@v7

  - uses: newlandpe/bedrock-pack-action@v1
    with:
      pack-name: my-pack

  - uses: actions/upload-artifact@v7
    with:
      name: bedrock-resource-pack
      path: |
        build/*.mcpack
        build/*.zip
        build/SHA256SUMS.txt
```

## License

This action remains licensed under the CSSM Unlimited License v2.0 (CSSM-ULv2).
