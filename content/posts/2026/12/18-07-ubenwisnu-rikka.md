---
title: Rikka — Security Audit Guard & Posture Gate
date: 2026-12-18 07:04:17 +00:00
tags:
  - ubenwisnu
  - GitHub Actions
draft: false
repo: https://github.com/ubenwisnu/rikka
marketplace: https://github.com/marketplace/actions/rikka-security-audit-guard-posture-gate
version: v1.5.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Rikka** adalah kerangka pengetahuan dan kontrak kognitif sumber terbuka untuk **Security Audit Testing** yang berbasis bukti (*evidence-gated*), non-destruktif, dan bertujuan untuk memisahkan penalaran audit ke dalam 6 lapis kognitif (`SOUL`, `RULES`, `SKILL`, `STYLE`, `WORKFLOW`, `MEMORY`). Rikka menyediakan 4 agen spesialis—uji beban, asesmen kerentanan, uji penetrasi aman, dan sintesis eksekutif—dengan regresi penuh 26 berkas kognitif, 8 JSON Schema Draft 2020-12, skenario evaluasi perilaku, deterministic host guard untuk PHP, Python, TypeScript, dan Go, serta integrasi dengan berbagai bahasa pemrograman.
---


Version updated for **https://github.com/ubenwisnu/rikka** to version **v1.5.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rikka-security-audit-guard-posture-gate) to find the latest changes.

## Action Summary

**Rikka** adalah kerangka pengetahuan dan kontrak kognitif sumber terbuka untuk **Security Audit Testing** yang berbasis bukti (*evidence-gated*), non-destruktif, dan bertujuan untuk memisahkan penalaran audit ke dalam 6 lapis kognitif (`SOUL`, `RULES`, `SKILL`, `STYLE`, `WORKFLOW`, `MEMORY`). Rikka menyediakan 4 agen spesialis—uji beban, asesmen kerentanan, uji penetrasi aman, dan sintesis eksekutif—dengan regresi penuh 26 berkas kognitif, 8 JSON Schema Draft 2020-12, skenario evaluasi perilaku, deterministic host guard untuk PHP, Python, TypeScript, dan Go, serta integrasi dengan berbagai bahasa pemrograman.

## What's Changed

## Rikka v1.5.2 — Kalibrasi Keterjangkauan Lintas-Framework & Anti-False-Positive SAST/SCA

- **Kalibrasi Keterjangkauan (*Reachability*) SCA & EOL:** DB/cache EOL tanpa port terbuka (`3306`/`5432`/`6379`/`27017`) dikalibrasi menjadi `Medium (AV:A/AC:H)`; advisori *dev-server* build-time (`vite`, `webpack-dev-server`, `esbuild`, `rollup`, dll.) pada aplikasi produksi terkompilasi dikalibrasi menjadi `Low (Build-Time / Dev Server Only)` tanpa menurunkan CVE pustaka runtime server.
- **Pemisahan Hard-Cap RBAC/IDOR Runtime vs SAST Statis:** *Hard cap* RBAC/IDOR (`verified === true`) hanya dipicu oleh bypass terverifikasi runtime atau temuan Critical (`CVSS >= 9.0`), bukan heuristik SAST statis atau catatan spekulatif Medium AI Code Review.
- **Anti-False-Positive White-Box Lintas-Framework:** Pengecualian stub `index.php` anti-directory-listing (<= 1 KB) di direktori `uploads/`, pengenalan builder placeholder `?` dinamis & metadata tabel/key ORM level file, scoping kepemilikan user Livewire, dukungan CSRF `$methods['post']` CI4 & guard auth CI3, pengetatan regex PRNG (`$key`), larangan melabeli unduhan sebagai `CWE-434`, serta perlindungan aset statis `C0`.
- **Manifes Plugin & Ikon Resmi:** `.claude-plugin/marketplace.json`, `.codex-plugin/plugin.json`, `assets/rikka-icon.png`, dan 4 ikon spesialis SVG.
- **Validasi CI 4-Bahasa:** `RIKKA_REQUIRE_ALL=1 bash scripts/validate.sh` — **24/24 PASS**.

