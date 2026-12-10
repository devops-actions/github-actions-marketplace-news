---
title: RAGShift
date: 2026-12-10 14:50:56 +00:00
tags:
  - ShivamSrivastava0
  - GitHub Actions
draft: false
repo: https://github.com/ShivamSrivastava0/RAGShift
marketplace: https://github.com/marketplace/actions/ragshift
version: v0.4.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:**
  
  RAGShift is a tool that automates the selection of Retriever, Embedder, and Chunk Size settings for RAG models. It evaluates these settings on unseen questions to find the best combination, which is then used to build an index that can be searched efficiently. The tool uses techniques like embedding models, chunk size optimization, retrieval setup testing, and compression to minimize search times while maintaining relevance.
---


Version updated for **https://github.com/ShivamSrivastava0/RAGShift** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ragshift) to find the latest changes.

## Action Summary

**Summary:**

RAGShift is a tool that automates the selection of Retriever, Embedder, and Chunk Size settings for RAG models. It evaluates these settings on unseen questions to find the best combination, which is then used to build an index that can be searched efficiently. The tool uses techniques like embedding models, chunk size optimization, retrieval setup testing, and compression to minimize search times while maintaining relevance.

## What's Changed

How small can your vector index get before search gets worse? RAGShift tries int8, binary and Matryoshka compression on your own data and tells you which ones are safe to ship, with a confidence interval, with or without relevance labels.

    pip install "ragshift[models,speed]"
    ragshift shrink --vectors docs.npy --queries queries.npy

### Highlights
- **Works on vectors you already have**, from any model (OpenAI, Cohere, open source) and any vector database. No labels needed.
- **Label-free check you can trust:** on 3 models and 5 BEIR datasets (78 cases) it made the same ship / don't-ship call as relevance labels 76 times, and never said ship when labels said no.
- **Measures speed, not just size:** binary+rescore is 32x smaller and 15-18x faster in FAISS; float16 and int8 save memory but search slower.
- **The model matters:** binary+rescore is lossless on bge-small and bge-base but costs e5-small-v2 up to 0.089 nDCG@10. RAGShift tells you which case you are in.
- **Also checks pipeline changes** (new embedding model, chunk size, top-k): verdict, which component caused a drop, and the cheapest setup that still passes.
- **GitHub Action:** report in the job summary, the job fails when the gate fails, and every run writes a verifiable `proof.json`.

Full benchmark tables, including misses: [docs/BENCHMARKS.md](https://github.com/ShivamSrivastava0/RAGShift/blob/main/docs/BENCHMARKS.md). Full change list: [CHANGELOG.md](https://github.com/ShivamSrivastava0/RAGShift/blob/main/CHANGELOG.md).
