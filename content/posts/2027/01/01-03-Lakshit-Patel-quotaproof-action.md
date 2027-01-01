---
title: QuotaProof API Rate Limit Tests
date: 2027-01-01 03:04:31 +00:00
tags:
  - Lakshit-Patel
  - GitHub Actions
draft: false
repo: https://github.com/Lakshit-Patel/quotaproof-action
marketplace: https://github.com/marketplace/actions/quotaproof-api-rate-limit-tests
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  QuotaProof is a GitHub Action that checks an API's rate limits by simulating concurrent requests and testing response codes. It fails the workflow if the API responds with too many 2xx statuses or blocks requests before completing the expected number of retries. It supports sequential, parallel, and retry-after tests, as well as isolation to ensure each client gets a fresh quota.
---


Version updated for **https://github.com/Lakshit-Patel/quotaproof-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quotaproof-api-rate-limit-tests) to find the latest changes.

## Action Summary

QuotaProof is a GitHub Action that checks an API's rate limits by simulating concurrent requests and testing response codes. It fails the workflow if the API responds with too many 2xx statuses or blocks requests before completing the expected number of retries. It supports sequential, parallel, and retry-after tests, as well as isolation to ensure each client gets a fresh quota.

## What's Changed

QuotaProof checks a disposable local API before a pull request merges. It fails if the endpoint accepts too many requests, throttles too early, or omits a required Retry-After header.

- GET and JSON POST, with sequential or parallel requests.
- Optional client isolation test using a test-only identity header.
- Results in the GitHub job summary, with no request or response bodies.

**Verified:** the [GitHub workflow](https://github.com/Lakshit-Patel/quotaproof-action/actions/runs/52981211120) passed on the FastAPI demo. With a limit of three, the first client received 200, 200, 200, 429 and a fresh client succeeded. The local demo also catches an intentional fourth success.

[Quick start and inputs](https://github.com/Lakshit-Patel/quotaproof-action#try-the-demo) · [Report an issue](https://github.com/Lakshit-Patel/quotaproof-action/issues/new)

Use only with a disposable server on 127.0.0.1. This Action checks the limiter; it does not implement one.
