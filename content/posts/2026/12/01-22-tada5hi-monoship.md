---
title: monoship
date: 2026-12-01 22:44:25 +00:00
tags:
  - tada5hi
  - GitHub Actions
draft: false
repo: https://github.com/tada5hi/monoship
marketplace: https://github.com/marketplace/actions/monoship
version: v2.3.0
dependentsNumber: "10"
actionType: Composite
actionSummary: |
  The monoship action automates the process of publishing only those npm workspace packages that are missing from the registry. It checks every workspace package against the registry, resolves `workspace:` dependencies to real versions, and publishes just what is not there yet. This helps in reducing errors during the release process and ensures that only necessary packages are published.
---


Version updated for **https://github.com/tada5hi/monoship** to version **v2.3.0**.

- This action is used across all versions by **10** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/monoship) to find the latest changes.

## Action Summary

The monoship action automates the process of publishing only those npm workspace packages that are missing from the registry. It checks every workspace package against the registry, resolves `workspace:` dependencies to real versions, and publishes just what is not there yet. This helps in reducing errors during the release process and ensures that only necessary packages are published.

## What's Changed

> v2.3.0 adds local trusted publishing setup and bounded registry requests, and corrects the supported Node.js range. These notes cover v2.2.1 to v2.3.0.

## 👀 Highlights

### 🟢 Node.js requirements now match runtime dependencies

The supported range is now `^22.22.2 || ^24.15.0 || >=26.0.0`, matching the requirements of `libnpmpack` and `libnpmpublish`. Earlier releases declared `>=22.0.0`, which included versions those dependencies do not support.

The GitHub Action now sets up Node.js 26 by default. You can still select a supported Node.js 22 or 24 version with `node-version`:

```yaml
- uses: tada5hi/monoship@v2.3.0
  with:
    node-version: '24.15.0'
```

📖 [Runtime requirements](https://github.com/tada5hi/monoship/blob/v2.3.0/package.json) · [GitHub Action options](https://github.com/tada5hi/monoship/blob/v2.3.0/README.md)

### 🔐 Set up trusted publishing for new workspace packages

npm requires a package to exist before you can configure a trusted publisher. The new `monoship trust` command stages a `0.0.0-stage` placeholder for each missing publishable package, then configures its GitHub Actions trusted publisher with a browser approval per package. It detects the repository and release workflow, and is also available as the library function `trust()`.

Run it locally before merging your release PR:

```bash
npx monoship trust --dryRun   # preview without writes
npx monoship trust            # stage placeholders and configure trust
```

Existing packages, including placeholder-only packages, are skipped unless you explicitly select them with `--package <name>`. Use that flag to retry a failed setup; repeating it can create duplicate trust configurations.

> [!WARNING]
> `trust` requires npm >= 11.15.0, macOS or Linux, and an npm login on registry.npmjs.org with 2FA enabled, even for a dry run. New trust configurations expire unless a release publishes within 48 hours. Do not reject the staged placeholder on npmjs.com: doing so deletes the package again.

📖 [Trusted publishing setup and options](https://github.com/tada5hi/monoship/blob/v2.3.0/README.md)

### ⏱️ Stalled registry requests no longer wait indefinitely

Registry metadata reads and dist-tag writes now have a five-minute timeout, including reading the response body. A timeout produces a `RegistryError` with status 504, not the 404 that means a package is unpublished. Requests are not retried. Failures during post-publish `latest` correction remain warnings, so an already successful publish is not failed by the correction.

Library users can set a different timeout in milliseconds through `HapicRegistryClient`:

```typescript
import { HapicRegistryClient, publish } from 'monoship';

await publish({
    registryClient: new HapicRegistryClient({ timeout: 30_000 }),
});
```

📖 [Registry client implementation](https://github.com/tada5hi/monoship/blob/v2.3.0/src/core/registry-client/hapic.ts)

### ⚠️ Heads-Up Before Upgrading

| Change | What to do |
| --- | --- |
| Node.js range is now `^22.22.2 || ^24.15.0 || >=26.0.0` | Update older runtimes to a supported version before installing. |
| GitHub Action defaults to Node.js 26 instead of 24 | Set `node-version` explicitly if your workflow needs another supported version, or an empty string to keep the runner's existing installation. |

### ⬆️ Upgrading

```sh
npm install monoship@^2.3.0 --save-dev
```

📖 [Installation and usage](https://github.com/tada5hi/monoship/blob/v2.3.0/README.md)

## 👉 Changelog

## [2.3.0](https://github.com/tada5hi/monoship/compare/v2.2.1...v2.3.0) (2026-12-01)


### Features

* add trust command for trusted publishing setup ([#495](https://github.com/tada5hi/monoship/issues/495)) ([0da61f3](https://github.com/tada5hi/monoship/commit/0da61f3fd2ed9894f52889ef5fbc35ddb5e869b6))


### Bug Fixes

* align engines.node and move ci to node 26 ([#496](https://github.com/tada5hi/monoship/issues/496)) ([4ef9896](https://github.com/tada5hi/monoship/commit/4ef9896a3061202788e49b01d9fbb980bf957728))
* bound registry requests with a timeout ([#498](https://github.com/tada5hi/monoship/issues/498)) ([e40ca68](https://github.com/tada5hi/monoship/commit/e40ca68afb6318e4892247cecd9ef33dc913bb18))
* **deps-dev:** bump browserslist from 4.28.2 to 4.28.9 ([#456](https://github.com/tada5hi/monoship/issues/456)) ([358df98](https://github.com/tada5hi/monoship/commit/358df98f64963b8e3d233de031f2b14ccca9e220))
* **deps:** bump glob from 13.0.6 to 13.0.7 ([#494](https://github.com/tada5hi/monoship/issues/494)) ([8ce544b](https://github.com/tada5hi/monoship/commit/8ce544b4bba842386023bb0d6077fb36ada6cd4c))
* **deps:** bump ip-address from 10.7.2 to 10.7.5 ([#472](https://github.com/tada5hi/monoship/issues/472)) ([77b45fd](https://github.com/tada5hi/monoship/commit/77b45fd20ab90d11bce7ea73e086e07228a333e8))
* **deps:** bump picomatch from 2.3.1 to 2.3.2 ([#474](https://github.com/tada5hi/monoship/issues/474)) ([f833fd8](https://github.com/tada5hi/monoship/commit/f833fd8d36efe52594843712b48777dce054e36f))
* **deps:** bump the minorandpatch group across 1 directory with 3 updates ([#488](https://github.com/tada5hi/monoship/issues/488)) ([0188fce](https://github.com/tada5hi/monoship/commit/0188fce99567fca4f03e4df83ed98758f1ce7ff2))
* **deps:** bump the minorandpatch group across 1 directory with 5 updates ([#492](https://github.com/tada5hi/monoship/issues/492)) ([d7ef9bb](https://github.com/tada5hi/monoship/commit/d7ef9bb7fc37befa501117cdca5b8a7150a30408))
* **deps:** bump the minorandpatch group across 1 directory with 6 updates ([#483](https://github.com/tada5hi/monoship/issues/483)) ([1aa12d2](https://github.com/tada5hi/monoship/commit/1aa12d2c09a67feb005ceb174da38da72d63bf39))
* **deps:** bump the minorandpatch group with 2 updates ([#493](https://github.com/tada5hi/monoship/issues/493)) ([b3bfabc](https://github.com/tada5hi/monoship/commit/b3bfabc6a75eed9c18e9c27234f6fe3c84a6ded0))

---
These release notes were generated by [tada5hi[bot]](https://github.com/tada5hi).
<!-- release-notes:rewritten -->

