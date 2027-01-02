---
title: "pqc-doctor"
date: 2027-01-01 23:53:00 +00:00
tags:
  - "cyberqtw"
  - GitHub Actions
draft: false
repo: "https://github.com/cyberqtw/pqc-doctor"
marketplace: "https://github.com/marketplace/actions/pqc-doctor"
version: "v0.7.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action checks if TLS and SSH services support post-quantum key exchange (ML-KEM) and automates remediation steps by providing lab-tested instructions and verification commands. It also generates an algorithm inventory according to the NSA advisory of 2026-12-02, and optionally checks CNSA 2.0 compliance. The action can run in parallel for handshake modes and reports unreachable targets efficiently."
---


Version updated for **https://github.com/cyberqtw/pqc-doctor** to version **v0.7.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqc-doctor) to find the latest changes.

## Action Summary

This GitHub Action checks if TLS and SSH services support post-quantum key exchange (ML-KEM) and automates remediation steps by providing lab-tested instructions and verification commands. It also generates an algorithm inventory according to the NSA advisory of 2026-12-02, and optionally checks CNSA 2.0 compliance. The action can run in parallel for handshake modes and reports unreachable targets efficiently.

## What's Changed

### Faster, and no more false timeouts
- The target is resolved and connected once before any handshake. Unreachable targets are reported in about 10 seconds; 0.6.3 waited for every mode to time out (68 seconds in the standard check, longer with `--profile cnsa2`).
- After the default mode, the remaining handshakes run up to four at a time. A CNSA 2.0 check of cyberq.tw went from 4.9 to 2.3 seconds. STARTTLS services are still checked one handshake at a time.
- All modes connect to the same address, and temporary DNS failures are retried.

### New finding: large ClientHello not handled
An ML-KEM key share makes the ClientHello larger than one TCP segment, and some firewalls, load balancers and TLS inspection devices drop it. Earlier versions reported this as "the TLS library is too old". It is now the finding `large_hello` (`verdict.large_hello`), with its own remediation steps. `verdict.kex` stays `no_pqc`, so gates behave as before.

### GitHub Action
- The report is written to the job summary. Target names become visible in the workflow run; set `summary: false` to turn it off.
- New outputs: `exit-code` and `report-dir`.

### Web service
- Public mode adds `/robots.txt`, `/sitemap.xml` and `/.well-known/security.txt`, canonical and hreflang links, and HSTS when `--public-url` is https.

### Project
- Container image based on Alpine 3.25 (OpenSSL 3.5.10, OpenSSH 10.6).
- CI runs on every branch and pull request, and `main` only accepts commits that passed it. `v*` tags cannot be changed or deleted.
- Lab matrix: 86/86 (`lab/results-20270101.json`).

---
### 重點（繁體中文）
- 連不上的目標約 10 秒就回報（0.6.3 一般檢查要 68 秒）。預設模式之後的握手平行進行，CNSA 2.0 檢查約快一倍。
- 新判定 `large_hello`：只有帶 ML-KEM 的 ClientHello 會逾時或中斷時，指出可能是路徑上的設備無法處理，不再誤報成函式庫太舊。
- GitHub Action 會把報告寫進工作摘要（`summary: false` 可關閉），並提供 `exit-code` 與 `report-dir`。
- 公開模式新增 robots.txt、sitemap.xml、security.txt、canonical、hreflang 與 HSTS。
- 映像改用 Alpine 3.25。lab 86/86 通過。

