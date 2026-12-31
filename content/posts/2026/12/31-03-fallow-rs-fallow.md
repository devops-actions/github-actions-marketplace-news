---
title: Fallow - Codebase Intelligence
date: 2026-12-31 03:01:07 +00:00
tags:
  - fallow-rs
  - GitHub Actions
draft: false
repo: https://github.com/fallow-rs/fallow
marketplace: https://github.com/marketplace/actions/fallow-codebase-intelligence
version: v4.2.0
dependentsNumber: "1,460"
actionType: Composite
actionSummary: |
  **Summary:**
  
  Fallow is a code analysis tool that automates various static analysis tasks such as dead code detection, duplication detection, architecture rule violations, import cycles, complexity management, styling drift, and test coverage. It provides a pull request gate that only gates problems introduced by the latest changes, ensuring that only new issues are addressed. Fallow can be integrated into CI/CD pipelines to enforce coding standards and catch bugs early in the development process.
---


Version updated for **https://github.com/fallow-rs/fallow** to version **v4.2.0**.

- This action is used across all versions by **1,460** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fallow-codebase-intelligence) to find the latest changes.

## Action Summary

**Summary:**

Fallow is a code analysis tool that automates various static analysis tasks such as dead code detection, duplication detection, architecture rule violations, import cycles, complexity management, styling drift, and test coverage. It provides a pull request gate that only gates problems introduced by the latest changes, ensuring that only new issues are addressed. Fallow can be integrated into CI/CD pipelines to enforce coding standards and catch bugs early in the development process.

## What's Changed

## Features

- **`fallow audit` flags migrations that drop mapped ORM columns.** The `dropped-mapped-column` rule compares added SQL migrations with the Prisma or Drizzle schema at the merge base. It reports dropped or renamed columns and tables that the running app still selects. The rule defaults to `warn`. Set `rules.dropped-mapped-column` to `off` when your deploy stops the app before migrating, or add `-- fallow-ignore-next-line dropped-mapped-column` (#7815).

- **`write-outside-transaction` catches database writes that a rollback skips.** The rule reports Prisma and Drizzle writes inside a transaction callback that call the outer client instead of the transaction client. It defaults to `warn`. Set `rules.write-outside-transaction` to `off` when your project passes the transaction through `AsyncLocalStorage` (#7816).

- **`missing-unique-constraint` flags check-then-create races without a database constraint.** The rule reports Prisma and Drizzle creates guarded by a read when no unique constraint covers the checked fields. It defaults to `warn`. Set `rules.missing-unique-constraint` to `off`, or suppress one line with `// fallow-ignore-next-line missing-unique-constraint` (#7817).

- **`fallow audit --fail-on-weakening` detects removed unique constraints.** The `unique-constraint-removed` kind reports dropped unique constraints in Prisma or Drizzle models and dropped unique indexes in SQL migrations. Bare `--fail-on-weakening` and `audit.failOnWeakening: true` include this kind. The review brief `schema_version` moves to `2`.

- **`fallow fix` writes a backup journal before applying edits.** Before editing files, Fallow writes exact backup copies under the project cache directory and acquires a project lock. Clean runs remove the journal. Partial failures keep it and block new apply runs with exit code 2 until you run `fallow fix --restore-journal` or `fallow fix --discard-journal`. Restore skips files that changed externally.

- **`fallow dead-code` can report unread keys of returned objects.** Set `rules.unused-return-key` to `warn` or `error` to enable this check. Fallow reports a key only when it sees all callers and a read of another key (#7771).
  Thanks [@abrahamguo](https://github.com/abrahamguo) for the report.

- **`fallow health --css` lists unreferenced CSS custom properties and their locations.** Human output previews names and file locations, and JSON groups declarations across themes. Inventory counts also cover `if(style())`, `@supports`, `@apply`, and Sass, Less, or PostCSS style blocks (#7915).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7983](https://github.com/fallow-rs/fallow/pull/7983), and [@Smrtnyk](https://github.com/Smrtnyk) for the report.

- **`fallow mutation --compare --fail-on-regression` gates lost killed mutants.** Fallow exits 1 when a previously killed mutant survives or loses coverage. It exits 2 when the two runs are not comparable (#7818).

- **`fallow project info --workflow-paths` finds gaps in GitHub Actions path filters.** The report lists runtime-imported files that a workflow `paths` filter misses without changing the exit code. Add `# fallow-ignore-next-line workflow-path-gap` above a `paths` key to accept a filter (#7871).

- **`fallow dead-code --format json` reports analysis completeness and low-confidence reasons.** Root `analysis_coverage` lists blind spots such as unread source files. Unused-file, unused-export, and unused-type findings add `confidence: "low"` and `confidence_reasons` (`generated_file` or `off_graph_consumer_dir`) inside JSON `details` when applicable.

- **The GitHub Action posts sticky PR comments for `command: security`.** Set `comment: true` with `command: security` to post a sanitized security report under the `fallow-security` marker without source snippets or secrets (#7887).
  Thanks [@hckhanh](https://github.com/hckhanh) for the report.

- **The GitHub Action requests scoped broker tokens per comment surface.** The Action sends `stickyComment` to the token broker and falls back to `github-token` per surface when a write permission is missing.

- **`fallow coverage upload-inventory` uploads per-file CODEOWNERS owner counts.** When a CODEOWNERS file exists, Fallow includes `ownershipByPath` with per-file owner counts and sends no owner names or email addresses.

- **Performance breakdowns add coverage and test-side scan stages.** `fallow health --performance` adds a `coverage` row (`coverage_ms`). `fallow dead-code --production --performance` adds a `test-side scan` stage (`test_side_scan_ms`).

- **Fallow loads bundled JSON plugins and Markdown plugin sources.** Bundled JSON definitions recognize Gruntfiles, and external plugins with the same name replace them. Built-in plugins can also register Markdown pages as source files.

## Changed

- **`low-signal-test` runs at `warn` by default for three categories.** Projects without an explicit `rules.low-signal-test` setting now report `empty-test-body`, `discarded-test-result`, and `duplicate-table-case`. Set `"low-signal-test": "off"` to turn it off, or save a fresh regression baseline for `--fail-on-regression` (#7814).

- **Human and Markdown reports group dead code per generated file.** Handwritten files appear first, and each generated file shows one summary row with per-rule counts. Use `--file` or `--finding-id` for individual locations. JSON output and exit codes stay unchanged.

- **Oxc moves to `0.164`, `oxc_coverage_*` moves to `0.25.0`, and MSRV moves to Rust `1.98`.** V8 coverage conversion respects range and enclosing ignore pragmas on private class methods.

- **`fallow trace FILE:SYMBOL` caps default callee hops at 50.** Fallow lists direct imports first and reports omitted hops in `callees_omitted`. Pass `--limit 0` for the full list. The MCP `trace` tool now accepts `kind: "symbol-chain"` (#7744).

- **`fallow mutation` skips more equivalent zero comparisons.** Fallow skips the `!= 0` mutant for `name.length > 0`, `map.size > 0`, and `Object.keys(value).length > 0` under the `proven-comparison` reason (#8027).

- **Code configs inherit only required system variables.** `ctx.env.get` and `process.env` in code configs no longer expose custom variables from the parent process.

- **The Claude Code hook gate also covers the `Monitor` tool.** Re-run `fallow setup hooks install --target agent` to update the matcher to `Bash|Monitor`.

- **Warm runs cache the plugin and script prelude stage.** Fallow reuses plugin and script outputs from `plugin-script-cache.bin` when input manifests match. `--production` also reuses production work during the test-side import scan.

- **`low-signal-test` reads facts from the parse cache and skips non-test files.** Warm runs reuse cached test facts instead of reparsing test files. Uncached runs skip files without test-registration calls.

- **Parse-cache saves and cached token spans use less memory, and `--near` runs faster.** Parse-cache saves skip extra buffer copies. For files up to 65,535 bytes, Fallow stores each cached token-span byte offset in two bytes instead of four. `fallow duplication --near` checks only exact groups that include the first file of a near group.

- **Coverage commands parallelize parsing and reuse V8 source maps.** `fallow health --coverage` processes Istanbul coverage maps in parallel and reuses V8 source maps across dumps. `fallow coverage upload-inventory` parses files in parallel, and `upload-source-maps` prepares one map per worker at a time.

- **Cold health checks skip Git line diffs for unanalyzed files.** Fixtures and snapshots no longer slow down hotspot scoring. `fallow audit` still reads their history for reviewer suggestions (#7921).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7968](https://github.com/fallow-rs/fallow/pull/7968), and [@abrahamguo](https://github.com/abrahamguo) for the report.

- **`duplicate-export` runs faster on barrels with many named re-exports.** Fallow now walks barrel imports and star re-exports once instead of repeating the walk for each export name.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8033](https://github.com/fallow-rs/fallow/pull/8033).

## Bug fixes

### Audit, gates, and reporting

- **`fallow audit` (`new-only`) catches every introduced dead-code finding in untouched files.** Removing the last use of a dependency, type, enum member, or class member in another file fails the gate. The same check applies with `--diff-file` and config edits.
- **Audit catches types and members in unchanged files made unused by a config change** (#7963).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7975](https://github.com/fallow-rs/fallow/pull/7975).
- **Audit catches new callers of unlisted packages and binaries in another file** (#7971).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7976](https://github.com/fallow-rs/fallow/pull/7976).
- **Workspace audits recognize unused declarations moved from another package** (#7973).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7977](https://github.com/fallow-rs/fallow/pull/7977).
- **`fallow audit` counts literal rows in `it.each`, `test.each`, `it.for`, and `test.for` tables** (#7802).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7807](https://github.com/fallow-rs/fallow/pull/7807), and [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **`fallow audit` counts tests and assertions inside literal `describe.each`, `describe.for`, `suite.each`, and `suite.for` suites** (#7873).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the report and patch in [#7874](https://github.com/fallow-rs/fallow/pull/7874).
- **The `parse-error` gate covers `fallow duplication`, `fallow audit`, and bare runs** (#7876).
  Thanks [@cr101](https://github.com/cr101) for the report.
- **`--format review-github` reports `failure` when an enforced gate fails.** `meta.check_conclusion` now reports `failure` for `--fail-on-parse-error`, `--fail-on-stale-baseline`, and `--fail-on-regression` live and via `fallow report --from`. `--format review-github` and `--format review-gitlab` output for `fallow audit --brief` reports the brief's own exit code (#7886).
- **SARIF fingerprints match 3.x hashes for paths with URI-escaped characters.** Fallow hashes the unescaped path form for paths with spaces, `#`, `%`, or non-ASCII characters while `artifactLocation.uri` stays escaped.
- **Fallow compares baselines before overwriting and excludes unrelated rules.** A failed or skipped regression check keeps saved baseline counts. The GitHub Action and GitLab template read every line of extra arguments.
- **`fallow report --from` computes missing clone IDs and keeps valid v4 IDs.** Valid v4 clone IDs stay intact even when the saved report omits source fragments.
- **Bare `fallow` keeps health target `clone_siblings` when `code-duplication` is `off`.** `fallow viz` also accepts the legacy `lens=dupes` query parameter again.
- **The GitHub Action reuses its cache restore per root within one job.** Later steps for the same root no longer overwrite fresh reports (#7895).
  Thanks [@hckhanh](https://github.com/hckhanh) for the report.
- **The GitHub Action rebases SARIF paths from the repository root.** Inherited `GIT_DIR` and `GIT_WORK_TREE` variables no longer prepend the checkout folder to SARIF paths.

### Dead code, frameworks, and CSS

- **Fallow credits React Router and Remix loader keys read through component props and markup.** Fallow follows `props.loaderData` destructuring, prop spreads, and re-exported default route components.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8016](https://github.com/fallow-rs/fallow/pull/8016).
- **`readonly` and `override` constructor parameter properties credit class members.** Default-value inference and unconstrained generic subclasses also credit accessed members. `fallow audit --brief` reports a contract change when `override` is the only modifier on a constructor parameter.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#7964](https://github.com/fallow-rs/fallow/pull/7964).
- **Static `this` no longer credits same-named instance member types on the same class** (#7995).
  Thanks [@olksndr08](https://github.com/olksndr08) for the patch in [#7999](https://github.com/fallow-rs/fallow/pull/7999).
- **Dynamic `import()` and Worker URLs with runtime queries or hash fragments credit relative targets.** Fallow no longer reports used exports loaded through ``import(`./x.js?t=${Date.now()}`)`` or worker files loaded through `new Worker('./worker.js?v=' + version)` as unused.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#7881](https://github.com/fallow-rs/fallow/pull/7881).
- **The Astro plugin recognizes Starlight route middleware and `ec.config.mjs`.**
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#7882](https://github.com/fallow-rs/fallow/pull/7882).
- **`// fallow-ignore-next-line duplicate-export` suppresses a single duplicate-export location.**
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#7883](https://github.com/fallow-rs/fallow/pull/7883).
- **Fallow recognizes Yarn 4+ root `yarn.config.cjs` via `packageManager` (#7992) and `yarn.lock` metadata (#7997).**
  Thanks [@filipw01](https://github.com/filipw01) for the report and patch in [#7993](https://github.com/fallow-rs/fallow/pull/7993).
  Thanks [@olksndr08](https://github.com/olksndr08) for the patch in [#8001](https://github.com/fallow-rs/fallow/pull/8001).
- **Fallow follows scripts launched through `spawn(process.execPath, args)` and direct arrow-function forwarders** (#7991).
  Thanks [@filipw01](https://github.com/filipw01) for the report and patch in [#7994](https://github.com/fallow-rs/fallow/pull/7994).
- **Fallow recognizes Jest 30 default module test extensions (`.mjs`, `.cjs`, `.mts`, `.cts`).**
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7732](https://github.com/fallow-rs/fallow/pull/7732).
- **Fallow matches Jest `testRegex` patterns for module extensions, directory prefixes, and expression arrays** (#7733).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the report and patch in [#7734](https://github.com/fallow-rs/fallow/pull/7734).
- **Vue `absent-component-prop` scopes template shadowing to `v-for` and `v-slot` bindings instead of plain template text** (#7896).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **Unimported Vue built-in components such as `<Transition>` and unrelated unresolved tags no longer suppress `absent-component-prop` project-wide** (#7902).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **Native-only `<component is>` selectors in Vue no longer hide unrelated `absent-component-prop` findings** (#7903).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **Vue `absent-component-prop` credits only the read prop key for local props interfaces.** Fallow tracks bare template reads and static member reads without crediting unread sibling keys (#7904).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **Static `props.<key>` reads in Vue templates no longer trigger whole-object abstention for `absent-component-prop` and `unused-component-prop`** (#7905).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **Dotted JSX tags such as `<Theme.Provider>` no longer hide unrelated `absent-component-prop` findings** (#7948).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7966](https://github.com/fallow-rs/fallow/pull/7966), and [@abrahamguo](https://github.com/abrahamguo) for the report.
- **`absent-component-prop` reads CommonJS `require(...)` and `import = require(...)` callers for React components** (#7974).
- **`constant-parameter` reports `unused-default` for distinct defined literal and object literal arguments** (#7901).
  Thanks [@Smrtnyk](https://github.com/Smrtnyk) for the report.
- **`fallow dead-code` resolves CSS imports to `style` exports when a package lists `types` first** (#7852).
  Thanks [@iagorockel](https://github.com/iagorockel) for the report.
- **`css-dead-surface` recognizes required Panda CSS `@layer` declarations** (#7849).
  Thanks [@hckhanh](https://github.com/hckhanh) for the report.
- **`fallow health --css` recognizes mixed-case `VAR()` calls while keeping custom property names case-sensitive** (#7985).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the report and patch in [#7987](https://github.com/fallow-rs/fallow/pull/7987).
- **`@container` style queries and nested `var()` fallbacks count as custom property reads.** Fallow preserves bare declarations in nested preprocessor blocks and keeps Tailwind v4 `@theme` tokens and `@property` registrations read only in style queries (#7986).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the report.
- **Nested tool configs resolve paths from their own workspace package.** A package alias in a nested config no longer overrides a real package declared in a sibling package (#7875). Mutated script configs keep unchanged entries, loaders, and plugins.
- **Fallow credits member reads after `instanceof` guards and scoped locals.** Separate functions can reuse one local variable name for different classes, stores, or contexts.
- **Svelte `{@html ...}` expressions no longer open fake `<script>` or `<style>` blocks.** Fallow also resolves nested package output directories, Svelte `src/lib` wildcard exports, and destructured `each` or `await` defaults.
- **Fallow credits scripts and packages from command files and framework configs.** Git hooks, `Dockerfile`, `Procfile`, `fly.toml`, `Makefile`, `justfile`, `Taskfile.yml`, CI configs, Docusaurus Markdown pages, Capacitor, Prisma, Netlify, and Express keep their referenced scripts and packages.
- **`fallow dead-code` and `fallow fix` read `wireit` script commands.** When a script calls `wireit`, Fallow credits packages, files, and plugins from `wireit.<name>.command` and keeps its dependencies during `fallow fix`.
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#8030](https://github.com/fallow-rs/fallow/pull/8030).
- **`circular-dependency` skips cycles closed only by erased type-only imports or re-exports** (#7877).
- **`low-signal-test` stops flagging five non-weak test patterns.** It skips Chai `should` assertions inside `expect()`, skipped Playwright suites, calls without a title of a file-local `test` function, branch-only empty tests, and unawaited Vitest async assertions.

### Auto-fix, tracing, CLI, mutation, and integrations

- **`fallow fix` keeps exports needed by kept `export *` re-exports.**
  Thanks [@GGGODLIN](https://github.com/GGGODLIN) for the patch in [#7880](https://github.com/fallow-rs/fallow/pull/7880).
- **`fallow fix` rolls back partial batches and validates targets before writing.** It rolls back written files on mid-batch rename failures and rejects non-config source symlinks or duplicate canonical targets. It also checks for stale edits before applying and returns exit code 2 while keeping completed edit records if post-fix rechecks fail.
- **`fallow fix` keeps required dependencies, exports, and enum members.** It keeps `bundledDependencies`, Windows `.cmd` script packages, exports and members imported by excluded files, and exports of files with hidden unresolved imports or unresolved path aliases. Under `--production`, it also keeps test-imported packages and enum members.
- **`fallow fix` stops hiding unrelated exports in duplicate-export and off-graph files.** It writes only duplicate names instead of `"*"` in `ignoreExports`. It also checks only directory names for off-graph export withholding.
- **`fallow trace --callers` follows named and wildcard re-exports through barrels** (#7743).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7773](https://github.com/fallow-rs/fallow/pull/7773).
- **Unknown subcommands with trailing flags exit 2 without a debug panic** (#7766).
  Thanks [@semih-aydin](https://github.com/semih-aydin) for the patch in [#7782](https://github.com/fallow-rs/fallow/pull/7782).
- **Traces and `inspect` warn when `unread_sources` make the import graph incomplete.** Export, member, import path, and call chain traces also name unread sources in `reason`.
- **Fallow rejects global flag conflicts before `audit`, omits false `--only-rules` notes, describes every rule in `--explain`, and keeps `fallow migrate` defaults.** Global `--fail-on-findings` or `--ci` before `audit --no-fail-on-findings` exits 2. `--only-rules` omits `requested-rule-off` when an override runs the rule, and `fallow dead-code --explain` describes every rule. `fallow migrate` keeps default checks and reports unreadable config files.
- **`fallow mutation` preserves TanStack Start `createServerFn` builder chains locally (#7842) and across modules (#7854).**
  Thanks [@shushlyakov](https://github.com/shushlyakov) for the report.
- **Duplication reporting handles near matches, adjacent blocks, and `--changed-since` overlap.** `fallow duplication --near --format markdown` lists near matches even with zero exact clones. Fallow reports two consecutive equal blocks followed by a similar block as one clone group, and `--changed-since` excludes short clones covered by longer groups.
- **`fallow security` reports omitted match counts and narrows default client leaks.** It adds `matches_without_source_evidence` for matches omitted for lack of source evidence and narrows default client leaks to sensitive environment names.
- **Concurrent security gates isolate base caches per project.** Editing a preset in one project no longer invalidates another project's base cache (#7869).
- **`fallow project info --affected-tests` includes tests without a filename marker.** Fallow recognizes test calls in files selected by Vitest, Jest, Mocha, or AVA.
- **On Windows, type-aware analysis reads the nearest `package.json`, and Module Federation accepts drive-letter paths.** Type-aware analysis now finds package API entry points on Windows, and Module Federation `exposes` targets accept drive letters such as `C:/repo/packages/shared/button.js`.
- **MCP and Node API calls read class getters and enforce type-aware completeness on combined health.** `@fallow-cli/fallow-node` reads own and inherited getters and non-enumerable properties. Combined MCP and Node health calls run type coupling and enforce `type-aware-require`.
- **Fallow keeps complete results when signed coverage or `viz` extensions exit slowly** (#8015). `fallow coverage upload-inventory` also names functions behind TypeScript type wrappers and strips CODEOWNERS inline comments. Persisted graph caches now invalidate when extraction `CACHE_VERSION` changes.
- **MCP `feedback` uses form elicitation, and MCP calls share concurrency limits.** Direct tools share concurrency limits with `code_execute`, and `allow_remote_extends` requires `FALLOW_MCP_ALLOW_REMOTE_EXTENDS=1`.
- **The MCP output-limit check exercises recovery on oversized reports** (#7788).
  Thanks [@kghamilton89](https://github.com/kghamilton89) for the patch in [#7809](https://github.com/fallow-rs/fallow/pull/7809).
- **The commit gate audits staged commits and disables untrusted Git hooks and filters.** It checks staged content for plain commits and handles glued redirections, nested or wrapped git writes, `diff.relative=true`, and long CRLF commit messages. It also disables `core.fsmonitor`, repository hooks, filters, diff drivers, pagers, and lazy promisor fetches.
- **Engine Git subprocesses disable repository filters, config hooks, and untrusted fetches.** Subprocesses disable filters, config hooks, external diff drivers, pagers, and lazy promisor fetches, and restrict partial-clone protocols and local config keys.
- **Fallow isolates Code Mode workers, validates MCP inputs, runs linear-time globs, and updates VS Code `minimatch`.** Code Mode clears snippet environments. MCP tools require regular input files and redact file values from parse errors. Core glob matching runs in linear time, and the VS Code extension bundles `minimatch` `11.0.25` (GHSA-p9q2-3w37-w9wr, #8009).

## Upgrade notes

- **New default `warn` rules can fail `--ci`, `--fail-on-findings`, or `--fail-on-regression` runs.** `low-signal-test` (for `empty-test-body`, `discarded-test-result`, and `duplicate-table-case`), `dropped-mapped-column`, `write-outside-transaction`, and `missing-unique-constraint` now default to `warn`. Disable any rule in `rules`, or save a fresh regression baseline for `--fail-on-regression` after upgrading.
- **Re-install managed agent hooks to get the `Monitor` matcher and staged-commit fixes.** Run `fallow setup agent install` (or `fallow setup hooks install --target agent`). Unmodified v4.1.0 scripts need no `--force`.
- **Code configs no longer inherit arbitrary parent environment variables.** Check `SECURITY.md` for the allowed variable list if your code config reads custom `process.env` values or relies on `NODE_OPTIONS` for Yarn Plug'n'Play imports.
- **The first run rebuilds caches.** Extraction, graph, and duplication cache versions increased in v4.2.0, so the first run after upgrading parses files once.

**Full Changelog**: https://github.com/fallow-rs/fallow/compare/v4.1.0...v4.2.0

