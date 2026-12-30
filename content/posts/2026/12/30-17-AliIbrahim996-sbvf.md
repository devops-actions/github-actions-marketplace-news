---
title: SBVF review
date: 2026-12-30 17:07:45 +00:00
tags:
  - AliIbrahim996
  - GitHub Actions
draft: false
repo: https://github.com/AliIbrahim996/sbvf
marketplace: https://github.com/marketplace/actions/sbvf-review
version: 1.23.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SBVF is a search-based application-security framework that uses Genetic Algorithm (GA), Cuckoo Search (CS), and Random Search (RS) to detect XSS, SQL Injection, and Clickjacking vulnerabilities in local web applications. It provides a modern Next.js dashboard with features like live scanner, finding detail, dependency advisories, AI-risk profile, and OSV scanning. The framework is self-contained and deploys to GitHub Pages for public access.
---


Version updated for **https://github.com/AliIbrahim996/sbvf** to version **1.23.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sbvf-review) to find the latest changes.

## Action Summary

SBVF is a search-based application-security framework that uses Genetic Algorithm (GA), Cuckoo Search (CS), and Random Search (RS) to detect XSS, SQL Injection, and Clickjacking vulnerabilities in local web applications. It provides a modern Next.js dashboard with features like live scanner, finding detail, dependency advisories, AI-risk profile, and OSV scanning. The framework is self-contained and deploys to GitHub Pages for public access.

## What's Changed

### Added

- **Automated MCP Registry publishing on each release.** After a release is published
  to PyPI, CI now publishes `server.json` to the official MCP Registry
  (`registry.modelcontextprotocol.io`) via a new reusable workflow — authenticated with
  GitHub Actions OIDC (no secret), after waiting for the new version to be live on PyPI.
  A pre-tag guard fails the release if the `server.json`, `.claude-plugin/plugin.json`
  and `__version__` versions disagree or the README's `mcp-name:` ownership marker is
  missing. Added the mcprush.com MCP-server badge to the README.
- **Distribution prep for the public directories.** The MCP tools now carry
  `readOnlyHint` annotations and titles (a listing requirement); a ready
  `server.json` (valid against the MCP registry 2025-12-11 schema) and the PyPI
  `mcp-name:` ownership marker are in place for the official MCP registry; and
  `PUBLISHING.md` documents every channel (Claude Code plugin, MCP registry, the
  remote-only connector directory, MCPB bundles, OpenAI/ChatGPT) with what is ready
  and what each needs. A test keeps `server.json`'s version in sync with the package.
- **PyPI distribution name is `provenra`** (the import package stays `sbvf`). A new
  `provenra` console script runs the MCP server, so `uvx provenra` launches it —
  the convention the registry's `uvx` runtime hint expects. `server.json`'s
  `identifier` points at `provenra`.
- **Yii 1 SQL-injection coverage (PHP depth).** The analyzer now recognises Yii 1
  request sources — `Yii::app()->request->getParam()` / `getQuery()` / `getPost()`,
  also through `->getRequest()` — with the parameter and method recovered for live
  confirmation (a bare `->getParam(` is not treated as a source). New SQL sinks:
  a tainted, dynamically-built string in a `CDbCriteria` raw-SQL property
  (`condition`/`order`/`group`/`having`/`join`/`select`), `addCondition()`, or the
  `new CDbCriteria(array('condition' => …))` constructor; and an ActiveRecord finder
  on an AR model receiver (`Model::model()->findAll("n=" . $input)`, a tainted
  array condition, or a pre-built condition variable; the `*BySql` finders are raw
  SQL). Taint now flows through `foreach ($input as $v)` to the loop variable. Bound
  forms stay clean — a parameterised condition with a `params` array, `compare()`,
  `findByPk()`, an in-memory `collect($x)->find()`, a non-model `$repo->find()`, and
  `foreach (array_map('intval', …) as $i)` are not flagged.
- **Path traversal and open redirect for PHP.** The analyzer now reports request-
  controlled filesystem paths into `file_get_contents`/`file_put_contents`/`fopen`/
  `readfile`/`unlink`/`copy`/`rename`/`move_uploaded_file` and friends as path
  traversal (CWE-22), and `header('Location: ' . <request>)` as an open redirect
  (CWE-601) — both already emitted for JavaScript and Python, now at parity for PHP,
  with the finding reaching a tainted path through a same-file helper. Request taint
  flows through a one-hop variable and a variable's reassignments. Safe twins stay
  clean: a fixed on-site redirect prefix (`view.php?id=…`) or a constant host before
  the taint; `urlencode()`; a `$_SERVER` self-link ("go back") redirect; reading the
  request body with `file_get_contents('php://input')`; a URL fetch (`http(s)://` /
  `ftp://`); an upload temp path (`$_FILES[…]['tmp_name']`) or an upload-derived
  name alone; a constant-table lookup keyed by user input; and a `realpath()` result
  checked against a base directory. A path mixing an excluded source with a real
  request source (`$_FILES` name plus `$_GET`) still fires.

### Fixed

- **Fewer false positives on Yii code.** `CHtml::encode()`, `CHtml::hiddenField()`
  and `CActiveForm::validate()` are now recognised as output-safe, so echoing their
  result is no longer reported as XSS; and the `include`/`require` sink no longer
  matches the bare word inside a string literal (e.g. the word "include" in a log
  message), which was reported as a high-severity file inclusion.
- **Per-function taint scoping (PHP).** A local variable tainted in one function no
  longer leaks into a sibling function, so a tainted `$id` in one controller action
  stops producing a false positive on a clean `$id` in another. Each function body
  is its own taint scope (closures and `fn` stay with the enclosing scope); only
  variables declared `global` cross between a function and the file scope. Calls
  through `$this->`, `self::` and `static::` to a same-file method now resolve to
  that method's summary, so a sink reached through such a wrapper is still found.

### Security

- **Signed, automated PyPI releases.** Releases now publish to PyPI from CI via
  Trusted Publishing (OIDC, no stored token) with [PEP 740](https://peps.python.org/pep-0740/)
  attestations, and the sdist/wheel attached to each GitHub Release carry build-provenance
  attestations verifiable with `gh attestation verify <file> --repo AliIbrahim996/sbvf`.

