---
title: sentinel-lint
date: 2026-12-30 10:30:06 +00:00
tags:
  - draarivpatel-ui
  - GitHub Actions
draft: false
repo: https://github.com/draarivpatel-ui/sentinel-lint
marketplace: https://github.com/marketplace/actions/sentinel-lint
version: v0.21.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  sentinel-lint is an open-source tool developed by Draarivpatel-ui that automates security scans for various configuration files used in software development environments such as GitHub Actions, GitLab CI pipelines, MCP manifests, AI agent instruction files, Dockerfiles, Compose files, Kubernetes manifests, Helm charts and Terraform. It identifies security vulnerabilities, including committed credentials, and provides detailed reports on where issues are located, allowing developers to fix them promptly. The tool supports 101 security rules, is offline-only, and has no runtime dependencies.
---


Version updated for **https://github.com/draarivpatel-ui/sentinel-lint** to version **v0.21.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinel-lint) to find the latest changes.

## Action Summary

sentinel-lint is an open-source tool developed by Draarivpatel-ui that automates security scans for various configuration files used in software development environments such as GitHub Actions, GitLab CI pipelines, MCP manifests, AI agent instruction files, Dockerfiles, Compose files, Kubernetes manifests, Helm charts and Terraform. It identifies security vulnerabilities, including committed credentials, and provides detailed reports on where issues are located, allowing developers to fix them promptly. The tool supports 101 security rules, is offline-only, and has no runtime dependencies.

## What's Changed

**Four new rules, for unsafe YAML loading, for ElastiCache and MemoryDB without encryption and for load balancers on plain HTTP, 101 in all, and a truer S3 ACL check**

**A new rule for Python YAML loading.** `repo/python-insecure-yaml-load` (CWE-502) reports `yaml.load()` and `yaml.load_all()` without a loader or with `Loader`, `CLoader`, `UnsafeLoader` or `CUnsafeLoader`, also when the import stands under another name, and `yaml.unsafe_load()` and `yaml.unsafe_load_all()`. Before, unsafe YAML loading was not reported. `SafeLoader`, `CSafeLoader` and `FullLoader` stay quiet, and so does a loader the rule does not know. The rule is an error. Thanks to @avantikaab1507 (#234).

**A new rule for ElastiCache.** `terraform/elasticache-at-rest-encryption-disabled` (CWE-311) reports an `aws_elasticache_replication_group` with `at_rest_encryption_enabled = false`, which leaves cached data and backups unencrypted on disk. It also reports a group with `engine = "redis"` that leaves the setting out, because the AWS provider then uses `false`. For `valkey`, a variable or no engine it stays quiet. The rule is a warning. Thanks to @Valoux-sec for both parts (#291 and #307, close #190 and #294).

**A new rule for MemoryDB.** `terraform/memorydb-tls-disabled` (CWE-319) reports an `aws_memorydb_cluster` with `tls_enabled = false`. Traffic is then not encrypted, and AWS requires the `open-access` ACL, so clients connect without signing in. A setting that is left out is not reported, because TLS is on by default. The rule is a warning. Thanks to @sam2900 (#304, closes #278).

**A new rule for load balancers.** `terraform/lb-listener-http` (CWE-319) reports an `aws_lb_listener` with `protocol = "HTTP"`, which takes traffic that can be read on the way. The usual listener on port 80 that only redirects to HTTPS stays quiet, also when the redirect stands in a `dynamic` block or its protocol is a variable. The rule is a warning. Thanks to @badrisatyam1-ctrl (#308, closes #297).

**The S3 ACL check says what is really public.** `terraform/public-bucket-acl` now reports the `authenticated-read` ACL, which lets every AWS account read the bucket, not only the users of the owner's account, and no longer reports `website`, which is not a canned S3 ACL. Before, `authenticated-read` passed without a word and `website` was reported. It also reads `block_public_acls = "false"` like `false`, as Terraform does. Thanks to @saket-bhadada (#289, fixes #281).

**Three repairs in rules that were there.** `mcp/unpinned-npx-package` took the value of an option such as `--token` for the package and repeated it in the finding, and the package behind it was not looked at. It now knows which npm options take a value. `actions/expression-dataflow` reads the options of jq, jaq, gojq and yq as each tool does, so `jq -nf /dev/stdin` is reported. `repo/python-insecure-yaml-load` follows more ordinary Python, such as `:=`, `pytest.importorskip("yaml")` and a loader kept in a class attribute (#292).

**Easier to start contributing.** The page for newcomers links to the open starter issues instead of a fixed list of twenty rules, many of which were already done, and says in a few lines how to take one and what a new rule needs (#290). All but three of the rules in [docs/rules.md](https://github.com/draarivpatel-ui/sentinel-lint/blob/v0.21.0/docs/rules.md) now have an example of what they report, and a test scans each one (#293).

**TypeScript.** The type declarations compile in a strict TypeScript project now (#305). Streams use the small `InputStream` and `OutputStream` types, so `@types/node` is not needed, and `SarifRun.results` is a list of `SarifResult`.

**Before you update**

Python files that call `yaml.load` without a safe loader get a new finding. Terraform files that turn at-rest encryption of an ElastiCache replication group off or leave it out for `redis`, that turn TLS of a MemoryDB cluster off, that have a load balancer listener on plain HTTP, or that set `acl = "authenticated-read"`, get a new finding, and files with `acl = "website"` lose one. Findings of the new rules are new, so they show up once more in a baseline.

**Known limits**

Outputs of actions and reusable workflows are not followed, and neither are writes from Python or Node.js. The YAML rule does not follow a function that is given another name, as in `load = yaml.load`, and when one file holds very many YAML calls, the later ones are not checked and the run says so. What else is not looked at is in [docs/rules.md](https://github.com/draarivpatel-ui/sentinel-lint/blob/v0.21.0/docs/rules.md). The [changelog](https://github.com/draarivpatel-ui/sentinel-lint/blob/v0.21.0/CHANGELOG.md) has every change.

```yaml
- uses: draarivpatel-ui/sentinel-lint@v0.21.0
```

```sh
npx sentinel-lint@0.21.0 scan .
```

AI tools helped prepare this release.

