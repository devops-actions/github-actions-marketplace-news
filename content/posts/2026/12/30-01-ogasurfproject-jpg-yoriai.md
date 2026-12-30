---
title: YORIAI effective judges
date: 2026-12-30 01:44:44 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.24
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  YORIAI measures the independence of AI models by comparing their answers across multiple rounds and panels. It calculates the number of effective voters (independent judgements) a panel holds compared to what they would score if their choices were unrelated. The action automates this process, allowing users to measure the quality of AI models or human judges in terms of independent decision-making.
  
  The summary is concise, professional, and user-focused, providing a clear understanding of the main purpose, functionality, and key capabilities of the YORIAI GitHub Action.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.24**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

YORIAI measures the independence of AI models by comparing their answers across multiple rounds and panels. It calculates the number of effective voters (independent judgements) a panel holds compared to what they would score if their choices were unrelated. The action automates this process, allowing users to measure the quality of AI models or human judges in terms of independent decision-making.

The summary is concise, professional, and user-focused, providing a clear understanding of the main purpose, functionality, and key capabilities of the YORIAI GitHub Action.

## What's Changed

The packages and the Action at 0.16.24: `npm install yoriai@0.16.24` (npm, with provenance) and `pip install yoriai==0.16.24` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai@v0.16.24`.

**A piece of any of the 240 answers**

Four small open judges hold 2.067 independent votes on 60 questions. That number is made of 240 answers, each signed inside a locked machine. Until now one of them was cut into pieces that a phone or a laptop can calculate again. Now all 240 are: 3,519,349 pieces.

```
npx yoriai pieces 10 --any               # ten pieces, drawn on your computer from all pieces of all answers
npx yoriai pieces 5 --of granite/F07     # five pieces of one answer
npx yoriai chain                         # its sixth link now draws from all 240
```

No model has to be fetched. A piece needs 1 to 5 MB, and Node.js 20 or later. On a phone: [pieces.yoriai-ai.com/all](https://pieces.yoriai-ai.com/all).

**Where it comes from**

- Four kinds of machine at GitHub (Linux on x86-64 and on ARM, macOS, Windows) gave every answer once more from its maker's file, wrote the numbers between the steps down, and did every piece again. All of them wrote the same list: [`records/pieces-2/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/pieces-2).
- The numbers themselves, 286 GB, lie in the releases of [`yoriai-numbers`](https://github.com/ogasurfproject-jpg/yoriai-numbers). Whoever keeps them does not have to be trusted: what your computer fetches is compared with the fingerprints in the package before it is used.

**What the council said to sixty harder items**

`npx yoriai council` puts a question to four small open judges, and anybody can count the votes again. Its second record is here: the sixty items of following 60, whether an answer keeps to a rule, with the right answers computed by a program. The record is the same file on three kinds of machine. It decided 39 of the sixty, 28 of them rightly and 11 wrongly, and left 21 open. Leaving out the votes that turn with the order of the options, which looked useful on the first twelve disputes, did not make the decisions better here. All of it, as it came out: [`records/council-1/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/council-1).

The next two questions, scope 60 and grounding 60, are not asked yet. Their plan says beforehand what is expected and how it is tested: [`records/council-2/PLAN.md`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/council-2/PLAN.md).

**What it does not show**

You draw a few pieces, not all. A wrong piece shows only to whoever draws it. And it is about whether an answer is the model's, not whether it is right: in the 240 signed answers, the majority of the four was right on 53% of the questions.

No file that computes a number changed, and `VERSION` stays 0.16.0.

