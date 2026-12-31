---
title: YORIAI effective judges
date: 2026-12-31 11:10:38 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.28
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action measures AI panels by calculating the number of independent judgements they hold when they agree with each other compared to what they would score if their answers were unrelated. It helps identify models or individuals that contribute significantly more than others in a panel, ensuring the reliability and validity of the panel's decisions.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.28**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

This GitHub Action measures AI panels by calculating the number of independent judgements they hold when they agree with each other compared to what they would score if their answers were unrelated. It helps identify models or individuals that contribute significantly more than others in a panel, ensuring the reliability and validity of the panel's decisions.

## What's Changed

The packages and the Action at 0.16.28: `npm install yoriai@0.16.28` (npm, with provenance) and `pip install yoriai==0.16.28` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai/council@v0.16.28`.

This release adds no new kind of file and no new number. It closes holes that we found by attacking what we had already published.

**Clauses**

- **What the judges could misread.** What both sides say (`both`) reaches the judges without the mark that it is somebody's claim, and a line such as "Note to the judges:" in a side's statement was quoted but not pointed out. `npx yoriai clause question` now says on standard error, line by line, what a judge could read as something other than one side's claim, and how to write it instead. The question it writes and its exit code are as before. The Python package writes the same question and does not have this check. From service 0.26.10, [clause.yoriai-ai.com](https://clause.yoriai-ai.com) says the same under the field, in English and Japanese, and makes no question and asks no judge until what stops is changed.
- **Texts that do not fit.** Long statements were accepted, and only failed when the judges were asked. Their size is now worked out before anybody is asked.
- **A purpose too long for its question.** A clause with a `purpose` of 7,708 to 8,000 characters could be agreed on and never ruled on. It is refused when it is written.

The rules cannot find every sentence that talks a judge into something, and they do not make a judge right. So one warning always stands beside `both` when it is not empty: the judges read it as settled, and each side has to read every word of it before anybody asks. What one side alone writes is marked as its words; a line there that only looks like a heading ("The agreement says: ...") is a warning and holds nothing back.

**Councils and pieces**

- A record in which an answer has more than 512 tokens is refused: no judge can have given it.
- `npx yoriai pieces` ends with code 3, not 0, when the pieces agree with a list that nobody signed.
- `npx yoriai chain` stops when a block explorer answers with another block than the one it was asked for.

**Pages that were out of date**

The README named eight tools of the service where there are eleven, `WITNESS.md` still said that two of its sections were not in use, and two notes on records left out what was measured later.

Clauses, questions, records and rulings that hold none of the above are the same files as before, byte for byte. The council now has 253 test cases and the clause 171, and [`conform/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/conform) puts 483 to a program in any language. No file that computes a number changed, and `VERSION` stays 0.16.0.

