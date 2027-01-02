---
title: "Fallow - Codebase Intelligence"
date: 2027-01-02 10:39:50 +00:00
tags:
  - "fallow-rs"
  - GitHub Actions
draft: false
repo: "https://github.com/fallow-rs/fallow"
marketplace: "https://github.com/marketplace/actions/fallow-codebase-intelligence"
version: "v4.3.0"
dependentsNumber: "1,481"
actionType: "Composite"
actionSummary: "Fallow automates code quality checks in TypeScript and JavaScript projects, identifying issues such as dead code, duplication, architecture violations, import cycles, complexity hotspots, styling drift, and test failures. It enforces coding standards before and after edits, gates pull requests on new problems only, and provides specific fixes for identified issues."
---


Version updated for **https://github.com/fallow-rs/fallow** to version **v4.3.0**.

- This action is used across all versions by **1,481** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fallow-codebase-intelligence) to find the latest changes.

## Action Summary

Fallow automates code quality checks in TypeScript and JavaScript projects, identifying issues such as dead code, duplication, architecture violations, import cycles, complexity hotspots, styling drift, and test failures. It enforces coding standards before and after edits, gates pull requests on new problems only, and provides specific fixes for identified issues.

## What's Changed

## Features

- **A new `fallow setup agent install` blocks a coding agent from weakening checks.** The command enables two guardrail gates in the Fallow config. `fallow audit` then fails when a change adds baseline findings, adds suppressions, makes a threshold less strict, or removes security checks or unique constraints. Pass `--no-guardrails` to skip this step, or run `fallow setup agent install --guardrails` to enable them on an existing setup (#8051).

- **`audit.failOnBaselineGrowth` makes configured baselines shrink-only.** `fallow audit` exits 1 when a change adds an entry to a baseline listed under `baselines`. The first version of a baseline passes, and `--no-fail-on-baseline-growth` disables the key for one run. Set `minimumVersion` as well because older Fallow versions reject this key.

- **The agent commit gate reports weakened checks that no gate enforces.** The `fallow audit` JSON output for the gate includes a `guardrails` object that lists each signal. These signals do not block the commit.

- **`audit.addedDependencyScope: "repository"` limits `added-dependency` to external packages new to the project.** The default `manifest` scope compares each `package.json` only against its own earlier version. With `repository`, `fallow audit` skips workspace dependencies and packages already declared in any manifest at the audit base. Aliases such as `"x": "npm:y@1"` count as `y`, and transitive lockfile packages count as new when first declared. Each workspace adding the same new package gets a finding (#8034).
  Thanks [@hckhanh](https://github.com/hckhanh) for the report.

- **Unmatched `entry`, `supportEntry`, and `dynamicallyLoaded` patterns now print a note.** Human output prints one note per setting, and JSON adds `entry-pattern-unmatched`, `support-entry-pattern-unmatched`, or `dynamically-loaded-pattern-unmatched` to `workspace_diagnostics`. SARIF, Markdown, and editor outputs show the same entries, and a pattern starting with `!` gets a hint that these settings do not support exclusions. The exit code does not change, and `--production` runs report none of these patterns (#8147).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

- **`unused-return-key` follows returned objects through object spreads and helper functions.** Reading `price.tax` from `const price = { net: 100, ...getTax(100) }` now credits `tax` on `getTax`, and Fallow also follows returned objects from helpers when all callers are visible. A later property in the literal replaces the same key name. Any other use of the new object, such as an argument or JSX, still causes Fallow to skip the function (#7953).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

- **The new `unused-argument-key` rule reports object argument fields that a function never reads.** The rule is off by default; enable it in `rules` or run `fallow dead-code --only-rules unused-argument-key`. Fallow reports a key only when all callers and parameter uses are visible, and skips exported types, shared types, spreads, computed keys, and forwarded parameters. Check field values for side effects before removing them because no automatic fix exists (#7909).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **The new `unused-frozen-object-member` rule reports unread keys in internal `Object.freeze({ ... })` literals.** The rule is off by default; enable it in `rules`, in a file override, or with `--only-rules unused-frozen-object-member`. No automatic fix exists because key values can have side effects. JSON findings include `reachability_caveats[]` when the import graph is incomplete (#7910).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow dead-code` can report named Vue slots that no reachable caller fills.** Set `rules.absent-component-slot` to `warn` or `error` to enable this check. Each finding lists every matching `<slot>` tag, whether it has fallback content, and the inspected callers. Fallow skips public components, dynamic slot names, components that forward all slots, and components used outside templates, and provides no automatic fix (#7911).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow dead-code` can report emitted Vue events that no reachable caller listens to.** Set `rules.absent-component-listener` to `warn` or `error` to enable this check. Fallow counts `v-model`, `.sync`, and `onEvent` props as listeners, and skips public components, computed event names, and dynamic listener bindings. Check callers for missing handlers before removing an event because no automatic fix exists (#7912).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow health --css` and `fallow audit` report how many scoped style blocks the unused-class check skipped.** The count shows blocks skipped because of their style language (#7914).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#8154](https://github.com/fallow-rs/fallow/pull/8154), and [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow mutation export --export-format html` writes a single offline HTML report.** The page has no scripts and sends no network requests. It shows scores with and without uncovered mutants, score formulas, status counts, changed lines per file, and partial-run reasons. Pass `-o report.html` to save the file; the default format stays JSON (#6813).

- **A new built-in Steiger plugin detects `steiger` projects and config files.** Fallow keeps `steiger.config.*`, `.steigerrc*`, and `.config/steigerrc*` alive at package and project roots. It reads `steiger --config` and `-c` arguments, inline `package.json` config, and packages imported from Steiger configs. It also treats `steiger` as a file-target linter (#8062).
  Thanks [@VariableVince](https://github.com/VariableVince) for the report.

## Changed

- **`fallow security` reports `weak-crypto`, `insecure-randomness`, and `postmessage-wildcard-origin` by default only with source evidence.** Findings without source evidence, such as an MD5 hash required by S3, are now omitted by default. To keep the previous report, list the three codes in `security.candidates` or pass `--candidates`.

- **`dynamicallyLoaded` scopes computed `import()` and `require()` loads in `constant-parameter` and `unused-return-key`.** When `dynamicallyLoaded` matches an analyzed JS, TS, or component module, computed imports no longer suppress exports outside the matched files. Exports and re-exports of matched files stay skipped, and an empty or non-code match keeps project-wide suppression. Projects using `dynamicallyLoaded` can get new findings, so list every file that a computed load can reach (#8057).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

- **`constant-parameter` reports options that no call sets when a function reads them as `options.tint`.** The rule reports `never-passed` on named parameters when every use is a static property read. Every caller must pass a closed object literal or omit the argument. It skips keys when the function mutates the object, reads a computed key, calls a method on it, or passes it on. For both named and destructured parameters, a caller object with a getter that uses `this` or `super` now hides its keys (#7907).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **Vue `absent-component-prop` checks independent optional props alongside `defineModel`.** Components with statically named or unnamed `defineModel` calls no longer skip unrelated optional props from `defineProps`. Overlapping model or modifier props, non-literal `defineModel` names, `defineExpose`, `v-bind="$attrs"`, rest-destructured props, and caller prop spreads stay skipped (#7906).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`unused-component-emit` checks Vue `defineEmits` calls without a binding and with local types.** The rule reads `defineEmits<{ reset: [] }>()` and `defineEmits(['reset'])` without a variable binding, local type aliases and interfaces in `<script setup>`, single function types, and runtime object forms. Template `$emit('reset')` calls mark the event as used. Imported, generic, merged, or composed types, computed event names, and spreads stay skipped (#7913).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **Guardrail gates ignore changes brought in by a merge of the default branch.** Suppressions or baseline entries already present on the default branch do not fail your branch.

- **Config migration tables add new plugin mappings.** `fallow migrate` recognizes `steiger` as a built-in plugin and maps `next-mdx`, `nuxtjs-i18n`, and `tanstack-start` to `nextjs`, `nuxt`, and `tanstack-router`. It also recognizes `babel-node` and `cloudflare` as unsupported tool sections instead of emitting unknown-key warnings.

- **`fallow coverage upload-inventory` sends a gzip request body.** An inventory can now have up to 100 MiB of JSON, when the compressed body is at most 25 MiB. Before, the 25 MiB limit applied to the JSON itself. A custom `--api-endpoint` without gzip support must answer with HTTP 415, and the CLI then sends the uncompressed body once (#5453).

## Bug fixes

### Audit and agent gates

- **`fallow audit` keeps base line identity for equal suppressions in untouched files.** Fallow compares duplicate suppression comments against the base snapshot so existing findings stay inherited and newly stale suppressions point to their true lines (#7979).
  Thanks [@Divyanshu-kumar14](https://github.com/Divyanshu-kumar14) for the patch in [#8036](https://github.com/fallow-rs/fallow/pull/8036).

- **`fallow audit` keeps old findings behind inline suppressions inherited after a config change.** When a config edit makes suppressed code reachable, Fallow no longer reports its old unused exports, types, and members in unchanged files as introduced. Suppressions made stale by the change are still reported (#7980).
  Thanks [@Divyanshu-kumar14](https://github.com/Divyanshu-kumar14) for the patch in [#8092](https://github.com/fallow-rs/fallow/pull/8092).

- **`fallow audit` reports findings introduced by code-config glob or workspace changes and type-aware config edits.** Changes to files matched by `ctx.fs.glob` or workspace renames trigger base config comparison. `--type-aware` audits also compare type-aware findings such as `constant-parameter` against the base config (#7982).

- **`fallow audit` keeps workspace build output aliases anchored in the base snapshot.** When a `tsconfig.json` path alias targets the ignored build output of a linked workspace package, Fallow now maps that path back into the base snapshot. Unrelated manifest changes no longer report existing findings as introduced or fall back to syntactic attribution (#8127).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow audit <path>` points to a caller inside the requested path.** For an unlisted dependency or binary with several callers, Fallow prefers a changed file in scope while keeping the full caller list (#8145).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the report and the patch in [#8150](https://github.com/fallow-rs/fallow/pull/8150).

- **`fallow audit` prefers a changed caller for unlisted findings in unscoped runs.** Unlisted dependency and binary findings order a changed caller first across CLI, MCP, and programmatic outputs while keeping the full caller list (#8157).
  Thanks [@erson](https://github.com/erson) for the patch in [#8166](https://github.com/fallow-rs/fallow/pull/8166).

- **The agent commit gate blocks when `audit.failOnWeakening` fails.** The gate script now blocks on weakening failures and prints each signal instead of checking only the audit `verdict`. Run `fallow setup agent install` again to update the script.

### Vue, Svelte, and Astro

- **Imports read by a destructuring Svelte declaration tag are no longer reported as unused.** Fallow credits initializers and defaults in `{const { a } = ...}`, `{const [a] = ...}`, and destructuring `{@const ...}` tags, and treats destructured names as local bindings (#8039).
  Thanks [@JuanMCanchala](https://github.com/JuanMCanchala) for the patch in [#8045](https://github.com/fallow-rs/fallow/pull/8045).

- **Imports read by a Svelte `{let ...}` declaration tag are no longer reported as unused.** Fallow now reads `{let ...}` tags like `{const ...}` and `{@const ...}`. All three credit initializers and the types in annotations such as `rows: Row[]`. An import that only shares a name with a declared local no longer counts as used (#8053).
  Thanks [@vovanmix](https://github.com/vovanmix) for the patch in [#8061](https://github.com/fallow-rs/fallow/pull/8061).

- **Vue and Svelte templates bind the correct names when destructuring with nested or conditional defaults.** Fallow credits imports read by conditional defaults and treats names declared by nested patterns with defaults as local bindings (#8054).
  Thanks [@JuanMCanchala](https://github.com/JuanMCanchala) for the patch in [#8071](https://github.com/fallow-rs/fallow/pull/8071).

- **An import that only a Svelte snippet parameter default reads is no longer reported as unused.** Fallow reads default values such as `{#snippet row({ item = flag ? x : y })}` (#8074).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8078](https://github.com/fallow-rs/fallow/pull/8078).

- **A type that only a Svelte snippet parameter annotation reads is no longer reported as unused.** Fallow reads parameter annotations such as `{#snippet row(item: MyType)}` (#8079).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8088](https://github.com/fallow-rs/fallow/pull/8088).

- **A type that only a generic Svelte snippet reads is no longer reported as unused.** Fallow reads generic snippets such as `{#snippet row<T extends Row>(item: T)}` and parameter lists ending with a `//` comment (#8091).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8093](https://github.com/fallow-rs/fallow/pull/8093).

- **`fallow dead-code` no longer reports a font package loaded by an Astro config as unused.** This applies to `fontProviders.local()` and `fontProviders.npm({ remote: false })`. The Astro plugin credits packages in `src` and `options.package`. It also credits the package that the npm provider finds for a font `name`, such as `@fontsource/inter` for "Inter". Packages for other built-in providers such as `fontProviders.google()` are still reported.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8083](https://github.com/fallow-rs/fallow/pull/8083).

- **Imports of public files resolve in Astro and Vite projects.** Fallow now looks in `public`, or in the directory that `publicDir` names, so imports such as `import icon from "/icon.svg?url"` resolve. SvelteKit projects use `static`. Missing files and imports refused by Vite or Astro, such as a script without `?url`, stay reported (#8047).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8086](https://github.com/fallow-rs/fallow/pull/8086).

- **One dynamic `<component :is>` tag no longer stops `absent-component-prop` for the whole Vue project.** Fallow skips only components the tag can render, while projects with an opaque dynamic load or a Markdown-to-Vue compiler stay skipped. Fallow also treats a component that is the sole root of another component as having unknown props unless `inheritAttrs: false` is set (#8177).

- **`absent-component-prop` no longer reports a Vue prop supplied in a Pug template, in a `<template src>` file, or through `resolveComponent`.** Fallow cannot read the first two, so it skips the Vue components of a project that uses them.

- **`absent-component-prop` ignores tags that Vue does not render as components.** Native tags such as `<dialog>` do not count as callers of an imported `Dialog` component, and tags inside `v-pre` are ignored. A component that renders itself by its `name` option counts as an unknown caller.

- **`absent-component-prop` recognizes `:="object"`, `v-bind.sync="object"`, and transparent root wrappers.** Fallow treats `:="object"` and `v-bind.sync="object"` like `v-bind="object"`. It also treats props as unknown when a component is the only child of a root `<Transition>`, `<KeepAlive>`, `<ClientOnly>`, or `<template v-if>`.

- **`unused-component-emit` skips Vue components that emit events indirectly.** Fallow skips components that pass `emit` or `$emit` in templates, call `getCurrentInstance()`, or bind Vue 2 `$listeners`. It also skips components that load their template from another file, add a mixin with `defineOptions`, or emit from the options object of a second `<script>` block. A `useVModel` ref with a custom `eventName` marks that event as used.

### Dependency credit for tools and configs

- **Tool configs are read in more export forms.** Fallow now reads `export { config as default }`, `export = config`, `exports = module.exports = config`, same-file factory calls like `module.exports = makeConfig()`, and `Object.assign` configs across plugins using the shared reader. For tools with multiple configs, such as webpack, Fallow also reads a config array exported by name.

- **`fallow fix` no longer removes plugins loaded by an oclif CLI.** The new oclif plugin reads `package.json#oclif`, `.oclifrc`, and `oclif.config`. It credits `plugins` and `devPlugins` including globs, marks `commands`, `hooks`, and `helpClass` as entry points, and preserves oclif entry exports under `includeEntryExports`.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8031](https://github.com/fallow-rs/fallow/pull/8031).

- **`fallow fix` no longer removes plugins of a Vue CLI project.** The new `vue-cli` plugin credits `@vue/cli-plugin-*`, `vue-cli-plugin-*`, and `@<scope>/vue-cli-plugin-*` packages when `@vue/cli-service` is a dependency, and keeps local `vuePlugins.service` files. A `package.json` with `vuePlugins.resolveFrom` gets neither.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8082](https://github.com/fallow-rs/fallow/pull/8082).

- **The TypeScript preset of `eslint-plugin-import-x` credits `eslint-import-resolver-typescript`.** Both flat configs (`importX.flatConfigs.typescript`) and legacy `extends: ["plugin:import-x/typescript"]` now credit the resolver package (#8041).

- **`fallow dead-code` no longer reports parsers and Babel presets named in ESLint `parserOptions`.** Fallow reads `parserOptions.parser`, `parserOptions.templateTokenizer`, and `parserOptions.babelOptions` in ESLint configs and extended eslintrc files across top-level, `overrides`, and `languageOptions`.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8084](https://github.com/fallow-rs/fallow/pull/8084).

- **`fallow dead-code` no longer reports `eslint-import-resolver-webpack` when import settings name `webpack`.** Fallow now credits the separate `eslint-import-resolver-webpack` package instead of treating `webpack` as a built-in resolver.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8084](https://github.com/fallow-rs/fallow/pull/8084).

- **Rollup configs credit Babel presets and plugins passed to `@rollup/plugin-babel`.** The Rollup plugin reads `presets` and `plugins` inside `babel(...)` and `getBabelOutputPlugin(...)` calls with Babel name normalization and `[name, options]` tuples (#8042).

- **webpack and Rspack configs credit `babel-loader` options and `ProvidePlugin` modules.** Fallow credits Babel presets and plugins in `babel-loader` `options` or `query` (including in Next.js configs), plus packages and local `path.resolve(__dirname, ...)` files in `ProvidePlugin`.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8081](https://github.com/fallow-rs/fallow/pull/8081).

- **`fallow dead-code` no longer reports packages used in `angular.json` builders and build options.** Fallow credits builder packages, `styles`, `scripts`, `polyfills`, `node_modules` paths in `assets` and `stylePreprocessorOptions.includePaths`, and local builder collection files. Workspace file paths in `styles`, `scripts`, or `polyfills` do not credit a package.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8080](https://github.com/fallow-rs/fallow/pull/8080).

- **`fallow dead-code` no longer reports packages named in Jest transformer options.** The Jest plugin credits Babel presets and plugins in `babel-jest`, plus SWC plugins and `@swc/helpers` in `@swc/jest`. It also credits `astTransformers` and `babelConfig` in `ts-jest` and `jest-preset-angular`, including `globals["ts-jest"]`. Local `astTransformers` files count as used files.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8140](https://github.com/fallow-rs/fallow/pull/8140).

- **`fallow dead-code` no longer reports packages named in Vitest `setupFiles` or `globalSetup`.** Package specifiers such as `fake-indexeddb/auto` are credited as dependencies, including inside inline projects.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8165](https://github.com/fallow-rs/fallow/pull/8165).

- **`fallow dead-code` recognizes environment packages in inline Vitest projects.** Projects with `environment: 'edge-runtime'` in `test.projects` no longer report `@edge-runtime/vm` as unused before dependencies are installed.
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#8179](https://github.com/fallow-rs/fallow/pull/8179).

- **semantic-release conditional plugins and plugin-level preset packages count as used.** Fallow credits both branches of conditional plugin expressions and `conventional-changelog-<preset>` packages loaded by `@semantic-release/commit-analyzer` and `@semantic-release/release-notes-generator`. Unreferenced preset packages stay reported (#8098).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8131](https://github.com/fallow-rs/fallow/pull/8131).

- **`fallow dead-code` no longer reports the preset package of a top-level semantic-release `preset` as unused.** Root-level `{ "preset": "conventionalcommits" }` credits `conventional-changelog-conventionalcommits`, while unrelated preset packages stay reported (#8135).
  Thanks [@kanalia7355](https://github.com/kanalia7355) for the patch in [#8148](https://github.com/fallow-rs/fallow/pull/8148).

- **`unused-dependency` no longer reports packages listed in Next.js `serverExternalPackages`.** Both `serverExternalPackages` and `experimental.serverComponentsExternalPackages` credit their packages (#8099).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8132](https://github.com/fallow-rs/fallow/pull/8132).

- **Shared TypeScript configs not named `tsconfig*.json` credit `extends` packages.** Fallow reads `extends` in JSON files next to `package.json` that have the shape of a TypeScript config, such as `node.json` (#8048).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8075](https://github.com/fallow-rs/fallow/pull/8075).

- **Shared TypeScript configs not named `tsconfig*.json` credit compiler-option packages.** Fallow reads `types`, `jsxImportSource`, and `plugins` in files such as `node.json`, matching `tsconfig.*.json` (#8076).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8087](https://github.com/fallow-rs/fallow/pull/8087).

- **`fallow dead-code` no longer reports packages named in tsconfig `ts-node` options.** Fallow credits `require`, `compiler`, `transpiler`, helper packages (`@swc/helpers` or `tslib` when `importHelpers` is on), and relative files, including in extended configs.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8164](https://github.com/fallow-rs/fallow/pull/8164).

- **`fallow dead-code` no longer reports database drivers listed as optional peers by Knex or Sequelize.** Fallow now reads `optional: true` entries in `peerDependenciesMeta` as optional peers for installed packages and for the project itself.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8139](https://github.com/fallow-rs/fallow/pull/8139).

### Dead code, imports, and resolution

- **Exports read through `import(new URL('./x.js', import.meta.url))` are no longer reported as `unused-export`.** Fallow now handles inline URL imports, `.href`, `.pathname`, `.toString()`, `String(...)`, and URL `const` bindings like `import('./x.js')`. Fallow can now report an unused `default` export of a module that an inline URL loads. `circular-dependency` and `banned-import` treat the load as an `import()`. Findings for inline URLs point to the `import(` line, so move suppression comments there.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8032](https://github.com/fallow-rs/fallow/pull/8032).

- **`fallow dead-code` resolves imports through aliases that start with `/`.** Vite aliases such as `/@` now apply to script files and HTML page scripts, and tsconfig `paths` patterns such as `/@/*` apply to script files. Matching files in a root directory, or `public` for HTML pages, still take priority over an alias.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8085](https://github.com/fallow-rs/fallow/pull/8085).

- **Docusaurus site-root imports in `.md` files resolve.** Root-relative imports such as `/docs/partials/_n.md` now resolve from the site directory in `.md` pages just as in `.mdx` pages (#8040).

- **`duplicate-export-alias` no longer reports export names that a framework reads.** Fallow skips a binding when a framework plugin uses every export name, such as a Next.js handler exported as `GET` and `POST`. The finding stays if the framework does not use one of the names (#8049).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8056](https://github.com/fallow-rs/fallow/pull/8056).

- **`duplicate-export` no longer reports export names that a framework reads through another file.** A Next.js route re-exporting `GET` from another module now marks `GET` as a framework name in that source module too (#8065).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8089](https://github.com/fallow-rs/fallow/pull/8089).

- **`unused-dependency` no longer reports packages resolved by a local `import.meta.resolve` helper.** Function declarations and `const` arrow or function expressions wrapping `import.meta.resolve` or `require.resolve` now credit packages passed to them (#8050).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8064](https://github.com/fallow-rs/fallow/pull/8064).

- **Dependencies declared by an app for a source-only TypeScript workspace package count as used.** When a workspace package points `main`, `module`, or `exports` to a TypeScript file like `./src/index.ts`, its dependencies count for the app without `"private": true` (#8046).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8090](https://github.com/fallow-rs/fallow/pull/8090).

- **Packages named only in JSDoc type comments are no longer reported as `unlisted-dependency`.** `@type`, `@typedef`, `@param`, `@returns`, `@template`, and `@import` comments do not trigger unlisted-dependency findings, even with `checkJs` or `@ts-check`. Declared packages named in JSDoc still receive credit, and TypeScript `import type` and runtime imports keep their checks (#8100).

- **`unused-file` no longer reports files imported from a script folder with `path.join`.** `import(path.join(DIR, file))` credits files in `DIR` when `DIR` is a path below the script directory, including when `dirname` is imported from `node:path` (#8097).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8143](https://github.com/fallow-rs/fallow/pull/8143).

- **`unused-return-key` no longer reports keys read through getters, inherited methods, or import aliases.** Fallow skips a function when code calls a getter value or an inherited method such as `valueOf`. It also skips functions named by an import alias. `constant-parameter` also skips functions named by an import alias (#8018).

- **`constant-parameter` reports never-passed method arguments on `tsrs` and TypeScript 7.1.** Method call evidence falls back to `project.languageService.getSignatureUsage` when `project.checker.getSignatureUsage` is absent (#8124).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.

### Scripts, containers, and CI files

- **Fallow credits config files named in infrastructure commands.** Commands such as `RUN npx eslint --config tools/eslint-config.js .` in `Dockerfile`, `Procfile`, and `fly.toml` keep the referenced config files (#8003).

- **Fallow reads the `working_directory` of a CircleCI job.** Steps without their own `working_directory` inherit the job directory, and `checkout` `path` sets the project root. When the config is ambiguous about whether `~/project/app` is the root or a subdirectory, Fallow credits scripts in both (#8004).

- **Fallow follows `cd ..` from the directory of a task or hook.** This applies to `dir` in `Taskfile.yml`, `root` in Lefthook, and `justfile` recipe directories, while a `cd` outside the project credits no file (#8005).

- **Command extraction recognizes imported `node:process` for `process.execPath` and scopes program forwarders out of namespaces.** Default, namespace, and `{ default as process }` imports from `node:process` or `process` now credit `process.execPath`, while non-default named imports and shadowed bindings stay rejected. Program forwarders inside TypeScript namespaces or ambient modules no longer leak into module scope (#7998).
  Thanks [@olksndr08](https://github.com/olksndr08) for the patch in [#8035](https://github.com/fallow-rs/fallow/pull/8035).

- **Commands that delete package binaries no longer count as uses of those packages.** `rm`, `rmdir`, `unlink`, and `rimraf` targeting `node_modules/.bin/<name>` in scripts, Dockerfiles, or CI files no longer credit the package. Commands that execute the binary still credit it (#8055).

- **Git hooks credit scripts invoked through a root path variable.** Shell arguments starting with a variable followed by an existing path under the repository root, such as `node "$MONOREPO_ROOT/scripts/copy-wellknown.cjs"`, now resolve against the repository root (#8043).

- **Scripts started by their container path in a `Dockerfile` are no longer reported as unused files.** Fallow tracks `WORKDIR`, `COPY`, and `COPY --from` so commands like `cd /data/apps/worker && exec tsx worker.ts` or `node /data/apps/worker/worker.ts` credit the script and workspace dependency (#8095).

- **Fallow follows `cd` in quoted commands and reads commands after `exec`.** Commands such as `concurrently "cd apps/worker && tsx worker.ts"`, `sh -c "cd apps/worker && tsx worker.ts"`, and `exec tsx worker.ts` credit their target scripts and binaries in `package.json` scripts and command files.

- **`unused-file` no longer reports scripts started through the resolved CLI of a script runner.** Calls like `spawn(process.execPath, [require.resolve("tsx/cli"), "worker.ts"])` now credit the script for `tsx`, `ts-node`, `jiti`, `esno`, and `vite-node` (#8096).
  Thanks [@1RB](https://github.com/1RB) for the patch in [#8142](https://github.com/fallow-rs/fallow/pull/8142).

### Duplication

- **`fallow duplication` reports duplicated call arguments passed to different functions.** Across `exact`, `structural`, and `loose` modes, Fallow suppresses a call clone only when the clone starts at the call itself and invokes the same callee. Duplicated expressions, object literals, trailing arguments, or member calls on different receivers are now reported (#8149).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

- **`fallow duplication --mode structural` reports a renamed copy that imports a helper from the original file.** Structural mode no longer splits the clone when one file declares the helper and the other imports it. Wider clone groups can replace existing handles and fail a `threshold` gate if new lines pass the limit. The `exact` and `loose` modes do not change (#8146).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

### Package managers and caches

- **Peer dependencies resolve with the pnpm global virtual store.** With `virtualStoreType: global` or `enableGlobalVirtualStore: true`, Fallow now reads store packages linked from project `node_modules`. This corrects peer dependency credit and the plugins and configs used by installed ESLint presets. Links to other locations outside the project stay rejected (#8134).
  Thanks [@srflp](https://github.com/srflp) for the report.

- **Fallow reads installed packages from the Bun global store.** With `linker = "isolated"` and `globalStore = true` in `bunfig.toml`, Fallow reads store packages and types linked from project `node_modules`. Peer dependencies get credit again, and the false `incomplete-peer-dependencies` caveats are gone. Links to other locations outside the project stay rejected (#8156).

- **The `incomplete-peer-dependencies` caveat no longer appears for complete isolated installs.** When pnpm or Bun links an unlisted peer beside the package needing it, Fallow checks there instead of blocking automatic fixes (#8156).

- **Fallow saves and reuses `plugin-script-cache.bin` with pnpm and Bun global stores.** Warm runs no longer re-read plugin configs and scripts on every invocation when packages resolve through these stores. Other links outside the project stay rejected (#8138).

### Runtime coverage

- **`fallow coverage upload-inventory` checks the request size before the upload.** An inventory above the limit failed with `Broken pipe (os error 32)` and exit code 7. The command now exits with code 11 before it sends a request, and the message names the flags that reduce the inventory (#5453).
  Thanks [@chbert](https://github.com/chbert) for the report.

### Performance

- **Analysis time no longer grows quadratically when many packages inherit tsconfig `paths`.** The plugin stage and import resolver now use an index for inherited `paths`, including in Nx projects with only `project.json`, without changing findings. A generated Nx workspace with 400 packages and 200 paths takes about 0.1 seconds (#8183).
  Thanks [@MichaelVessia](https://github.com/MichaelVessia) for the report.

- **Fresh Vitest 5 forks can reuse compiled JavaScript during `fallow mutation`.** On Node versions that can flush the compile cache, each companion keeps a private cache until it exits. Fallow keeps your own Node cache settings, and skips this step when V8 coverage is active (#6853).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#8191](https://github.com/fallow-rs/fallow/pull/8191).

## Upgrade notes

- **Several rules and duplication modes can report new findings.** `constant-parameter` now checks named option objects (`options.tint`), and `unused-component-emit` checks unbound and local-type `defineEmits` calls. `absent-component-prop` checks optional props alongside `defineModel` and skips fewer Vue components on dynamic `<component :is>`. Projects setting `dynamicallyLoaded` can get new `constant-parameter` and `unused-return-key` findings outside the matched files, so list every file a computed `import()` or `require()` can reach. `fallow duplication` now reports duplicated call arguments passed to different functions, and `--mode structural` reports renamed copies that import a helper from the original file. Inline `import(new URL(...))` loads can give new `unused-export`, `circular-dependency`, and `banned-import` findings. Move their suppression comments to the `import(` line.

- **`fallow security` exits 2 when source-evidence filtering removes every failing finding.** By default, `fallow security` omits `weak-crypto`, `insecure-randomness`, and `postmessage-wildcard-origin` findings that have no source evidence. When this filter removes every finding that fails `--gate`, `--fail-on-findings`, `--ci`, or an `error` rule, the command exits 2 with a hint. To keep the previous report, list the three codes in `security.candidates` or pass `--candidates`.

- **Run `fallow setup agent install` again to update the agent gate script.** The updated `fallow-gate.sh` script blocks when `audit.failOnWeakening` or another enforced gate fails, even when the audit `verdict` is `pass` or `warn`.

- **Set `minimumVersion` when you enable `audit.failOnBaselineGrowth`.** Older Fallow versions reject the `audit.failOnBaselineGrowth` key with exit code 2.

- **The first run rebuilds caches.** Cache formats changed in v4.3.0, so the first run after upgrading parses files once to rebuild the extraction, graph, and duplication caches.

**Full Changelog**: https://github.com/fallow-rs/fallow/compare/v4.2.0...v4.3.0

