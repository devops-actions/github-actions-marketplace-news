---
title: Pipelock Agent Security Scan
date: 2027-01-01 10:50:06 +00:00
tags:
  - pipelab-org
  - GitHub Actions
draft: false
repo: https://github.com/pipelab-org/pipelock
marketplace: https://github.com/marketplace/actions/pipelock-agent-security-scan
version: v3.10.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Pipelock is an open-source AI agent firewall and MCP proxy designed to protect against egress control, including the detection of secret leaks, blocked destinations, and tool rules. It uses Linux containment for host restrictions and limits what agents can leak or reach.
---


Version updated for **https://github.com/pipelab-org/pipelock** to version **v3.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipelock-agent-security-scan) to find the latest changes.

## Action Summary

Pipelock is an open-source AI agent firewall and MCP proxy designed to protect against egress control, including the detection of secret leaks, blocked destinations, and tool rules. It uses Linux containment for host restrictions and limits what agents can leak or reach.

## What's Changed


Pipelock checks agent traffic routed through it for secret leaks, blocked destinations and tool rules you set. Linux containment adds host restrictions when configured. This release improves everyday browsing, receipt handling and how you investigate refused requests.

### Added

- **Look up a refusal.** Copy the reference from a refusal, browser block page or hook message into `pipelock explain event ID`. Run `pipelock explain event --blocked --last` for the latest recorded block. A missing event doesn't mean the request went through.
- **Check a running proxy.** `pipelock status --live` shows which listeners are running. The [identity check](docs/identity-diagnostics.md) shows how the proxy chose a policy for a request and which policy it applied.
- **Compare fleet reports with local receipts.** Conductor can check a fleet report against local receipt chains. After an outage, you can also verify retained batches separately. A valid saved batch doesn't prove the receiver got it. See [Conductor recovery](docs/guides/conductor-operator-runbook.md).
- **Try a [Preview build](docs/guides/preview-builds.md).** Previews come from `main` between releases and use a separate signing key. The release title, filename, `pipelock version` and `pipelock update` identify them. Preview installs can update to a newer Preview or Stable release. Stable installs stay on Stable.
- **Compare a local build with CI.** The build manifest for an accepted commit on `main` includes file digests. You can compare the digest of your rebuilt binary without downloading the builds for every platform.

### Breaking Changes / Upgrade Notes for 3.10

- **Save your current configuration, integrity manifest and signature before upgrading.** Keep a copy of your evidence. Stop every proxy sharing a recorder directory before upgrading or rolling back. Check the new configuration with `pipelock check --config path/to/config.yaml`.
- **Check per-site limits.** New `balanced` and `audit` configurations and the `claude-code`, `cursor` and `generic-agent` presets set `fetch_proxy.monitoring.max_requests_per_minute` to `unlimited`. The three agent presets previously used 120 requests per minute ([#2663](https://github.com/pipelab-org/pipelock/pull/2663)). The `strict` preset keeps 30 requests per minute and strict mode requires a number. Existing files keep their values. Omitting the setting still means 60, including in the Helm chart. A single page under HTTPS inspection can exceed that limit. Raise it if needed, or use `unlimited` if you don't need to slow repeated requests to one site. The configuration suggested by `pipelock audit` now scores five points lower because it sets no per-site limit.
- **Review publishing after an untrusted read.** With the balanced policy, an ordinary read no longer holds every publish for approval. Protected targets still require approval. Strict still holds all publishes after that read, and explicit `request_policy` and `mcp_tool_policy` rules keep their configured holds. Audit mode defaults to the permissive policy. The restrictions on hostile content and automatic redirects haven't changed.
- **Review unattended calls.** A taint decision of `ask` now refuses the call immediately. It no longer waits for someone at a terminal. Remove the ignored `response_scanning.ask_timeout_seconds` setting. Newly installed pre-tool hooks refuse the call if the hook fails.
- **Check [wording rules](docs/guides/upgrading-wording-rules.md).** Built-in phrase checks are off by default. Omitting `prompt_injection_detection.enabled` keeps custom rules active. Setting it to `false` disables those too. To keep the built-ins temporarily, set it to `true`. Move phrases you need to custom rules and remove the override before the next feature release. Phrase matches alone are unreliable.
- **Review [image handling](docs/guides/media-policy.md).** The default policy allows more image formats, including checked SVG, and leaves image metadata intact. Check omitted settings on each follower. Inspected pages can still load without some scripts, images or styles.
- **Check request inspection timeouts.** Pipelock can do more decoding work on large HTTP requests. The five-minute deadline for body inspection includes waits and any retry. If inspection runs out of time, HTTP returns 503 and a WebSocket using this check closes with 1011, even in warn or audit mode. The scan didn't finish. That result alone doesn't indicate a secret.
- **Check methods and headers.** Pipelock now scans nonstandard request methods. With `header_mode: sensitive`, it also scans custom header names. A secret in either place can cause a refusal.
- **Update dashboards and alerts.** For `pipelock_kill_switch_denials_total` and `kill_switch_deny` audit events, the initial `endpoint` is now `egress` for proxied traffic, `unmatched` for unknown local paths or the local route, such as `/fetch`. A later CONNECT check can leave it empty. In `pipelock_airlock_denials_total`, nonstandard methods now have `action_class` set to `OTHER`.
- **Review Git hooks and configuration before updating an integrity manifest.** In a Git workspace, `pipelock integrity check` fails against an older manifest until you update it. Check the reported changes first. Then run `pipelock integrity update`, adding `--sign` for signed manifests. This accepts the files as they are. Pipelock now checks Git hooks and configuration but skips routine Git data such as objects, refs, logs and the index. Only the active manifest and its signature get excluded by name. Use `--exclude .git` to skip Git directories. Patterns with multiple `**` are rejected. A clean result with exclusions says `All checked files match manifest.` JSON reports `not_checked` and, where applicable, `manifest_predates_coverage`.
- **Review [MCP configuration](docs/configuration.md).** An `action` now enables `mcp_input_scanning` or `mcp_tool_scanning` when you omit `enabled`. Rules enable `mcp_tool_policy` the same way. With only an action, the MCP proxy uses the built-in rules and applies that action where a rule has none. Write `enabled: false` to keep a section off. Invalid active sections can stop startup. Pipelock also validates enabled profile policies at load time. The local policy hash changes for affected configurations. Existing signed Conductor bundle hashes stay the same.
- **Check standalone MCP listeners and held calls.** With `containment.metrics_exposure` set, `mcp proxy` refuses a metrics listener it can't restrict. Use `--metrics-listen=` for a direct launch without metrics. If a managed listener needs its existing configuration, use a separate wrapper configuration with the same request rules and no `metrics_listen`. Give each legacy MCP proxy that can hold calls its own `flight_recorder.dir` so another startup can't close a live call.
- **Parse MCP messages as JSON.** Over stdio, Pipelock removes formatting line breaks before sending messages to the client or local server. It refuses multiline messages that aren't a single valid JSON value.
- **Rolling back to 3.9.** Restore your previous configuration and matching manifest and signature. Version 3.9 rejects version 3 integrity manifests and `unlimited` request limits. Use a numeric limit and remove `deliver_checked_svg` from configurations and active bundles. Keep the newer evidence for verification.

### Changed

- **Check recording at startup.** `pipelock run` and `pipelock mcp proxy` now say when no receipts will be written, including when an unset or blank `flight_recorder.dir` leaves recording inactive. An active v3 receipt stream still counts as recording. Pass the file created by `pipelock init` with `--config`.
- **Allow time for recorder startup.** Pipelock groups older recordings into separate directories so routine restarts can focus on the active group. A first upgrade with many files in one directory, a large run or slow storage can still delay startup. Wait for the proxy's health check before resuming traffic.
- **Check large evidence folders with `pipelock evidence doctor`.** The recorder check in `pipelock doctor` and `pipelock doctor --startup` can hit a 256-directory limit even when the proxy starts. The dedicated command handles larger folders, reports finding totals and lists runs with no recorded end, newest first. A run may still be open. A clean structural check doesn't prove every receipt is present or trusted.
- **Watch for gaps after outages.** Conductor retries interrupted uploads, paces reconnects and reports gaps in receipt delivery. Optional recording can still miss events while traffic continues. After an interruption, [verify the available receipts](docs/guides/receipt-verification.md).
- **Expect a short delay on some streams.** In block mode, Pipelock buffers recent server-sent events while it checks for matches across events. A block or interruption can discard pending events. Warn mode forwards events immediately.
- **MCP tool discovery has a time limit.** The first readable `tools/list` page starts a 120-second window for the initial inventory. The 10,000-tool limit applies across pages. Each page still gets scanned.
- **Check saved MCP wrapper settings.** `pipelock discover` uses the saved configuration for new wrappers and preserves existing arguments when correcting an executable path. Local installers reject invalid or unreadable configurations, files owned by an untrusted account and files writable by other users.
- **Diagnose MCP Door sign-in failures.** Listener logs distinguish rejected requests from unavailable authentication. An unknown signing key ID can also return 503. The [Keycloak guide](docs/guides/mcp-door-recipe.md) covers signing key selection and rotation. The [configuration reference](docs/configuration.md) clarifies behavioral baselines and entropy thresholds by preset.
- **Approve unfamiliar signing keys.** Outside the default configuration folder, `pipelock init` stops before writing if it finds a valid recorder signing key it doesn't recognize. If you've verified the key, rerun with `--reuse-signing-key`. Later runs can reuse saved approval. Dry runs and runs that leave the configuration untouched skip this check.

### Fixed

- **Signed receipts do less repeated scanning on busy pages under HTTPS inspection.** Pipelock still scans each full address. It now checks for secrets split across fields once, using the text it signs. Discarded address text no longer causes that check to refuse a receipt or block a request that requires one. Configurations with a DLP pattern that uses `keywords` keep the earlier checks.
- **Git diff scanning.** `pipelock git scan-diff` tracks the line counts in each unified diff hunk so it can distinguish added content from file headers. If it can't verify the diff, it returns an error even when exclusions or suppressions remove every finding.
- **In-repo Python reference verifier.** Without a pinned key, the in-repo Python reference verifier checks v2 receipts and chains against each receipt's declared signing key. This checks signature integrity rather than signer trust; pin a trusted key to establish who signed it. The separately published `pipelock-verify` 0.5.0 package still requires a caller-supplied key.
- **Event lookup and report totals.** `pipelock explain event --blocked --last` says when the latest block lacks an ID instead of showing an older block as the latest. `pipelock evidence view` can find the receipt directory from the saved configuration and opens the recording with the latest request. An explicitly blank `--receipt-dir` is rejected. Reports exclude routine proxy messages from findings and count request limits separately from data leaks. Request-limit events no longer carry MITRE technique T1030.
- **Linux containment.** On Linux amd64, the sandbox no longer applies socket-pair restrictions to unrelated socket creation calls. Contained browsers can use HTTPS inspection on a fresh install. `pipelock contain install` previews planned file and service changes with `--dry-run`, leaves an existing personal proxy alone unless you opt in to replacing it, keeps existing v3 receipts on first system setup, and checks workspace and tool access as the agent account. Rollback removes the browser certificate Pipelock installed, stops replacement units before removing accounts, and preserves unrelated trust settings. Failed installs restore changed permissions. Operator launches work with sudo-rs, and launch and upgrade use the installed proxy port.
- **MCP split-secret scanning.** MCP input scanning checks split credentials in the order fields appear in the JSON message, applies repeated-key AWS checks across fields, preserves JSON key order during redaction, and keeps the core credential block active even when redaction or a separate warning runs first.
- **Signed recording.** Windows can write signed evidence. Ending a request early no longer stops recording for later requests. A signing or storage failure still stops recording and now prints a `CRITICAL` message.
- **Incomplete receipt logs.** With a signing key and a single receipt chain, Pipelock can now warn and start after an interrupted run left a gap. It keeps the log, and `pipelock verify-receipt` still reports the gap. Invalid signatures or altered records inside the log still stop startup, as does evidence of a removed receipt in a closed native log. Pipelock can skip a log with an unreadable or altered final receipt. Receipt groups and v3 streams have separate startup checks.
- **Exemptions in signed evidence.** Signed egress records now identify findings allowed by `suppress`, `request_body_scanning.disable_patterns`, `exempt_domains` or `sigv4_credential_routes`. This includes AWS authorization signatures sent to AWS hosts. With `flight_recorder.require_receipts` enabled, Pipelock refuses an exempted finding if it can't save the record.
- **Export a signed MCP refusal.** `pipelock explain event ID --save-receipt event.json` can find a decision signed before the audit request ID was assigned, including blocked MCP responses with a linked action ID. It checks the action ID and transport and rejects conflicting signed request IDs. Export still requires a matching signed action record in legacy evidence.
- **Web requests and uploads.** Transfer-byte quotas now enforce and account server-sent event streams across forward and intercepted HTTPS proxies, and stalled request-body reads stop when the inspection deadline expires. Refusals identify allowlist decisions. Writes preserve `If-None-Match`. Fewer ordinary document and media uploads trigger refusals. Large videos can still take time to scan.
- **AWS access key IDs.** The check now looks for standalone 20-character `AKIA` and `ASIA` IDs, including encoded, lowercase or split forms. It skips IDs embedded in longer alphanumeric strings, split IDs with mixed case and identifiers for users, roles, groups and policies. See [AWS access key IDs](docs/configuration.md#aws-access-key-ids).
- **Integrity checks.** `pipelock integrity check` reports named pipes, sockets and devices without opening them. `init` and `update` refuse them. With `check --verify --json`, signature messages go to stderr so stdout contains only JSON.
- **Unicode scanning.** Pipelock removes combining marks before mapping look-alike letters. It uses Unicode's default-ignorable and format character lists while retaining visible format characters. Newly flagged characters have medium severity, or low for Mongolian variation selectors. The default high threshold stays the same.
- **Receipt source spans.** `pipelock-verifier` rechecks text using the normalization version named in the receipt. New spans use `pipelock-transform-v2`. Older receipts retain v1 behavior. Older verifiers can check new signatures but can't recheck v2 spans.


