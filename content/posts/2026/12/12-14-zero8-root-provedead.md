---
title: provedead Read-Only Scan
date: 2026-12-12 14:40:26 +00:00
tags:
  - zero8-root
  - GitHub Actions
draft: false
repo: https://github.com/zero8-root/provedead
marketplace: https://github.com/marketplace/actions/provedead-read-only-scan
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The provedead GitHub Action automates the verification of code before it's deleted, ensuring that every change is thoroughly examined and can be easily reverted. It uses a zero-dependency git and verification layer along with an Agent Skill suite to enforce strict controls, including isolated branches, multi-step verification steps, locked test/config paths, atomic commits, and rollback on failure. This helps prevent accidental deletion of critical code while ensuring that all changes are thoroughly reviewed before deployment.
---


Version updated for **https://github.com/zero8-root/provedead** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/provedead-read-only-scan) to find the latest changes.

## Action Summary

The provedead GitHub Action automates the verification of code before it's deleted, ensuring that every change is thoroughly examined and can be easily reverted. It uses a zero-dependency git and verification layer along with an Agent Skill suite to enforce strict controls, including isolated branches, multi-step verification steps, locked test/config paths, atomic commits, and rollback on failure. This helps prevent accidental deletion of critical code while ensuring that all changes are thoroughly reviewed before deployment.

## What's Changed

### Detection behavior changes
- **More `HIGH` in fallback mode (no local `knip`/`eslint`).** Before, fallback could only rate isolated dead cycles `HIGH`; every orphan file was `MEDIUM`, so `--mode auto` could cut almost nothing in real repositories. An orphan file (no importer and no mention of its path, basename or stem in any tracked text file) is now `HIGH` when all of these hold: it exports something; it is not under a script, example, benchmark, docs, `pages/`, `theme/`, `public/`, hidden or similar directory; its name is not a default entry (`index`, `main`, `server`, `polyfills`, `sw`, `setup*`...); it does not look like a standalone script (shebang, `process.argv`, `require.main`, `import.meta.main`, `.listen(`); no convention-loading framework (Nuxt, Astro, SvelteKit, Remix, Gatsby, Docusaurus, VitePress, Expo Router, `@fastify/autoload`, auto-import plugins...) is declared by the root or the file's own package; and no non-literal `import()`/`require()` can reach it (its own directory tree, directories it names, or a `'./prefix/' + x` concatenation). Otherwise the file stays `MEDIUM` with a `Not proven dead in fallback mode (capped at MEDIUM): <reason>` hint. On the pinned corpus this moves umami from 2/23 to 20/23 verified dead files at `HIGH`, with 0 false `HIGH`.
- **Isolated dead cycles** in fallback mode now need the same proof: a cycle in a script directory, a convention-loaded package or a loader's reach is `MEDIUM` instead of `HIGH`.
- **Monorepo workspaces:** every nested `package.json` is an entrypoint for its own directory (`main`, `module`, `types`, `bin`, `exports`, scripts), so a workspace package's entry file is no longer reported as an orphan. Exports reached from a non-private package's public entry through `export * from` or `export { a } from` chains are now `LOW · KEEP_TRAP` (`Re-exported through package.json public entrypoint ...`) instead of `MEDIUM`, and files under a package that exports `"./*"` are treated as public subpaths.

### Changed
- CI and the GitHub Action now pin Node 24 releases of `actions/checkout` (v7.0.1), `actions/setup-node` (v7.2.0), `actions/cache` (v6.1.0), `actions/upload-artifact` (v7.0.2), `actions/github-script` (v9.0.0) and `actions/attest-build-provenance` (v4.2.2). Self-hosted runners need Actions Runner 2.327.1 or newer.

### Added
- 12 unit tests for the fallback `HIGH` proof rules and workspace entry matching (40 unit tests in total), and 2 integration tests for proven orphans and monorepo re-exports.
- Accuracy corpus: excalidraw labels updated: unused code in `packages/excalidraw` is labeled live because the package exports `"./*"`.

### Verify this release

The tarball is a plain `git archive` of the tag, built and attested by GitHub Actions:

```sh
gh release download v0.7.0 -R zero8-root/provedead -p 'provedead-*.tar.gz' -p SHA256SUMS
sha256sum -c SHA256SUMS
gh attestation verify provedead-0.7.0.tar.gz -R zero8-root/provedead

# Rebuild from the tag: byte-identical to the published tarball
git -c core.autocrlf=false archive --format=tar.gz --prefix=provedead-0.7.0/ v0.7.0 | sha256sum
```

Accuracy gate results for this release are attached to the workflow run (artifact `provedead-accuracy`).

