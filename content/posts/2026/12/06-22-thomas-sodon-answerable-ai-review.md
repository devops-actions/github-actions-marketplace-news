---
title: Answerable AI Review
date: 2026-12-06 22:36:12 +00:00
tags:
  - thomas-sodon
  - GitHub Actions
draft: false
repo: https://github.com/thomas-sodon/answerable-ai-review
marketplace: https://github.com/marketplace/actions/answerable-ai-review
version: v0.1.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Answerable AI Review GitHub Action is designed to automate the process of analyzing code changes in pull requests using Claude. It helps identify and resolve issues before merging, ensuring high-quality code quality through AI-driven reviews. The action reads PR diffs, sends them to Claude for structured feedback, and posts the findings as inline review comments. It blocks merge until all issues are addressed or verified by Claude, providing a continuous feedback loop for maintaining clean and bug-free code bases.
---


Version updated for **https://github.com/thomas-sodon/answerable-ai-review** to version **v0.1.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/answerable-ai-review) to find the latest changes.

## Action Summary

The Answerable AI Review GitHub Action is designed to automate the process of analyzing code changes in pull requests using Claude. It helps identify and resolve issues before merging, ensuring high-quality code quality through AI-driven reviews. The action reads PR diffs, sends them to Claude for structured feedback, and posts the findings as inline review comments. It blocks merge until all issues are addressed or verified by Claude, providing a continuous feedback loop for maintaining clean and bug-free code bases.

## What's Changed

## [0.1.3](https://github.com/thomas-sodon/answerable-ai-review/compare/v0.1.2...v0.1.3) (2026-12-06)


### Bug Fixes

* 'to be merged' takes a fix back anywhere; a pasted finding's note names where the answer went ([5f17ad7](https://github.com/thomas-sodon/answerable-ai-review/commit/5f17ad74ec10be0680b3481daa2bdd648ced0cdd))
* a bracketed note straight after a reference is read; more not-landed words ([b41b226](https://github.com/thomas-sodon/answerable-ai-review/commit/b41b226e837a91c96f130507b355fd73f84d9980))
* a fix conditional on landing doesn't count, whatever the punctuation ([55c1da0](https://github.com/thomas-sodon/answerable-ai-review/commit/55c1da0cdd76dd8436412ffeae6028b97b6e2340))
* a fix that falls short or hasn't landed after a separator doesn't count ([8d99d26](https://github.com/thomas-sodon/answerable-ai-review/commit/8d99d263548492f5a1ff4c7893554c03d96fe080))
* a plain verdict has to follow its handle ([455cab0](https://github.com/thomas-sodon/answerable-ai-review/commit/455cab0675078d274b93c2430ea7e9e2e77b54ed))
* a plain verdict has to start the answer ([ddcf9a1](https://github.com/thomas-sodon/answerable-ai-review/commit/ddcf9a129d7b2f7acdb59bf76f4621a05012ba6c))
* a plan after a comma doesn't count as a fix either ([266d92b](https://github.com/thomas-sodon/answerable-ai-review/commit/266d92baa9daf8ef822cbf027996bb35d4a4a1ba))
* allow brackets and code spans in the aside before a plain fix ([f28603d](https://github.com/thomas-sodon/answerable-ai-review/commit/f28603d408bed3b9865bb8b9b1d3d69015dc7466))
* an aside must be a label, and a fix taken back later doesn't count ([192f698](https://github.com/thomas-sodon/answerable-ai-review/commit/192f6987a6dc15ebe0b5d384f6fa6f84b93d2632))
* an unticked to-do or a put-off verdict is no answer ([6612135](https://github.com/thomas-sodon/answerable-ai-review/commit/661213543aa62101c446e08e72902f495826ecdb))
* answer regexes read a long line in linear time; more not-landed words ([91fd465](https://github.com/thomas-sodon/answerable-ai-review/commit/91fd46596531a0b3248f3aecc9a2b9b5d92b04d5))
* any negation takes a fix back; a plan in brackets or quotes counts ([a19d360](https://github.com/thomas-sodon/answerable-ai-review/commit/a19d3600d62f14b7c99f5ace4377caf6cb8b1845))
* check a question mark after a separator apart from the plan regex ([483aeb0](https://github.com/thomas-sodon/answerable-ai-review/commit/483aeb050bb52410d86c8cde121124700fe463f1))
* count an overflow acknowledgement written in plain words ([4e02425](https://github.com/thomas-sodon/answerable-ai-review/commit/4e02425de249dc5ec821b5b9793b40d0bca6a77b))
* count plain fixes only, and read only the fix's own clause ([c728f3a](https://github.com/thomas-sodon/answerable-ai-review/commit/c728f3a6ba7bac1dee2869c790641d2afcf0f223))
* count plain verdicts in Markdown, not questions ([373a142](https://github.com/thomas-sodon/answerable-ai-review/commit/373a1420e478c468313f3e3c871f306de04778c9))
* name a missing roll-up marker as why an overflow acknowledgement was not counted ([2276f89](https://github.com/thomas-sodon/answerable-ai-review/commit/2276f898ed078c49c9c0bffce05a82cb949119c7))
* plan words later in the clause after a separator count too ([69022ca](https://github.com/thomas-sodon/answerable-ai-review/commit/69022caa44b7440cb408e13a79235681b22e8169))
* read the clause after the fix's own whatever comes before the separator; a commit named as the cause doesn't count ([40b2318](https://github.com/thomas-sodon/answerable-ai-review/commit/40b23185df9a4497ad6a038562124cf8bacabf5c))
* say a plain fix was held back by a word, not that it had no verdict ([8caf1db](https://github.com/thomas-sodon/answerable-ai-review/commit/8caf1dbf68f5316ac090ac9afa42885feebe4635))
* say how to answer an overflow finding, and why an acknowledgement was not counted ([360b59f](https://github.com/thomas-sodon/answerable-ai-review/commit/360b59fd77cb8a3887d573fc18a5f24a699b17ca))
* say how to answer an overflow finding, and why an acknowledgement was not counted ([1c342f0](https://github.com/thomas-sodon/answerable-ai-review/commit/1c342f0798f7efdb74c07ddb18256e225b46e205))
