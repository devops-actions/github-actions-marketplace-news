---
title: "Omnia Documentation"
date: 2027-01-02 09:15:39 +00:00
tags:
  - "esn-cy"
  - GitHub Actions
draft: false
repo: "https://github.com/esn-cy/omnia-docs"
marketplace: "https://github.com/marketplace/actions/omnia-documentation"
version: "v1.2.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action automates the process of building, merging, and deploying documentation sites for projects that use Zensical. It handles PHPDoc, Dokka, Kover, and PHPUnit integration to generate comprehensive API references and test coverage reports. The action also supports automatic organization documentation hubs by scanning public GitHub Pages repos in an organisation and generating a landing page directory."
---


Version updated for **https://github.com/esn-cy/omnia-docs** to version **v1.2.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/omnia-documentation) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building, merging, and deploying documentation sites for projects that use Zensical. It handles PHPDoc, Dokka, Kover, and PHPUnit integration to generate comprehensive API references and test coverage reports. The action also supports automatic organization documentation hubs by scanning public GitHub Pages repos in an organisation and generating a landing page directory.

## What's Changed

### Additions
- **Deploy Sub-Action (`esn-cy/omnia-docs/deploy@v1`)**: Added a dedicated composite action that runs the deployment actions in a separate job (`needs: [build]`), preventing GitHub Pages artefact indexing race conditions.
- **Root Action Artefact Upload Controls**: Added `upload_artifact` (default `true`), `artifact_name` (default `github-pages`), and `retention_days` (default `1`) inputs plus the `artifact_name` output to `esn-cy/omnia-docs@v1`.

### Backwards Compatibility & Deprecations
- **Inline Deployment (`deploy: true`)**: Retained `deploy` and `page_url` on `esn-cy/omnia-docs@v1` for compatibility with existing `@v1` workflows, emitting a deprecation warning.
