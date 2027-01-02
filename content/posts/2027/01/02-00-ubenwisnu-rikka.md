---
title: "Rikka — Security Audit Guard & Posture Gate"
date: 2027-01-02 00:16:24 +00:00
tags:
  - "ubenwisnu"
  - GitHub Actions
draft: false
repo: "https://github.com/ubenwisnu/rikka"
marketplace: "https://github.com/marketplace/actions/rikka-security-audit-guard-posture-gate"
version: "v1.5.3"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Rikka is an open-source cognitive framework and contract knowledge platform for Security Audit Testing that is secure, evidence-based, and non-destructive. It divides audit reasoning into six cognitive layers (SOUL, RULES, SKILL, STYLE, WORKFLOW, MEMORY) with four specialist agents (stress test, vulnerability assessment, penetration testing, analyst). It supports 60 rubric evaluations, a machine score for 6 domains + Model of Fairness 4-Dimensions, 8 JSON Schema Drafts 2020-12, and deterministic host guard & atomic HTTP transport in PHP, Python, TypeScript, and Go."
---


Version updated for **https://github.com/ubenwisnu/rikka** to version **v1.5.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rikka-security-audit-guard-posture-gate) to find the latest changes.

## Action Summary

Rikka is an open-source cognitive framework and contract knowledge platform for Security Audit Testing that is secure, evidence-based, and non-destructive. It divides audit reasoning into six cognitive layers (SOUL, RULES, SKILL, STYLE, WORKFLOW, MEMORY) with four specialist agents (stress test, vulnerability assessment, penetration testing, analyst). It supports 60 rubric evaluations, a machine score for 6 domains + Model of Fairness 4-Dimensions, 8 JSON Schema Drafts 2020-12, and deterministic host guard & atomic HTTP transport in PHP, Python, TypeScript, and Go.

## What's Changed

## Rikka v1.5.3 — Remote Stateless MCP Server, Keterbukaan Privasi Plugin OpenAI & Paritas Redaksi Worker

- **Remote Stateless MCP Server (`workers/rikka-mcp/`, `.mcp.json`)**: Server MCP jarak jauh *stateless* di Cloudflare Workers pada **`https://rikka.ionixeternalstudio.co.id/mcp`** (`MCP 2025-03-26`, akses publik tanpa autentikasi `extensions.com.openai.auth.type = "none"`) dengan 6 tool deterministik baca-saja (`rikka_evaluate_posture`, `rikka_evaluate_maturity`, `rikka_check_scope`, `rikka_redact_telemetry`, `rikka_lookup_wstg`, `rikka_export_sarif`), endpoint resmi `/health`, `/privacy`, `/terms`, `/support` (`GET`/`HEAD`), serta `/.well-known/openai-apps-challenge`.
- **Keterbukaan Kebijakan Privasi & Kesiapan Review Plugin OpenAI (`workers/rikka-mcp/src/index.ts`, `.codex-plugin/plugin.json`)**:
  - Memperbarui `/privacy` dan deskripsi/skema tool `rikka_redact_telemetry` (`data.additionalProperties: true`) untuk menyatakan secara eksplisit bahwa tool hanya menyensor **kredensial/rahasia teknis** (*Bearer/Basic token, JWT, API key, password, cookie, private key*) dan **tidak menyensor PII umum**—nama personal serta alamat email yang dikirimkan dalam telemetri audit tetap dipertahankan dan dikembalikan apa adanya dalam respons tanpa penyimpanan persisten.
  - Menyelaraskan batas metadata OpenAI dan menyematkan 5 kasus uji positif + 3 kasus uji negatif pada `.codex-plugin/plugin.json`.
- **Paritas Penuh Mesin Redaksi Worker (`workers/rikka-mcp/src/rikkaEngine.ts`)**: Paritas 100% dengan `examples/rikkaGuard.ts` dan `standards/redaction-test-vectors.json` — memperbaiki normalisasi *camelCase* (`userPassword`, `jwtSecret`, `sessionToken`), redaksi subpohon objek/array & nilai non-string, daftar aman metadata audit (`cookie_flags`, `session_id_rotated`, `max_tokens`), token JWT/AWS/GitHub/GitLab/Slack/URI, sanitasi BiDi/kontrol/beacon gambar, serta batas kedalaman & panjang.
- **Sinkronisasi Dokumentasi & Validasi CI**: Pembaruan versi seragam `1.5.3` pada seluruh 26 berkas kognitif Markdown, `CHANGELOG.md`, `README.md`, `README.en.md`, `SECURITY.md`, `MINDMAP.md`, manifes plugin, guard 4 bahasa, serta pengecualian `node_modules`/`.wrangler`/`dist` di `scripts/validate.sh`. Validasi CI 4 bahasa: **`./scripts/validate.sh` — 24/24 PASS**.
