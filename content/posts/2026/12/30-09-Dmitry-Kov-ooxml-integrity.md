---
title: ooxml-integrity
date: 2026-12-30 09:25:33 +00:00
tags:
  - Dmitry-Kov
  - GitHub Actions
draft: false
repo: https://github.com/Dmitry-Kov/ooxml-integrity
marketplace: https://github.com/marketplace/actions/ooxml-integrity
version: v0.17.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `ooxml-integrity` GitHub Action compares edited Microsoft Word documents with their original versions, identifying lost comments, tracked changes, and footnote discrepancies. It checks whether text fits its box in PowerPoint presentations. The action runs locally without rendering or external services, providing detailed error messages for easy debugging. Users can integrate it into CI pipelines to ensure document integrity.
---


Version updated for **https://github.com/Dmitry-Kov/ooxml-integrity** to version **v0.17.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ooxml-integrity) to find the latest changes.

## Action Summary

The `ooxml-integrity` GitHub Action compares edited Microsoft Word documents with their original versions, identifying lost comments, tracked changes, and footnote discrepancies. It checks whether text fits its box in PowerPoint presentations. The action runs locally without rendering or external services, providing detailed error messages for easy debugging. Users can integrate it into CI pipelines to ensure document integrity.

## What's Changed

# ooxml-integrity 0.17.0

A comment about a fee can end up on the renewal date while both passages
and the comment survive. Comparing the edited DOCX with its source now
reports that move as `FID021` ERROR. Accepting a missing list number in
the same paragraph leaves the comment error visible.

Before upgrading, [review your baseline](#review-your-baseline) and
check which warnings your CI job should block. The default threshold
remains `error`.

## What can fail a previously passing check

| Input | Result at the default threshold |
| --- | --- |
| An unchanged review comment moves between two disjoint, identifiable passages in the main text that both survive the edit | `FID021` for each move, including chains and cycles. A reciprocal swap still gives one `FID017`. [Matching limits](../../evidence/docx-moved-comment-anchors/README.md) |
| A paragraph style refers to an undefined list | `NUM001`–`NUM003` when a paragraph with text uses the style. If the source defines list markers and its styles are unreadable, comparison fails with `FID000`. |
| Tracked changes in a footnote, endnote, header or footer have invalid IDs or misplaced text | `REV001`–`REV004`. IDs are checked within each XML part. An unusable header or footer relationship can give `REV008`. [Coverage and limits](../coverage.md#revision-checks-in-related-parts) |
| A required edit is missing and the file was passed by an absolute path or a path containing `..` | Equivalent paths now apply the same scoped expectation. A missed edit can give `EXP001`. |
| A ZIP member cannot be read | `PKG001` on the affected file. The batch continues. An unreadable comparison source gives `FID000`, including for damaged media. |

## What stops a job with `--fail-on warn`

- A paragraph lost from the main text without a tracked deletion can give
  `FID014` WARN. Moves, splits, joins and rewordings stay INFO. If a baseline
  accepts a volume loss (`FID003`), each [additional qualifying loss](../configuration.md#additional-paragraph-losses)
  in the same range now warns. A visible `FID003` still covers the loss
  without a second warning.
- A list item that loses the number or bullet supplied by its style gives
  `FID020` WARN, grouped by style. A replacement marker still counts as present.
  If all losses for a style are intentional, use its style ID, for example
  `--expect FID020:style=Clause`.
  [Cases and limits](../../evidence/docx-style-lists/README.md)

## Review your baseline

Baseline v4 remains readable. Check the findings that return before
recording any of them again.

- If you tried the development version that used `FID020` for moved
  comments, change those expectations, ignores and severity overrides to
  `FID021`. Otherwise they could apply to list items instead.
- `PKG004`, `REL002` and ambiguous `STY001` locations now distinguish a
  warning from an error before project overrides.
- `FID016` distinguishes losing the last field of a kind from losing some.
- An accepted move no longer covers a standalone paragraph loss
  (`FID014`). If an older baseline accepted a move alongside `FID003`,
  review the original edit and refresh the baseline from the approved
  files. The old entry can still hide a later loss of that paragraph.

The CLI and Python verdict count baseline and configuration suppressions
separately. The verification report, coverage and Doctor schemas remain
at v1. See the [upgrade guide](../compatibility.md#upgrading-from-0160-to-0170)
for affected keys and the new coverage items.

## PowerPoint, Python and configuration

- A slide can gain or lose an overflow finding. The checker reads
  [inherited text settings](../../evidence/pptx-inherited-layout/README.md)
  and equivalent percentage forms such as `120%` and `120000` for line
  spacing. A stored shrink can reduce measured text size. An inherited
  autofit request alone cannot clear an overflow. Unreadable values used
  in layout give `PKG002`.
- Supply raised [archive limits](../archive-limits.md#reusing-a-loaded-package)
  again when reusing a trusted `LoadedPackage`, for example
  `verify(pkg, limits=pkg.limits)`. Omit them to apply the ordinary defaults.
  Exceeding a limit gives `PKG007` on the target or `FID000` on the source.
- `check_many()` preserves every input in order, including repeated labels.
  One raw byte string gets the key `<bytes>`. Two get `<bytes> #1` and
  `<bytes> #2`. Give in-memory documents distinct labels for stable keys
  when reordering a batch.
- Quote dates and times in TOML `match` tables. Unquoted dates and times
  and non-finite numbers cause a configuration error (exit 2). A failed
  JSON encoding no longer ends an MCP session.

Coverage reuses revision and slide layout results. DOCX comparison also
avoids repeated work on tables with unchanged text or one unambiguous edit.
The [Word observations](../../evidence/docx-content-controls/README.md)
clarify what a missing content element means. `SDT001` and `SDT002` remain
structural errors.

## GitHub Action

Use this pin once the release tag is published.

```yaml
- uses: Dmitry-Kov/ooxml-integrity@v0.17.0
  with:
    files: out/edited.docx
    against: input/original.docx
    config: none
    fail-on: error
```

[Candidate validation and limitations](../../evidence/releases/0.17.0/README.md)

