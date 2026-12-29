---
title: slop-check
date: 2026-12-29 12:00:00 +00:00
tags:
  - tisankanj
  - GitHub Actions
draft: false
repo: https://github.com/tisankanj/slop-check
marketplace: https://github.com/marketplace/actions/slop-check
version: v1.11.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  **slop-check** is a free, zero-dependency linter that identifies and flags AI-generated leftovers in code changes. It helps catch unnecessary comments, debug logs, and swallowed errors before your reviewer does. The action reads only the lines added to the git diff, assigns each finding a score based on its severity, and provides a summary of the total slop score for the file or branch.
---


Version updated for **https://github.com/tisankanj/slop-check** to version **v1.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slop-check) to find the latest changes.

## Action Summary

**slop-check** is a free, zero-dependency linter that identifies and flags AI-generated leftovers in code changes. It helps catch unnecessary comments, debug logs, and swallowed errors before your reviewer does. The action reads only the lines added to the git diff, assigns each finding a score based on its severity, and provides a summary of the total slop score for the file or branch.

## What's Changed

```bash
npx @tisankan/slop-check@1.11.0
```

## New

- **A softer setting for a rule.** Set a rule to `"warn"` in `.slopcheckrc.json` and it reports its findings without counting them in the score or the limits. (#546, by @monchorox)
- **Why is this file not checked?** `--print-config <path>` gives the reason, or lists every rule and where its setting comes from. (#630)
- **Use it from Node.** `check()` runs a check and returns the same fields as `--json`. (#631)
- **Check a file before it is saved.** `--stdin-filename <path>` reads one file from standard input, for editor plugins and agent hooks. (#570, by @shiwng)
- **JUnit reports.** `--format junit` works with the test report view of most CI tools. (#572, by @shiwng)
- **Take files back in.** A leading `!` in `ignore` undoes an earlier or built-in ignore. (#571, by @shiwng)
- **A cleaner baseline.** A `--baseline` run counts the entries that no longer match a finding. (#629)
- **Hidden findings are counted.** The report says how many findings the ignore markers hid. (#573, by @shiwng)

## GitHub Action

- Findings in the comment and the job summary link to their line. (#582, by @shiwng)
- Jupyter notebooks are checked. (#633)
- New input `pull-request-text` checks the title and description of the pull request. (#586, by @shiwng)
- New input `config` reads another config file. (#576, by @shiwng)
- The comment shows the previous score when it changed. (#581, by @shiwng)
- You get a warning when a pull request changes the config that judges it. (#577, by @shiwng)
- Clearer messages when a comment cannot be posted (#544, by @Hiue259), when a run stops with an error (#574, by @shiwng) and when a limit fails (#558, by @Pybsama). Comment requests are tried again after a short outage. (#575, by @shiwng)
- The job summary has its own, larger limit. (#528, by @Murtuza-Chawala)
- Commits that others merged into the base branch are no longer scored as yours. (#580, by @shiwng)

## New rules, all on by default

- `edit-marker`: edit blocks and Git conflict markers left in a file. High. (#568, by @shiwng)
- `chat-citation`: citation markers pasted from a chat. High. (#569, by @shiwng)
- `chat-reply-commit`: a chat reply pasted into a commit message. Medium. (#540, by @Pybsama)
- `commented-out-code`: two or more comment lines in a row that are all code. Low. (#634)

## More is found

- New file types: Astro (#585), Protobuf, Prisma, Bicep, GraphQL, HCL and CMake (#584), F#, GLSL, HLSL, WGSL, Metal, Nim, Crystal, GDScript and fish (#583), all by @shiwng. Also `Jenkinsfile` and Ruby build files such as `Podfile` (#541, by @Pybsama), and Python `.pyw` and `.pyi` (#627, by @volkan-creator).
- `type-escape` knows `@ts-nocheck`, `as unknown as T` and `Promise<any>`. (#632)
- `secret-fallback` reads more forms in TypeScript, Vue, Svelte and Python. (#542, by @monchorox)
- `placeholder-test` covers Java, Kotlin, C#, Go, Rust and Swift (#567, by @shiwng), and tests with a parameter (#525, by @jay23606).
- `catch-rethrow` covers Kotlin, PHP and typed TypeScript. (#562, by @jay23606)
- `empty-catch` finds blocks with only blank lines (#532, by @Amaann190) and more Go checks (#545, by @DonFazen).
- `debug-leftover` knows `ipdb`, `pudb` and `binding.break`. (#529, by @Pybsama)
- More comments are read in HTML, Vue and Svelte (#531, by @25mohit), Terraform (#539, by @Amaann190), and C, JavaScript and CSS (#623, by @omerdeb).

## Fewer false findings

- Text inside multi-line strings is no longer read as a comment in Dart, C++, PHP, Elixir and Zig (#637), Lua (#624, by @omerdeb), Groovy (#560, by @flaviomartil), and TOML, Terraform and Perl (#527, by @arthurMPBBY).
- Nested block comments in Swift and Dart end in the right place. (#621, by @omerdeb)
- Better judgement in `disclaimer-comment` (#521, by @maxrodes74-dot), and in `restating-comment` (#565), `placeholder-value` (#564), `ai-attribution` (#563), `debug-leftover` (#566), `catch-rethrow` (#579) and `placeholder-test` (#578), all by @shiwng.
- Generated files from Android tools, protoc and .NET are skipped. (#559, by @Debykyl88)
- Quoted text and the subjects Git copies into commit messages are skipped. (#530, by @Debykyl88)
- Ignore markers in a Markdown code fence are examples now. (#522, by @jayantkjais)

## Fixes

- Large changes are read with a few Git calls, so they are checked much faster. (#628)
- A diff header with many tabs could hold the check for seconds. (#631)
- Paths work with short folder names on Windows and another letter case on macOS. (#616)
- The Action refuses a `paths` pattern that could never match. (#561, by @imanhaikal)
- A submodule update no longer scores the files inside it. (#547, by @Pybsama)
- The GitLab recipe compares with the target branch of the merge request. (#543, by @jay23606)
- The `pull_request_target` recipe is updated for `actions/checkout@v7`. (#636)

## Upgrading

No CLI flag or Action input was removed, but some runs can change:

- **Scores can go up.** Four new rules are on by default and more file types are checked. To start softly, set a new rule to `"warn"` or `"off"`.
- The package has an official entry point now, so an import of a file inside it, such as `src/run.js`, no longer works. Use `check()`.
- Use the new flags and `"warn"` only after you update a pinned version. An older version stops with exit 2 on a flag it does not know.

Workflows on `tisankanj/slop-check@v1` get this release automatically. The pre-commit examples now use `rev: v1.11.0`. Every change is listed in the [changelog](https://github.com/tisankanj/slop-check/blob/v1.11.0/CHANGELOG.md#1110---2026-12-29).

## Thanks

Thank you to @25mohit, @Amaann190, @arthurMPBBY, @Debykyl88, @DonFazen, @flaviomartil, @Hiue259, @imanhaikal, @jay23606, @jayantkjais, @maxrodes74-dot, @monchorox, @Murtuza-Chawala, @omerdeb, @Pybsama, @shiwng and @volkan-creator.

Ideas and feature requests are welcome in [Discussions](https://github.com/tisankanj/slop-check/discussions/categories/ideas).

