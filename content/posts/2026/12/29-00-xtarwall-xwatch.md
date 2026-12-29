---
title: XWatch by Xtarwall
date: 2026-12-29 00:34:00 +00:00
tags:
  - xtarwall
  - GitHub Actions
draft: false
repo: https://github.com/xtarwall/xwatch
marketplace: https://github.com/marketplace/actions/xwatch-by-xtarwall
version: v0.2.11
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  XWatch is an open-source security check that automatically detects and alerts on vulnerabilities in your app's codebase without requiring an AI key. It maps your app, identifies potential security issues, and provides fixes that can be applied by your coding agent. The action runs on various platforms including laptops, CI systems, and coding agents with local MCP servers (like Claude Code, Codex, and Cursor). XWatch is free to use but has usage limits; it falls back to offline checks if those limits are exceeded.
---


Version updated for **https://github.com/xtarwall/xwatch** to version **v0.2.11**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/xwatch-by-xtarwall) to find the latest changes.

## Action Summary

XWatch is an open-source security check that automatically detects and alerts on vulnerabilities in your app's codebase without requiring an AI key. It maps your app, identifies potential security issues, and provides fixes that can be applied by your coding agent. The action runs on various platforms including laptops, CI systems, and coding agents with local MCP servers (like Claude Code, Codex, and Cursor). XWatch is free to use but has usage limits; it falls back to offline checks if those limits are exceeded.

## What's Changed


- PHP: classes and functions reached only through Composer's autoloader are followed (XWATCH list 50, was silent):
  `use App\Pinger;` then `new Pinger($h)` or `Pinger::run($h)`, `use function App\run_ping;`, aliased and group uses,
  qualified names and same-namespace classes, through the composer.json PSR-4 / PSR-0 map and autoload `files`. Each
  composer.json of a monorepo is asked on its own. A file that cannot be placed or read, a broken map, a classmap, a
  truncated listing, a file with two namespaces or a spent budget makes the call listed (calls_unread or over_budget),
  never quiet. The PSR map is indexed once (caps 2,048 entries and 32 folders per prefix) and every probe is charged to
  the work budget. The PHP namespace scan has its own file and byte counters and no longer spends the linker's budget.
- PHP: a static call to a project class in another file (`Pinger::run($h)` through `require_once`) is followed. After
  `new`, the class constructor wins over a same-named function or method. A PHP base class with several link targets
  follows every target's constructor. Only a declared function is an exact match for a function call (a method of the
  same name is not). A cross-file link can now carry its targets and an unresolved marker together: every target is
  followed and the call is also listed when it carries input (a required file that declares the same short name in
  another namespace, a required file that cannot be read, a target without the method).
- PHP: Composer's vendor folder is one anchored rule: the root `vendor/` and `<composer.json folder>/vendor/`. A project
  folder named `vendor` anywhere else (for example `app/vendor/helpers.php`) is project code; a skipped file there is
  listed, no longer quiet. A composer.json inside a vendor folder adds no root and no autoload map.
- PHP: keywords (`NAMESPACE`, `USE`, `CLASS`, `EXTENDS`, `FUNCTION`) are read in any case in the route mapper too.
  Names keep their exact case (see Known gaps in the README).
- Python: a class in the handler's own file is followed like JS and PHP: an unknown, unreadable or skipped base is
  listed and an own `__init__` that runs a command is a hit (was silent). An inert local class no longer hides an import
  of the same name. With a truncated listing (over 20,000 files) a base from a declared non-stdlib requirement is listed.
- composer.lock: a project .php file the reader never read, or a truncated listing, voids composer.lock prefixes while the
  namespace scan is partial.
- C#: regression tests for the reader cases fixed in 0.2.10 (`!.`, generics, multi-line receivers, top-level static
  local functions, minimal-API lambdas calling a helper in another file).
- README: the cross-file coverage names Composer autoloading for PHP, and the known gaps for 0.2.11 are stated (PHP
  names in another case, Python constructors through a base in another file, Composer vendor edge cases).
- Brain client list (schema-v1 `CLIENT_VERSIONS`) gains 0.2.11.


