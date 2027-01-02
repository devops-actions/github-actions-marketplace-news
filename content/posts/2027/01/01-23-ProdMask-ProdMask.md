---
title: "prodmask scan"
date: 2027-01-01 23:17:34 +00:00
tags:
  - "ProdMask"
  - GitHub Actions
draft: false
repo: "https://github.com/ProdMask/ProdMask"
marketplace: "https://github.com/marketplace/actions/prodmask-scan"
version: "v0.20.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**prodmask** is an open-source tool that audits live MySQL/MariaDB databases and staging environments for personal data, secrets, and real-world effects. It identifies sensitive information such as emails, phone numbers, card numbers, API keys, and scheduled activities before they reach real customers or are accessed by coding agents. The action provides a command-line interface to scan databases and generate reports with tokenized personal data, making it suitable for developers and security teams to identify potential vulnerabilities in staging environments."
---


Version updated for **https://github.com/ProdMask/ProdMask** to version **v0.20.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/prodmask-scan) to find the latest changes.

## Action Summary

**prodmask** is an open-source tool that audits live MySQL/MariaDB databases and staging environments for personal data, secrets, and real-world effects. It identifies sensitive information such as emails, phone numbers, card numbers, API keys, and scheduled activities before they reach real customers or are accessed by coding agents. The action provides a command-line interface to scan databases and generate reports with tokenized personal data, making it suitable for developers and security teams to identify potential vulnerabilities in staging environments.

## What's Changed

**If an agent reads a real database through `prodmask mcp`, update to v0.20.1.** In v0.15.0 to v0.20.0, `mcp` could show whole columns of personal data and secrets that it should have replaced. Only `mcp` is affected: `scan`, `leak-check` and `evidence verify` never show rows. What an agent reads goes to the model provider you use it with.

If an agent read real data through one of those versions, change the passwords and keys it may have read.

### What could show

A column that a statement gives a new name, where the statement names its table more than once:

```sql
SELECT last_name AS item FROM customers WHERE id = (SELECT MAX(id) FROM customers)
```

The same with a table joined to itself, with `EXISTS` or `IN` on the same table, and where a column has its table's name, as in `SELECT address AS home FROM address`. Such a column was judged by its new name and its values alone. So what has no form of its own could show as stored: names, street addresses, birth dates, ID numbers, passwords typed as they are, API keys without a known prefix, and phone numbers without a country code. Text with a known form, such as an email address or a key that starts with `sk_live_`, was replaced already, and so was a column under its own name.

### What an agent sees now

Such a column is replaced as in a statement that names the table once. Harmless columns still show.

The [coding agents guide](https://github.com/ProdMask/ProdMask/blob/main/docs/coding-agents.md#what-it-doesnt-catch) lists what still shows. The largest part is columns that a statement computes, such as `CONCAT(first_name, ' ', last_name) AS customer`, or renames in a subquery, a CTE or a `UNION`, or as it comes from one or from a view.

`prodmask scan` finds what a plain copy of a MySQL or MariaDB database would carry into staging: personal data, secrets, and settings that would email or charge real customers. It only reads, and its reports never contain the sampled values.

Download the archive for your system and check it against `checksums.txt`. The [README](https://github.com/ProdMask/ProdMask#install) shows how.

## Changelog
* ea4bea41e486ea66726410fb65113170f590b7f2 Name v0.20.1 in the changelog
* 75f0f4b84878ee988a581d5e53d70b1379434aa7 Replace a renamed column where a statement names its table more than once
* b892554507fcb6c21b310112826f9448f07250c3 Say in the README how to check where a release was built
* 3e0b5facaab463a834dcd9bc272c1341d4e802d1 Use v0.20.0 in the README examples, the coding agents guide and the pinned CI job


