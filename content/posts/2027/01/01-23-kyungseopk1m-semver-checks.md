---
title: "semver-checks"
date: 2027-01-01 23:37:15 +00:00
tags:
  - "kyungseopk1m"
  - GitHub Actions
draft: false
repo: "https://github.com/kyungseopk1m/semver-checks"
marketplace: "https://github.com/marketplace/actions/semver-checks"
version: "v0.19.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The semver-checks action compares two versions of a TypeScript package and identifies which public types have changed. It solves problems related to maintaining compatibility between different versions and helps ensure that breaking changes are properly documented and reviewed before releases. The key capabilities include checking published package versions, comparing local projects, and providing detailed reports with recommendations for breaking changes."
---


Version updated for **https://github.com/kyungseopk1m/semver-checks** to version **v0.19.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/semver-checks) to find the latest changes.

## Action Summary

The semver-checks action compares two versions of a TypeScript package and identifies which public types have changed. It solves problems related to maintaining compatibility between different versions and helps ensure that breaking changes are properly documented and reviewed before releases. The key capabilities include checking published package versions, comparing local projects, and providing detailed reports with recommendations for breaking changes.

## What's Changed


### Upgrading

- Add `class-became-abstract` and `class-abstract-member-added` to exhaustive `ChangeKind` switches and mappings.
- Expect new findings in releases that 0.18.0 passed. Namespaces, merged declarations and inline object types were partly unread before, so a gate that was green can fail on a real break.
- A name exported as both a type and a value now has two symbol paths, `Foo` and `typeof Foo`, and a string export name that holds a dot or a space is quoted. Regenerate saved snapshots on both sides before comparing them.
- A `const` exported next to a type of the same name, such as `type Status = (typeof Status)[keyof typeof Status]`, is now compared on its type half too. A new member is a proven major, as it already was for a plain union alias, so `--strict` fails where 0.18.0 only asked for review.

### Detection

- Report what a consumer loses in an inline object type even when the old and new types are assignable to each other: a removed optional key, a method that accepts fewer arguments or argument types and a key that became readonly.
- Report a class that became abstract, a new abstract member and a removed protected member, static ones included.
- Read exports that used to be skipped: files re-exported with `export * as ns`, a function or class assigned with `export =` and merged with a namespace, every block of a merged interface, an interface merged into a class, properties of a callable constant and the second half of a name that is both a type and a value.

### Fixes

- Read a published package from its declarations when the tarball also ships source or its own `tsconfig.json`. `@trpc/server` 11.15.0 → 11.22.1 no longer reports two false proven heritage changes, and the subpaths of `openai` are read from the files consumers get.
- Ask for review instead of proving a removal when an interface member moves to or from a base the package does not export, or a class takes one over. `openai` 7.43.0 → 7.47.0 goes from 90 proven findings to 12.
- Ask for review instead of proving a removal when a member moves into a `declare module` block of another file, which consumers may still load.
- When a published package names a declaration file it does not ship, read the next `exports` condition that applies to an `import`, or else to a `require`, as the compiler does.
- Report a change to one declaration once instead of repeating it for every entry point or namespace. `zod` 4.1.0 → 4.3.6 goes from 504 findings to 335.
- Match quoted member names such as `"~standard"` with the base they come from. This removes 34 more false proven findings from the `zod` comparison above.
- Update ts-morph to 29 and clear 7 `npm audit` findings, two of them critical.

`--strict` decisions on the 291 benchmark pairs are unchanged. `--strict-review` flags three more pairs, in fp-ts and yup, that earlier versions did not read in full. See [accuracy and limitations](https://github.com/kyungseopk1m/semver-checks/blob/v0.19.0/docs/accuracy.md).


