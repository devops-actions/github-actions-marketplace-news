---
title: Bundle Mop
date: 2026-12-13 14:32:34 +00:00
tags:
  - yosuva-rv
  - GitHub Actions
draft: false
repo: https://github.com/yosuva-rv/bundle-mop
marketplace: https://github.com/marketplace/actions/bundle-mop
version: v0.4.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  Bundle Mop is a GitHub Action for Next.js 16 apps that provides real-time insights into bundle size changes across pull requests. It helps developers identify which pages have increased or decreased in JavaScript, explains why these changes occurred, and suggests how to optimize the app's build size by splitting imports, lazy-loading components, or using server-side rendering where appropriate.
---


Version updated for **https://github.com/yosuva-rv/bundle-mop** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bundle-mop) to find the latest changes.

## Action Summary

Bundle Mop is a GitHub Action for Next.js 16 apps that provides real-time insights into bundle size changes across pull requests. It helps developers identify which pages have increased or decreased in JavaScript, explains why these changes occurred, and suggests how to optimize the app's build size by splitting imports, lazy-loading components, or using server-side rendering where appropriate.

## What's Changed

- **Package versions for npm, Yarn and Bun.** Only pnpm install paths carry versions, so npm users saw
  `16.4.6 → ?`, never got the "This PR changes Next.js …" note, and the duplicate-version rule couldn't work for them.
  `compare` and the Action now read each package's version from `node_modules` while analyzing (saved next to the
  export as `<export>.versions.json`, and with cached bases). A version change is shown only when both sides know
  their versions, so caches from 0.3 never show "?" or a false "new duplicate". `duplicate-package` now suggests
  `npm explain`, `pnpm why` or `yarn why`.
- **Action: the right base commit by default.** On a pull request, GitHub checks out a merge commit; its first parent
  is the exact base branch the merge was built on. The Action now compares with it, so changes merged into `main` by
  others never show up as the PR's own. It used the event's `base.sha`, which can be older; teams worked around it
  with `base-ref: HEAD^1`, which still works. Reads the parents from the commit object, so
  it works in depth-1 checkouts.
- Tested with Next.js 16.5.1: the analyzer format is unchanged.


---

**npm:** `npm i -D bundle-mop@0.4.0` ([bundle-mop on npm](https://www.npmjs.com/package/bundle-mop/v/0.4.0))

**Action:** `uses: yosuva-rv/bundle-mop@v0` (or pin `@v0.4.0`)

