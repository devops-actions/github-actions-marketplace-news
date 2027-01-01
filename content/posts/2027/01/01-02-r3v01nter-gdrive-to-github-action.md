---
title: GDrive to GitHub Sync
date: 2027-01-01 02:31:35 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.4.2
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The Google Drive to GitHub Sync action automates the synchronization of files, `.zip` bundles, and native Google Docs from a Google Drive folder into any GitHub repository. It provides SHA256-pinned `rclone`, hardened archive extraction, AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to ensure zero-trust hand-over processes for AI apps, mobile apps, and automation. The action supports keyless GCP WIF/OIDC authentication without JSON keys and can be triggered via fine-grained PATs or GitHub App tokens.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.4.2**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

The Google Drive to GitHub Sync action automates the synchronization of files, `.zip` bundles, and native Google Docs from a Google Drive folder into any GitHub repository. It provides SHA256-pinned `rclone`, hardened archive extraction, AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to ensure zero-trust hand-over processes for AI apps, mobile apps, and automation. The action supports keyless GCP WIF/OIDC authentication without JSON keys and can be triggered via fine-grained PATs or GitHub App tokens.

## What's Changed

## What's New in v1.4.2

`v1.4.2` remediates all 14 findings from the three-party blind security audit (4 P1 + 6 P2 + 4 P3, PR #9), tightening archive/container parsing, `RUNNER_TOOL_CACHE` TOCTOU handling, server-side PR deduplication, committer ownership verification, template placeholder matching, `.xz` decoder memory limits, and AI advisory review boundaries.

- **Frozen runtime commit**: `2220b32366357019472b705daf66e295fceb27ef` (`action.yml` and `src/` are byte-for-byte identical to `v1.4.2`).
- **Verified `main` runs**: Dual-arch CI (`ubuntu-latest` + `ubuntu-24.04-arm`) Run `#52959207771` (`success`) and OpenSSF Scorecard Run `#52959207765` (`success`).

### Security
- **TAR PAX/GNU amplification caps, metadata scanning & non-regular payload rejection (`src/guardrails_lib/constants.py`, `container_scan.py`)**: adds `MAX_TAR_METADATA_BYTES = 256 KiB`, `MAX_TAR_PAX_RECORDS = 1024`, and `MAX_TAR_TOTAL_METADATA_BYTES = 2 MiB`; adds `_BoundedTarInfo` (`_proc_pax` / `_proc_gnulong` pre-read size & record-count enforcement), `_PrependStream`, and `_BudgetedStream(max_read_bytes=...)`; scans `name`, `linkname`, and all `pax_headers` key/value pairs (plus trailing `tf.pax_headers`); rejects non-regular `tar` members (e.g. `DIRTYPE`) carrying `size != 0` with `CORRUPT_ZIP`.
- **RFC 1952 structured GZIP header detection (`src/guardrails_lib/encoding.py`, `container_scan.py`, `scanner.py`)**: adds `MAX_GZIP_HEADER_BYTES = 64 KiB` and `has_valid_gzip_header_stream()` (validating `FEXTRA`, `FNAME`, `FCOMMENT`, `FHCRC` without binary-byte heuristics, eliminating ASCII `FEXTRA` bypasses) while keeping `is_gzip_archive()` inside `detect_text_encoding()` so fake-magic plaintext secrets still report `SECRET_DETECTED`.
- **ZIP directory entries & `lzma.LZMAError` handling (`src/guardrails_lib/archives.py`, `container_scan.py`)**: checks `(info.flag_bits & 0x1) or info.compress_type == 99` **before** `info.is_dir()` (`ENCRYPTED_ZIP`), rejects directory entries with non-zero `file_size`/`compress_size` (`CORRUPT_ZIP`), and maps `lzma.LZMAError` cleanly to `CORRUPT_ZIP`.
- **TOCTOU-safe `RUNNER_TOOL_CACHE` & unpredictable temp names (`src/pull.sh`)**: copies cached `rclone` into the job-private `0700` temp directory **before** verifying SHA-256 and executing, and uses `mktemp` staging names on cache writeback.
- **Server-side PR lookup & full committer ownership check (`src/deliver_lib/pr.sh`, `src/deliver_lib/push.sh`)**: queries `gh api --paginate "repos/${GITHUB_REPOSITORY}/pulls?state=open&base=...&head=<owner>:<branch>&per_page=100"` when `GITHUB_REPOSITORY` is set (offline fallback raises `--limit` to `1000`), and requires both author **and** committer to match `github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>` plus exact `GDrive-Sync: true` trailer before `--force-with-lease`.
- **Template placeholder tightening, `.xz` `memlimit`, Windows `\`, glob `**` cap & cleanup guard (`src/guardrails_lib/`, `action.yml`)**: tightens `_is_template_wrapped()` so wrapped high-entropy secrets (e.g. `<A9k...>`, `${Tr0ub...}`) remain blocked; replaces unbounded `lzma.LZMAFile` with `_BoundedXZStream` (`MAX_LZMA_MEMLIMIT = 64 MiB`, concatenated-stream aware); adds `\` to `WINDOWS_FORBIDDEN_CHARS`; collapses `**/**` and caps `**` count at 4 in `.gdrive-sync-ignore`; guards `action.yml` cleanup on `[ -n "${RUNNER_TEMP:-}" ] || exit 0`.
- **AI advisory review & `rclone` watcher hardening (`examples/caller-mobile-auto.yml`, `.github/workflows/check-rclone-update.yml`)**: uses per-run `secrets.token_hex(12)` boundary markers, streaming `Popen` diff cap (`24,001` chars), `PARTIAL` truncation heading, 256 KiB HTTP response caps, strict `LLM_BASE_URL` validation (no credentials/query/fragment), and paginated `gh api` open-issue deduplication.

### Changed
- **Test coverage & docs**: updates `SECURITY.md`, `docs/ERROR_CODES.md`, and `llms.txt`; expands Python test coverage to **80 tests** (**78%** line coverage under `unittest`) plus Shell PoC tests for private-copy `RUNNER_TOOL_CACHE` execution, wrong email/committer rejection, and server-side paginated PR lookup.
- **Immutable SHA pinning**: pins `.github/workflows/sync-reusable.yml` (all 3 jobs), `README.md` Quick Start snippets, `examples/caller-action.yml`, `examples/caller-action-wif.yml`, `examples/caller-multi-folder.yml` (both jobs), the composite reference in `llms.txt`, and `.github/ISSUE_TEMPLATE/bug_report.yml` to `2220b32366357019472b705daf66e295fceb27ef # v1.4.2`. `examples/caller-reusable.yml`, `examples/caller-mobile-auto.yml`, and the reusable-workflow line in `llms.txt` remain pre-release `@v1.4.2` placeholders to be pinned after publication.

### Verification & Security Boundaries
- **Online GCP WIF / Shared Drive E2E**: live `e2e-sandbox` verification of GCP Workload Identity Federation (`gcp-wif`) and Google Shared Drive (`gdrive_team_drive_id`) has **not yet been executed** (`e2e-sandbox` secrets/variables are not yet provisioned); `rclone :local:` filter integration, offline `pull.sh`/`validate.sh`/`deliver.sh`, `ruff`, `mypy`, `coverage`, `actionlint`, `zizmor`, and `ShellCheck` pass on both `ubuntu-latest` and `ubuntu-24.04-arm`.
- **Untrusted data plane & PR ownership boundary**: synced Google Drive content is treated strictly as an untrusted data plane (not a trusted instruction plane). `push_pr_commit()`'s author/committer + `GDrive-Sync: true` trailer check guards against **accidental collaborator overwrites** — not cryptographic authentication against malicious write-access collaborators (use GitHub Branch Rulesets on `sync/*` for strong identity enforcement). Natural-language prompt injection, PII/novel secrets outside regex rules, and Tag Protection vs. Immutable Releases remain documented boundaries in `SECURITY.md`.

