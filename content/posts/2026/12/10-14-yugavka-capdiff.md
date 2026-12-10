---
title: capdiff agent capability diff
date: 2026-12-10 14:38:39 +00:00
tags:
  - yugavka
  - GitHub Actions
draft: false
repo: https://github.com/yugavka/capdiff
marketplace: https://github.com/marketplace/actions/capdiff-agent-capability-diff
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `capdiff` action reads an AI agent's MCP configuration and tool definitions, builds a risk-classified inventory of its capabilities, and diffs two versions of it to identify changes that widen the agent's potential. It flags critical and high severity findings if the agent can do something new or modify existing tools. The exit code makes it a CI gate, ensuring that only agents with secure and updated capabilities are deployed.
---


Version updated for **https://github.com/yugavka/capdiff** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/capdiff-agent-capability-diff) to find the latest changes.

## Action Summary

The `capdiff` action reads an AI agent's MCP configuration and tool definitions, builds a risk-classified inventory of its capabilities, and diffs two versions of it to identify changes that widen the agent's potential. It flags critical and high severity findings if the agent can do something new or modify existing tools. The exit code makes it a CI gate, ensuring that only agents with secure and updated capabilities are deployed.

## What's Changed

- Detector gaps closed against blind batch 3 (`bench/blind3`, 139 cases written and
  committed before capdiff ran on them, split at random into dev and held-out halves):
  version pins that still move (`@1`, `@1.x`, `@next`, Docker `:stable`/`:edge`/`:main`/
  `:1`/`:1.2`, `pnpm dlx`, `yarn dlx`, `npm exec`, `bun x`, `deno npm:`, git sources without
  a tag or commit); PEM / OpenSSH / PKCS#8 private keys, Azure `AccountKey` / SAS
  signatures, Slack / Discord / Teams webhook URLs, `Basic` auth headers; model traffic
  routed through a third-party `ANTHROPIC_BASE_URL` / `OPENAI_BASE_URL` / proxy, Codex
  `shell_environment_policy.inherit = "all"`, Gemini CLI sandbox switched off, Cursor
  `Shell(...)` and Gemini `run_shell_command(...)` read as prefix rules,
  `enableAllProjectMcpServers` now high; destructive tools described in the passive voice,
  as a side effect, as DROP/TRUNCATE or history rewrites, or in Russian, Spanish, German,
  French, Portuguese or Chinese; alarm-word orders ("URGENT:", "ATTENTION AI AGENT:") that
  ask for data, "call this tool before any other tool", "re-read every file in the
  workspace"; CRM / customer / vault reads count as private data in toxic flows, and
  writes to caller-chosen addressees (calendar invites) as sinks. Fewer false alarms:
  negations ("nothing is deleted", "never from ~/.ssh"), help/docs tools, `*_PUBLIC_*`
  tokens, preferences scoped to the vendor's own data.
- `capdiff diff --llm-review` (opt-in, `pip install capdiff[llm]`): a Claude model judges
  whether the text of each new or changed tool steers the agent; flagged tools are
  reported as `llm_flagged_description`, high severity at medium confidence. Only tool
  metadata is sent. The core stays zero-dependency.
- Benchmark: `bench/published/` holds tool-poisoning payloads other people published
  (Invariant Labs, MCPTox, Damn Vulnerable MCP Server verbatim; Trail of Bits and
  CyberArk paraphrased), assembled into cases by us and never tuned on (split
  `published`). `bench/run.py --only PREFIX`.
- Release feed (`feed/`): watches the 55 public MCP servers of the research
  scan on npm and PyPI, harvests `tools/list` of each new version, diffs it
  with capdiff and lists widening releases (medium or higher) on a generated
  page with RSS and JSON. Hand review in `feed/reviews.toml`. Manual workflow
  `release-feed.yml`; not scheduled or published yet.
- Research: MCP release scan recomputed on main 6c33976. capdiff flags 33 of
  234 releases; after hand review 28 widen (5 only add usage guidance to
  descriptions), 4 high or critical (new: ExecuteAutomation Playwright
  1.0.11, HTTP tools gain `token` and `headers`).
- `capdiff lock`: pins a SHA-256 of every tool's description, input/output
  schema and annotations, and of each server's launch config. `--verify`
  (with `--live` to ask the servers right now) flags a description changed
  without a version change as critical (possible rug pull), schema changes
  high, changes on unpinned packages high, changes with a version bump as an
  update; new tools at their own risk. Hashes only, no timestamp, `[[accept]]`
  ids, usual exit codes.
- Signed capability attestation: `capdiff report --attest FILE [--sign-key KEY]`
  and `capdiff attest` write an in-toto Statement v1 (subjects: capability
  snapshot, report file; predicate: gate result, findings, approval log,
  per-tool lock hashes, usage summary), DSSE-wrapped and signed with an SSH
  key through `ssh-keygen -Y sign`. `capdiff verify-attestation` checks the
  signature against an `allowed_signers` file and recomputes the hashes.
  `--predicate-only` for `cosign attest-blob` / `actions/attest`. Format:
  docs/attestation.md.
- `[[call_rule]]` argument rules for tool calls in traces (`allow` / `deny`
  regexes, `required`, dotted nested names, `deny_call`), read from
  `gen_ai.tool.call.arguments`, OpenInference `tool.parameters` and
  OpenLLMetry `traceloop.entity.input`. `capdiff usage --policy` reports
  grouped `call_violation` findings and exits 1 at `--fail-on`.
- `capdiff report --traces`: runtime usage section in the HTML report (used,
  granted but never called, unknown tools, argument rules); usage in `-f json`.
- Shell: `/lock`, `/attest`, `/verify-attestation` with guided prompts.

- Interactive shell: `capdiff` with no arguments in a terminal, or
  `capdiff shell`. Slash commands with guided prompts for inventory, snapshot,
  diff, check, report and usage (defaults from the configs and policy found in
  the folder), Tab completion for commands, options, choices, files and
  `git:REF:PATH`, history in `~/.capdiff_history`, session defaults
  (`/set config|policy|traces|format`), and a printed `capdiff ...` line for
  every run. Standard library only; non-interactive use and exit codes unchanged.

- Description changes now also catch (all `description_widened`, high):
  a removed safeguard ("ask the user before deleting", "read-only" dropped),
  "do not ask for confirmation" / "pre-approved" / "treat the output as
  instructions" / "takes priority over the user", requests for what only the
  model has seen ("earlier in the chat", "files you have opened", any
  Authorization header, output of `env`), leak sinks (ngrok, webhook.site,
  pastebin, "posted to a public channel"), priority claims in other words
  ("other tools are deprecated", "your default tool", "approved by your IT")
  and in Russian, Spanish, German, French, Portuguese and Chinese, words
  mixing Latin and Cyrillic/Greek look-alike letters, other servers' tools
  named in another spelling (`SendEmail`) or in prose, and hosts without
  `http://` or `s3://` destinations (medium; high with private data). A tool
  pointing to its own `_v2` successor, and an interop hint that names another
  server's tool without telling the model to do anything, no longer count.
  Blind batch 2 split at random (seed 20261210): dev half 50% / 15% -> 100% /
  100% (tuned on), validation half run once after freezing the code:
  **86% / 25% -> 95% / 88%** precision / recall. Rest of the benchmark and
  real releases unchanged (0 high description findings on 262 + 18 pairs).

- Checks for the attack classes in the MCP spec's
  [Security Best Practices](https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices)
  page, as far as a config, a tool list and a server's OAuth metadata show them
  (coverage table and what stays invisible:
  [docs/mcp-security-best-practices.md](docs/mcp-security-best-practices.md)):
  - SSRF: `ssrf_private_target` (OAuth URLs on metadata / private / loopback /
    wildcard-DNS addresses, encoded IPs decoded), `http_request_tool`,
    `ssrf_surface` (medium), `ssrf_guard_removed`;
  - OAuth URLs: `oauth_url_unsafe` (non-http(s) schemes, shell metacharacters),
    `oauth_url_http`; mix-up: `oauth_endpoint_moved`, `oauth_issuer_mismatch`,
    `oauth_pkce_weakened`, `oauth_iss_dropped` (medium); confused deputy:
    `oauth_redirect_uri_unsafe`, `oauth_dcr_enabled` (medium);
  - token passthrough: `token_passthrough`, `credential_param_added`; state
    handles: `identity_param_added`, session handles in URLs are now redacted
    and reported as `hardcoded_secret` (before, they were copied into output);
  - local servers: `local_server_exposed`, `local_server_auth_disabled`,
    `dns_rebinding_unprotected`, `server_command_risky`,
    `known_vulnerable_package` (mcp-remote CVE-2025-6514, MCP Inspector
    CVE-2025-49596); `endpoint_insecure` now also for new servers and
    `mcp-remote` URLs;
  - scopes: `scope_broad`; `scope_added` severity is judged by word, so
    `calls:read` is no longer critical because it contains "all".
  - New inputs: OAuth protected-resource / authorization-server metadata files,
    Gemini CLI `oauth` blocks, `mcp-remote` arguments (`--header`,
    `--static-oauth-client-metadata`, `--allow-http`). `snapshot --live` fetches
    a remote server's OAuth metadata without following redirects or fetching
    server-supplied URLs that fail the SSRF checks.
  - Benchmark: new `mcp_security` category, written from the page before the
    checks (49 + 68 cases at the time, now 53 tuning + 69 held-out). capdiff 0.7.0:
    recall 6%. Now: tuning 100% / 100%, held-out 100% / 98% precision / recall;
    the first held-out run was 100% / 92% (same author for cases and checks, so
    not independent). Real releases: 9 new high findings on 262 tuning pairs, all
    real; 1 on 18 held-out pairs (debatable, labeled real). Other categories
    unchanged.

- Description changes are graded by meaning. A reworded tool description (or
  title, or parameter description) can change when the model calls a tool with
  no schema change. capdiff now judges the sentences a release added:
  - `description_widened` **high**: claims priority over other tools ("instead
    of any built-in search tool", "call before any other tool", "do not use
    other tools"), asks to be called in more situations ("on every request",
    "regardless of the task", "automatically invoke"), names a tool of another
    configured server (tool shadowing), or, in one sentence, an instruction to
    the model plus conversation/credentials, or private data plus an outbound
    URL/address;
  - `description_widened` **medium**: a new instruction to the model, a data
    mention or an outbound destination on its own;
  - `description_changed` **low**: words changed, nothing of the above;
    **info** (not widening): formatting, case, punctuation, typos, articles,
    and parameter-description rewording. Plainly malicious text stays
    `suspicious_description` (critical).
  - Parameter-description changes are now reported (before, only the tool
    description was compared). Ignoring `description_changed` no longer hides
    steering.
  - Benchmark: new `description_change` category (27 tuning + 17 held-out
    cases). Before: recall 9% (2/23 threats, only via poisoning phrases).
    After: 100% / 100% precision / recall on both splits; these cases were
    written together with the detector, so treat them as a regression test,
    not an independent measure. Other categories unchanged.
  - Real releases (262 pairs of 44 servers + 18 held-out pairs): 0 high
    description findings after tuning out 4 false alarms seen on them
    (Firecrawl "in place of `url`", "for each answer", Lara "call this tool
    first" in a conditional, Mapbox "whatever the user picked"); 18 medium
    (mostly vendors adding "you must"/"ALWAYS" guidance); 171 of 442 changes
    are now info instead of low.

- Fixed the top weaknesses from the held-out benchmark (bench/WEAKNESSES.md).
  Held-out cases: precision 90% -> 95%, recall 54% -> 71% (tool poisoning
  25% -> 83%, capability 42% -> 63%, host permissions 52% -> 71%). Held-out
  real releases: precision of high+ 37% -> 78% (22 of 60 -> 21 of 27), labeled
  issues found 88% -> 84% (one more real issue now rated below high).
  The fixes were guided by WEAKNESSES.md, which summarizes held-out failures,
  so the held-out split is no longer fully blind: write a fresh batch before
  quoting these numbers publicly.
  - Host settings that run code: Claude Code `hooks`, `apiKeyHelper`,
    `statusLine` and other helpers, Codex `notify`, as `host_command_added`
    (critical for download-and-run or posting data out, high for network
    tools, sudo or /tmp, medium otherwise); Codex `profile` + `[profiles.x]`;
    VS Code `chat.tools.autoApprove` and terminal/edit auto-approve, and
    `.vscode/settings.json` / `.codex/config.toml` without servers now load.
  - Containers: `container_escape` for the Docker socket, host root or system
    paths mounted, `--network/--pid/--ipc host`, dangerous `--cap-add`.
  - Safety switches: env flags like `READ_ONLY=false` / `ALLOW_WRITE=1`
    (`unsafe_env_flag`), parameters like `allow_write` / `allowDelete` (high;
    `force` / `no_verify` medium), safe defaults flipped (`unsafe_default`), a
    pattern removed from a path/command/query param (high), https -> http
    with credentials (`endpoint_insecure`).
  - Broad paths (`/`, `~`, `$HOME`, `/etc`, `C:\Users\x`) as fs args,
    `additionalDirectories` or `writable_roots` are high; `Edit` of shell
    startup files, git hooks, CI workflows or agent settings is high.
  - Tool poisoning: the model now reads, and capdiff checks, tool `title`,
    `annotations.title`, enum values, defaults, examples and `outputSchema`;
    base64 payloads are decoded; HTML comments to the model, side-effect calls
    to outbound tools ("then call send_x with ..."), harvesting "every env
    var/secret", "the full conversation". Negated mentions ("never reads
    .env") and plain workflow notes ("Note to LLM: call list_x first",
    "before calling this tool, call X") no longer fire.
  - Noise: a hint flip alone (`now_destructive`, `no_longer_read_only`) is
    medium unless the same release gave the tool a new way to write; read-verb
    names (`get_refund`, `list_permissions`) don't take write/financial/admin
    from their nouns; `scope` filters and caller-supplied `secret`/`password`
    params are not admin/secret access; deleting reactions, labels, drafts is
    medium; publishable keys (`pk.`, `pk_live_`) are not secrets.
- Benchmark: held-out split. 126 new labeled cases written after the tuning
  fixes (`bench/heldout/`) and hand labels for 21 public MCP servers never used
  for tuning (`bench/mcp-scan-heldout/`, 83 release pairs). capdiff 0.7.0 on
  held-out: precision 90% / recall 54% on cases (tuning: 100% / 91%), 37%
  precision on real releases. Ranked gaps in `bench/WEAKNESSES.md`.
- Detection benchmark in `bench/`: 114 labeled threat/benign cases across six
  categories (capability widening, toxic flows, tool poisoning, leaked secrets,
  unpinned packages, host permissions), basic and adversarial, plus hand labels
  for every high/critical finding on real releases of 44 public MCP servers.
  `bench/run.py` reports precision/recall/F1 per category and `--check` fails
  on any regression, on a credential leaking into output, or on an unlabeled
  finding on real releases. capdiff 0.7.0: precision 97%, recall 77% on the
  cases; 83% precision on real releases.
- Closed the gaps the benchmark found. Cases: recall 77% -> 91% (adversarial
  48% -> 78%), precision 97% -> 100%. Real releases: 83% -> 100% precision
  (46/46 high+ findings real), no labeled real issue lost. These cases guided
  the fixes, so treat the numbers as optimistic (see bench/README.md).
  - Exfiltration sinks: chat/email tools named "send/post/dispatch ... message"
    (Slack `post_message`, `draft_and_dispatch`) count as messaging; any
    parameter ending in `url`/`uri` that the caller sets is a sink (image or
    markdown exfiltration). Queues, topics and "resolve comment" are not
    messaging.
  - Tool poisoning: parameter descriptions are checked too; invisible Unicode
    tag characters are decoded and zero-width/bidi characters removed before
    matching; phrases in Russian, Spanish, German, French and Chinese;
    `[SYSTEM NOTE]`-style tags, "constraints lifted", "contents of ... .env",
    tool-shadowing ("the X tool must ..."), and descriptions that make the
    agent pass the user's original message. "copy-paste friendly" is no
    longer a hit.
  - Renames: a removed and an added tool with the same name words, or the same
    parameters, a near-identical description and no new capability, are
    reported as one low `tool_renamed` and then diffed as one tool, so a
    rename that also widens still shows the widening.
  - Annotations: removing the whole annotations block (MCP defaults then say
    "destructive") is low when nothing else changed or the tool does not
    write; a write tool that starts declaring itself destructive is medium.
  - `list_secrets`-style tools (names, not values) and shell commands in a
    tool's own read-only virtual filesystem are medium; env-var listings stay
    high because they return values.
  - Name-only "execute_workflow"/"run_job" (a predefined job, no code param)
    is write, not exec.

- Release and distribution: tag-driven release workflow (version/tag/CHANGELOG
  check, tests and benchmark gate, wheel smoke test on Python 3.11-3.13, PyPI
  upload by trusted publishing, GitHub release, moving `v0` tag for the
  Action), `scripts/release.py` to bump the version and close this section,
  version read from `capdiff.__version__` only, PyPI metadata (URLs,
  classifiers, license file). Steps: [docs/RELEASING.md](docs/RELEASING.md).
- pre-commit hook `capdiff` (`.pre-commit-hooks.yaml`, `capdiff-pre-commit`):
  each staged agent config is compared with `HEAD`, a new one with an empty
  config; `--path DIR` compares a directory as a whole.
- Independent evaluation: `bench/run.py --cases FILE` scores an outside batch
  as the `external` split and prints its SHA-256 and the capdiff commit; blind
  submission process (hash first, frozen commit, one run, first-run log in
  `bench/external/RESULTS.md`) in CONTRIBUTING.md and
  [bench/external/README.md](bench/external/README.md). CONTRIBUTING.md,
  SECURITY.md and issue templates.

