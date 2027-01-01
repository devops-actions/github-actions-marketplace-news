---
title: Linkguard Markdown Check
date: 2027-01-01 02:02:58 +00:00
tags:
  - Aws-Abdulsattar
  - GitHub Actions
draft: false
repo: https://github.com/Aws-Abdulsattar/Linkguard
marketplace: https://github.com/marketplace/actions/linkguard-markdown-check
version: v0.6.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  Linkguard checks Markdown documents for broken links, including permanent redirects, and automatically fixes them if specified. It also verifies internal link references, handles autolinks, and ensures included files exist on the page. It supports MDX and HTML image validation in addition to Markdown links.
---


Version updated for **https://github.com/Aws-Abdulsattar/Linkguard** to version **v0.6.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/linkguard-markdown-check) to find the latest changes.

## Action Summary

Linkguard checks Markdown documents for broken links, including permanent redirects, and automatically fixes them if specified. It also verifies internal link references, handles autolinks, and ensures included files exist on the page. It supports MDX and HTML image validation in addition to Markdown links.

## What's Changed

The false-positive release: since v0.5.0, seventeen external PRs tightened what Linkguard treats as a link, an anchor, and a file path — so valid Markdown stops being reported as broken, and real links hidden between backticks get checked again.

Thank you to the twelve contributors behind this release: @haseemajaz, @aditya0015raj, @shi1720, @AryanCodes352, @Orange-Kirk, @qiaobochi040726-source, @IamWasee, @GodBoii, @aprasad-atlassian, @Nitjsefnie, @FieldHacker, and @sunxiuguo.

## Added

- External `#fragment` links are reported as `[REVIEW]` when the anchor is missing from, or cannot be confirmed in, the destination HTML, instead of broken — headings may render client-side. Permanent redirect fixes preserve the fragment (#93, closes #52)
- Links to rendered pages (`./routing`, `ch03.html` in VitePress/mdBook projects) resolve to their Markdown source and anchors are checked there; folder links check `index.md` (#110, @Nitjsefnie, closes #68)
- Links to a repository's own GitHub pages (`../../releases`) are skipped; any other link leaving the repository is `[REVIEW]` (#112, @Nitjsefnie, closes #105)
- Template destinations containing `{{` or `{%` are skipped instead of reported as missing files, and MyST targets — `(label)=` lines and directive `:name:` options — count as anchors (#119, @Nitjsefnie, closes #69)

## Fixed

- Links between double backticks and between stray backticks in different table rows are checked again; a code span ends at a run of as many backticks as it started with (#117, @IamWasee, closes #90)
- Raw HTML anchor-scanning blocks end at their enclosing list item, comment markers in multiline quoted attributes stay literal, and list/Setext edge cases no longer hide heading anchors (#116, @sunxiuguo, closes #115)
- Multi-line HTML comments are ignored when collecting heading anchors, so a commented-out fence no longer hides later headings (#114, @FieldHacker, closes #95)
- A heading and a generated duplicate suffix sharing an ID no longer cause false missing-anchor reports (#109, @aprasad-atlassian, closes #98)
- ATX headings inside blockquotes, including nested quotes, are recognised as anchors (#94, @GodBoii, closes #58)
- Nested and multi-line link labels and single-quoted or parenthesised titles are extracted; redirect fixes point at the target line (#89, @Orange-Kirk, closes #66)
- YAML frontmatter is skipped when extracting links and anchors (#88, @IamWasee, closes #67)
- Fences close only at a matching fence line — same marker, at least the same length, no info string (#87, @IamWasee, closes #63)
- Heading anchors are built from rendered text — tags, emphasis, entities, reference links and badges resolve to their visible label (#86, @Orange-Kirk, closes #64)
- Links are no longer extracted from indented code blocks or after escaped brackets (#84, @AryanCodes352, closes #79)
- Angle-bracket destinations containing parentheses are no longer truncated (#83, @shi1720, closes #81)
- Backslash escapes in link destinations are decoded before checking (#82, @qiaobochi040726-source, closes #80)
- HTML `id=`/`name=` anchors are collected from any element (#76, @aditya0015raj, closes #57)
- Non-http(s) scheme and protocol-relative destinations are treated as external, not file paths (#73, @haseemajaz, closes #54)
