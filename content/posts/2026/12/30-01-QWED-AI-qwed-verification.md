---
title: QWED Protocol Verification
date: 2026-12-30 01:17:48 +00:00
tags:
  - QWED-AI
  - GitHub Actions
draft: false
repo: https://github.com/QWED-AI/qwed-verification
marketplace: https://github.com/marketplace/actions/qwed-protocol-verification
version: v21.0.0
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  QWED is an open-source verification layer that checks claims in LLM and AI-agent output using deterministic engines like SymPy, Z3, SQLGlot, and Python AST analysis. It ensures results are deterministically verifiable and fails closed for unverifiable claims. The action automates the process of verifying outputs from various models and agents by running them through these engines, providing a secure and reliable verification mechanism for AI-generated content.
---


Version updated for **https://github.com/QWED-AI/qwed-verification** to version **v21.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qwed-protocol-verification) to find the latest changes.

## Action Summary

QWED is an open-source verification layer that checks claims in LLM and AI-agent output using deterministic engines like SymPy, Z3, SQLGlot, and Python AST analysis. It ensures results are deterministically verifiable and fails closed for unverifiable claims. The action automates the process of verifying outputs from various models and agents by running them through these engines, providing a secure and reliable verification mechanism for AI-generated content.

## What's Changed

## v21.0.0: Protected Columns Behind a Bracketed Join or SQL_CACHE Are Refused, and Invoice Totals Are Exact

A major release. It fixes one advisory found in the project's own review: `SQLVerifier` admitted queries that read a protected column through the alias of a join in brackets, or after a keyword sqlglot does not know, such as `SQL_CACHE`. It also makes `money.verify_invoice_total` compare totals exactly, at each currency's minor unit.

The major version is for answers that change for the same input. **Read "Upgrading from 20.0.0" below before you install it.** Of the server's verification engines, only the SQL engine's answers change. There is no database change, no token format change and no new setting.

### Security fix (advisory)

Upgrading is recommended to anyone who uses `SQLVerifier` or `/verify/sql` with protected columns. The advisory is published once the packages are out, so its link opens from then.

| Advisory | Severity | Affects | Fix |
|---|---|---|---|
| [GHSA-f3fw-p8jx-g9vp](https://github.com/QWED-AI/qwed-verification/security/advisories/GHSA-f3fw-p8jx-g9vp) | medium | `SQLVerifier`, up to 20.0.0 | With a schema, a column list after the alias of a bracketed join renamed a protected column (`SELECT x FROM (users CROSS JOIN t) AS j(a, b, x, d)`), and when a subquery came first in the brackets the alias read every column of the tables after it (`SELECT j.* FROM ((SELECT id FROM t) q CROSS JOIN users) AS j`). Without a schema, `SELECT SQL_CACHE password_hash FROM users` was admitted: sqlglot reads a column `SQL_CACHE` with the alias `password_hash`, and MariaDB a keyword and the column. All are refused now. |

Without a schema, a column list after an alias is still admitted, as nothing says which column is which: pass `schema_ddl` to have it refused.

Its regression tests are in `tests/test_ghsa_f3fw_join_alias_and_keyword.py`.

### Upgrading from 20.0.0

- **SQL: `/verify/sql`, batch SQL items, and the SDKs' `verify_sql` with the LangChain and CrewAI tools built on it:**
  - a bare column given a protected column's name as its alias is refused, in every dialect, with a schema and without: `SELECT name AS password_hash` and `SELECT name password_hash`. Give it another alias;
  - with a schema, a column list after the alias of a bracketed join, or of a subquery that selects `*`, is refused when a table in it has a protected column;
  - for that check a subquery that selects `*` passes on every table in it, those in its `WHERE` included, so `SELECT x FROM (SELECT * FROM t WHERE id IN (SELECT id FROM users)) j(x)` is refused although `x` is `t.id`. Name the columns in the subquery instead.
- **`money.verify_invoice_total`, for library callers (#833):** totals are compared exactly unless you pass a tolerance. The subtotal, tax and total must be in a currency with a known minor unit, with no more places than it allows; an unknown currency, or an amount such as `JPY 108.01`, is refused even with a tolerance. To keep the old answers for amounts in cents, pass `tolerance=Decimal("0.01")`. No server route uses it.
- **A stored `proof_ref`:** `/verification-context/from-diagnostic` runs the engine again, so it refuses an answer 20.0.0 gave to a query this release refuses: verify the query again. Audit records and signed tokens are not affected.
- **Go:** the module path ends in `/v21`: change your imports.

**From 19.0.0 or earlier,** read "Upgrading to 20.0.0" and the sections before it in `CHANGELOG.md` too.

### Also in this release

- `verify_invoice_total`'s "Math error" message shows the amounts as given (`KWD 108.251`), not to two places, and an answer within a tolerance names it (#833). Contributed by @volkan-creator.

### Not fixed yet

- **`Money.round()` and `str(Money)` (#876):** they round to a cent, and show two places, whatever the currency.
- **`SchemaVerifier`, `pattern` (#868):** a schema's `pattern` has no time limit, so a costly one can keep the call running. Do not take patterns from people you do not trust.
- **TypeScript SDK where Node uses `HTTP_PROXY` (#856):** with `NODE_USE_ENV_PROXY=1` or `--use-env-proxy`, plain http to this machine still goes to that proxy, API key and query in clear text. Set `NO_PROXY=localhost,127.0.0.1`, and add the address you use if it is another.

### Soundness eval

This release carries `eval-results.json`: **220 known-answer claims** through the Math, Logic, SQL, Code and Schema engines, **0 accepted wrongly**. Check where it came from with:

`gh attestation verify eval-results.json --repo QWED-AI/qwed-verification --cert-identity https://github.com/QWED-AI/qwed-verification/.github/workflows/eval.yml@refs/heads/main`

### Verifying the server image

```bash
cosign verify docker.io/qwedai/qwed-verification:21.0.0 \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity "https://github.com/QWED-AI/qwed-verification/.github/workflows/docker-publish.yml@refs/tags/v21.0.0" \
  --certificate-github-workflow-trigger release
```

`SECURITY.md`, "Verifying the server image", has the SBOM and provenance checks.

### Upgrade

- PyPI: `qwed==21.0.0`
- npm: `@qwed-ai/sdk@21.0.0`
- crates.io: `qwed = "21.0.0"`
- Docker: `qwedai/qwed-verification:21.0.0`
- Go: `go get github.com/QWED-AI/qwed-verification/sdk-go/v21@v21.0.0`
- GitHub Action: `QWED-AI/qwed-verification@v21.0.0`

Full details: [`CHANGELOG.md`](https://github.com/QWED-AI/qwed-verification/blob/v21.0.0/CHANGELOG.md).

