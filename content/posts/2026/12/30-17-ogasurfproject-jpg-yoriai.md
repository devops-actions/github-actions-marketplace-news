---
title: YORIAI effective judges
date: 2026-12-30 17:38:45 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.26
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  YORIAI measures whether AI models or other panels hold independent judgements by comparing their agreement with what they would score if their choices were unrelated. It calculates effective voters, the number of truly independent judgements, and compares it to baselines based on random mixing. YORIAI can process various data sources including promptfoo, Inspect AI, DeepEval, and OpenTelemetry for evaluation runs. The results are displayed either in a browser or through a command-line interface.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.26**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

YORIAI measures whether AI models or other panels hold independent judgements by comparing their agreement with what they would score if their choices were unrelated. It calculates effective voters, the number of truly independent judgements, and compares it to baselines based on random mixing. YORIAI can process various data sources including promptfoo, Inspect AI, DeepEval, and OpenTelemetry for evaluation runs. The results are displayed either in a browser or through a command-line interface.

## What's Changed

The packages and the Action at 0.16.26: `npm install yoriai@0.16.26` (npm, with provenance) and `pip install yoriai==0.16.26` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai/council@v0.16.26`.

**A text of yours can no longer look like a line of ours**

Two sides who agree on a clause compare its fingerprint, the line `CLAUSE` and 64 digits that `npx yoriai clause read clause.json` prints last. A text of the clause may run over several lines, and one of those lines could read `CLAUSE` and another fingerprint. The last line was always the right one, but somebody in a hurry, or a program that takes the first line it finds, could have been led to the wrong one. We found this by attacking our own tools.

Every further line of somebody else's text is now printed with six spaces before it, in the npm package and in the Python one. What would move the cursor or change colours is shown as a question mark. The same holds for the council's question and for what a record says of its judges.

Nothing that is written to a file changed: clauses, statements, questions, records and rulings are the same as before, byte for byte. [`vectors/clause-v1.json`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/vectors/clause-v1.json) has eight cases more, 156 in all, and the first 148 are as they were.

**A clause without a command line**

[clause.yoriai-ai.com](https://clause.yoriai-ai.com) does everything of a clause in the browser but asking the judges: write one, read one that was sent to you, write down what each side says, and check a ruling. What you type stays on your device: the page has no server to send to, and its policy lets the browser connect nowhere. In English and Japanese.

**The first ruling**

The plan was public before the judges were asked. On three kinds of machine the four small judges came to the same record and so to the same ruling, and to the answer the plan had fixed beforehand: [`records/clause-1/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/clause-1). One made-up case shows that two sides can get the same ruling. It does not show how often such rulings are right; sixty new disputes with sealed answers are being asked now ([`records/council-3/PLAN.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/records/council-3/PLAN.md)).

**A fourth check by somebody outside**

Somebody outside our companies did one piece of an AI's answer again on an Android phone and got the recorded bits: [`VERIFIED.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/VERIFIED.md#pieces-done-on-other-peoples-devices).

No file that computes a number changed, and `VERSION` stays 0.16.0.

