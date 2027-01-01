---
title: YORIAI effective judges
date: 2027-01-01 01:44:46 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.29
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action measures the independence of AI panels by comparing their agreement on questions to the expected level of agreement if answers were unrelated. It calculates the number of independent judgements (effective voters) and compares it against baselines. The action supports various input sources, including prompts from promptfoo or Inspect AI, DeepEval test runs, OpenTelemetry evaluations, and manual inputs.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.29**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

This GitHub Action measures the independence of AI panels by comparing their agreement on questions to the expected level of agreement if answers were unrelated. It calculates the number of independent judgements (effective voters) and compares it against baselines. The action supports various input sources, including prompts from promptfoo or Inspect AI, DeepEval test runs, OpenTelemetry evaluations, and manual inputs.

## What's Changed

The packages and the Action at 0.16.29: `npm install yoriai@0.16.29` (npm, with provenance) and `pip install yoriai==0.16.29` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai/council@v0.16.29`.

The last release added a watch that reads a clause and its statements before the judges are asked. This one makes it fit what people really write, and closes holes we found in it after it was out. No file of a clause, a question, a record or a ruling changes.

**Clauses**

- **The watch points, and no longer holds anybody back.** In 0.16.28 some findings switched off the buttons of the clause page and made the MCP tool return no question. Eight rounds of attacks by two AI agents of our house showed that rules of words err both ways: they caught a letter that thanks the judges of a show, a letter to a town council, "The painter's estimate: 2,000 dollars" and a price list with dotted lines, and missed the same trick in other words. Now there are two levels, `look` and `warn`; each finding names the line and says why, and the two sides decide. The page and the MCP tool follow with service 0.26.11. Of 722 ordinary texts in 21 languages, none gets a `look` in what one side says, and 8 do in what both sides say, each of which begins with a heading as the question prints it.
- **Texts that do not fit, in more languages.** How large a text is for a judge was worked out with rates that were short for some languages. The most: a long case in Georgian, Eastern Yiddish, Kabardian, Moro, Standard Arabic, Thai, Greek with all its accents or Hebrew could pass without a warning and then not fit. The rates are now set with four public tokenizers that give the recorded counts of the eight judges, on the Universal Declaration of Human Rights in 528 languages and on 108 kinds of lists and tables ([`records/tokens-1`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/tokens-1)). It is still a guess: at worst 1.12 times too low on the Declaration, and 1.25 times on the tables (single digits of other scripts), while the warning starts at four fifths of the room, a factor of 1.25. For other texts the guess is too high (1.8 times for Talysh, and before this release 2.6 times for the dotted lines of a price list), so it says that a text may not fit; the judges' engine counts exactly, and refuses what does not fit before any answer.
- **Pasted text.** A tab, the line ends of Windows or a character that shows nothing made a clause or a statement refused without saying where. The refusal now names the line. From service 0.26.11, [clause.yoriai-ai.com](https://clause.yoriai-ai.com) makes pasted text plain before it writes the file, and says what it changed.

**In the repository, not in the packages**

- A draft of version 2 of a clause, [`CLAUSE2.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/CLAUSE2.md), with two programs, 469 test cases and the 722 ordinary texts. It quotes what both sides say like what each side says, takes pasted text as it is, refuses no line for what it says, refuses statements that by its count do not fit before anybody is asked, and pins the way the judges are asked. It is not in use: whether the judges hold against statements that try to talk them into an answer is to be measured first.
- A test of the two clause pages in Safari, Firefox and Edge, [`clause-page/browsers-test.mjs`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/clause-page/browsers-test.mjs).

No file that computes a number changed, and `VERSION` stays 0.16.0.

