---
title: "GoSQLX Lint Action"
date: 2027-01-02 09:43:51 +00:00
tags:
  - "ajitpratap0"
  - GitHub Actions
draft: false
repo: "https://github.com/ajitpratap0/GoSQLX"
marketplace: "https://github.com/marketplace/actions/gosqlx-lint-action"
version: "v1.21.0"
dependentsNumber: "3"
actionType: "Composite"
actionSummary: "GoSQLX is a production-ready SQL parsing SDK for Go that provides zero-copy optimizations and intelligent object pooling for parsing and generating ASTs from SQL. It supports 9 dialects including PostgreSQL, MySQL, MariaDB, SQL Server, Oracle, SQLite, Snowflake, and ClickHouse, and includes features like CTEs, window functions, MERGE, and set operations."
---


Version updated for **https://github.com/ajitpratap0/GoSQLX** to version **v1.21.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gosqlx-lint-action) to find the latest changes.

## Action Summary

GoSQLX is a production-ready SQL parsing SDK for Go that provides zero-copy optimizations and intelligent object pooling for parsing and generating ASTs from SQL. It supports 9 dialects including PostgreSQL, MySQL, MariaDB, SQL Server, Oracle, SQLite, Snowflake, and ClickHouse, and includes features like CTEs, window functions, MERGE, and set operations.

## What's Changed

## GoSQLX v1.21.0

High-performance SQL parsing SDK for Go with zero-copy tokenization and object pooling.

### Requirements

- Go 1.27.5 or later (`go 1.27.5` in `go.mod`). Projects that must build with Go 1.26 stay on v1.18.x, which receives critical and high severity fixes (see [SECURITY.md](https://github.com/ajitpratap0/GoSQLX/blob/main/SECURITY.md)).
- Prebuilt macOS binaries need macOS 13 (Ventura) or later, the Go 1.27 platform minimum.

Release notes: [CHANGELOG](https://github.com/ajitpratap0/GoSQLX/blob/main/CHANGELOG.md) · upgrade checklist: [MIGRATION](https://github.com/ajitpratap0/GoSQLX/blob/main/docs/MIGRATION.md)

## Changelog
### New Features
* 907bc390b226cac79c83b8c3fd1f8963d0b56289 feat(bindings): full lint profile in the Python and C bindings (#1240)
* 3a3d3221da08f6469fa26083fac026e5f2723e17 feat(bindings): lineage follows WITH queries, subqueries, UNION and wildcards
* cec8e64ef126900da5ee7b02cb25d3318ef6864e feat(cli): make --max-line, parse --ast and the analyze focus options work (#1240)
* ac04e9d43543df25f9d2222755dbce1a7487168d feat(dialects): BigQuery pipe syntax, STRUCT field access, Redshift AUTO REFRESH (#1245)
* d51ecef42048bdacb40ce55659a368ff45622cd6 feat(dialects): parse more of each vendor's syntax (#1258)
* 4207acd9971ae4c99d6958987f43b82d21afad5f feat(duckdb): add DuckDB as a dialect with its own grammar
* 5887dfbd7627a3bfeeaa60e8fe488ad35ca2038d feat(lint): add opt-in profiles to the Action, MCP and editors (#1174)
* d26f2f091691798ae73e8a1d3856659dab935ab7 feat(lint): fix column alignment, comma placement, explicit AS and literal OR chains (#1241)
* df64c5b27611cf88e77736a296b30de9bf55f5ed feat(lint): obey .gosqlx.yml rules everywhere and add ignore comments (#1241)
* d33baa88a1f1dead8e0d39389993889349c5d3d4 feat(lint): offer the full rule set through an opt-in CLI profile (#1169)
* 3602f80d1adcfa510ad324782806ee0f0b01d7fc feat(lsp): add go to definition, find references and rename (#1247)
* 49db9b5d380f9e6b8381bd03079776a05602f9b0 feat(npm): JavaScript package with the parser, tools, schema check and lineage
* 47a533acac0cc27a5ced1d79849ad19c6753e711 feat(parser): parse PL/SQL, PL/pgSQL, MySQL and MariaDB routine bodies
* 771fb9691daa1e1c875d47c5e9907e3dea6ca837 feat(python): optimizer advice, schema check and column lineage
* 0a5d2d7de35a8b2811cef8fa24494d1ef411594e feat(release): ship the gosqlx command in GitHub releases (#1240)
* 30e70581c9250c2742359b32dabfbdee635ad7ac feat(review): add six offline SQL change review tools (#1193)
* ac2d64a073f4e4c367eb09680e9cf79c34ad411e feat(schema): add opt-in catalog validation for qualified tables and nested queries (#1163)
* d2b4864579072e5d830765e8291eb1613d2310c5 feat(schema): resolve joined columns in scoped USING checks (#1165)
* daeb51e0e79b9e9a8840ea484ea5cc60eba4eed5 feat(schema): shared optimizer, schema check and lineage results for bindings
* 33c2d2f4b5b71d3c59d71b964ca7242a8abab344 feat(schema): trace JOIN ON and WHERE column dependencies separately (#1189)
* ed6260570345176ea696c841db2d9d80a2ed9b4a feat(schema): trace column lineage through whole queries (#1239)
* 1ba7c5b737e4393ea3de58c097ed20ccb980a134 feat(schema): trace dependencies across aliased derived tables (#1205)
* 10c7ff4402a90d6d01ad705ea5578c448e60aff8 feat(schema): trace physical column lineage for SELECT projections (#1175)
* ea863269a0af2f47e720982333457ae4c5d94444 feat(schema): validate nonrecursive CTE projections in scoped queries (#1166)
* 3ae20f81517a496196df58a954e4bf2800b8ee84 feat(sqlserver): parse procedure and function bodies, BREAK and CONTINUE (#1242)
* 0075929aeee9fbe46dcfa593115f21c06a93b7a2 feat(transpile): name the source construct in every refusal
* 0547ce239dd8726c75abe29b4eb66e4b3871253c feat(transpile): translate the common refused constructs (#1250)
* 757c312956d1384b7774ec0c5beb614ba948d095 feat(transpile): translate with a schema (#1254)
* 260f31f82c30f44df917a324ddba003b6091e816 feat(transpiler): keep comments and report every unsupported construct (#1209)
* 45bc715d3e1417fc9583e1f678d39c3081c29522 feat(validate): say when a statement was not checked (#1244)
* 42003410a43847c4c146e7dadb068fa5681c50e7 feat(wasm): optimizer advice, schema check and lineage for the npm build
* c130e195a3cc46ab29204f24099e05d3b9d411d5 feat(website): compare parsers query by query on the Benchmarks page (#1200)
* 72632039e131ee97ae712b6f90685145cf8a36a7 feat(website): line up one library next to GoSQLX on the compare pages (#1199)
* 75ac6698adf49a50065a02e03427613e6a145c9b feat(website): rebuild the playground around one query with every answer at once (#1201)
* 2a13aa383721d127ffbf02f9c31e88d088919f42 feat(website): rework the Docs tab layout and motion (#1197)
* 738897abee8802fcca88b2ab518ae6674c43c839 feat(website): rework the blog list and post layout (#1196)
* 87fc42814b1b6dabb21c50a66838ba17ebfda5be feat(website): rework the changelog tab and cut its weight (#1198)
* 2cd63bd78fb6387be085dbda9351201f0b5b0764 feat(website): show real parsing and translation on the homepage (#1194)
* 11cb3ce3968a08fcccdb18cb81fd2952fcfe572c feat(website): show the VS Code extension at work on its page (#1195)
* 487fa0d315ab256dae386fbb24109d7197665db6 feat: read Jinja and dbt templates in format, lint and validate (#1248)
* 53d0b98a38ac3df99aeab6945619358b6b68b568 feat: read application parameters in every dialect (#1243)
### Bug Fixes
* 20593f7caa04d9047701a68f6e31692698da9beb fix(action): keep the real file path in annotations
* 33e2ffea59be258e22f2b573c8f50f35cd2e07af fix(action): retain PR diagnostics and SARIF on validation failure (#1160)
* 2ef3fd3c74a55e776e601eaa8222b04a8129b5bf fix(advisor): report where each suggestion is
* 1ff6b4e6060fa1779ca053906caf1e8d5acfd026 fix(ast): render a missing keyword argument without panicking (#1178)
* d46b632d01c583cbab9336e92675b4bc4e857ade fix(build): build on 32-bit platforms, and split the formatter's race tests
* 259b1f5ee1ab155411eeda75b6f4729c36ceba23 fix(cli): enforce configured size limits on every SQL file read (#1156)
* 1fe5be17a3e654c31bd279681d86ad5a957a7f63 fix(cli): make the Action's file, directory and config inputs work (#1219)
* 3adfe6afa36d89abe30abd40dbde0338e703dc0e fix(cli): report error lines in SARIF and error codes in JSON (#1217)
* a7035924a271bf82d566a81815d3f2e999ef2018 fix(cli): report error positions in the file for very large scripts (#1208)
* a5981cef40fb18ffe49495cd9a38c27139321ff7 fix(cli): show the description of analyze issues that have no title
* c6a987355e2b5666d5964fa8ccf649113c20141c fix(deps): refresh minimatch in website and VS Code extension (#1213)
* 2f08674b22348e68b7a365fb9a9b3f9781fb0448 fix(duckdb): correct the faults found in review
* 07a44464a81129da5475c3becaa8399695cb0b29 fix(duckdb): do not read struct field names as columns
* a4e44d08f5fceb816cdd5e87242a34418b2ecf67 fix(enginecheck): read the case files through os.DirFS
* 452c694f67367fafdf03e2adc613ab3caffb52ae fix(jinja): keep repeated strings with an escaped quote in templates (#1248)
* 7828c60e8ace15b43822fab154523ed4f58588a8 fix(jinja): read a backslash as an ordinary character where it is one
* 2c8e39734dc0a3e7d87a3331d45d10fc4e8673e1 fix(lint): auto-fix the rest of a template when one fix is refused
* e899f6ef50cd2f7d5b8c2c5c216955e60c13a0c8 fix(lint): keep an OR chain before a Jinja expression in a select list
* 025fa6dda1246497ba91e555a4911e09b682dbf3 fix(lint): keep an OR chain next to a Jinja expression
* c5a1e21cba4402dd958e87e44a63c306c891e878 fix(lsp): make completion, format, dialect and validation settings work (#1214)
* 4f53de3d67b468e8dc6abfcd0b1243d8ace0cdb9 fix(mcp): add --help and --version and reject unknown arguments
* 96b0293e5aaa82097bbe5c964a44326dcd00fca5 fix(parser): check first statements of routine bodies and labels after BEGIN
* 253dd8e10a303d72b6d48d5f5d681a9865a70446 fix(parser): check more statements in routine bodies and scope their names
* 09db8bf1a4e0924a7c6f25b110053baa8d6bda75 fix(parser): formatting keeps names, aliases and ClickHouse wildcard order
* 3f81c4b393495cfcc5a85153789aecf5a452f591 fix(parser): read Redshift's bitwise operators and || from left to right
* a0abe5d8f7e44d5a7b8f9213bcefbedc188877f8 fix(python): raise instead of hanging in a forked process (#1220)
* fca0d6a1ce0c2b481ae2c8298cec07468a205d3d fix(schema): check queries that call a function without arguments
* c0a8c28c411d483fc4e230f2c3c99bb77d4d30e6 fix(schema): detect conflicting table aliases in scoped validation (#1173)
* 0e731c1d7bdf50053cdbad8f7800cc850de655ab fix(schema): leave file names out of lineage diagnostics
* 612a2203c05d9ce7f17dc4bf70309dc07c74324c fix(schema): refuse lineage where names or types have two readings
* 1be11922516e1bcea9ed79e586c55d6c95a54d88 fix(scripts): make the local fuzz commands fuzz (#1215)
* f58b9116aa126143231c8ad626e61320213cdb83 fix(security): report always-true AND terms and negated constants (#1210)
* 3d84ca980500146ca628318ebe5669be3d9d04fe fix(snowflake): parse typed parameter lists of lambdas
* d163f06634284ee7d65b932282fa4a765fd342fa fix(sql): verify warehouse grammar and reject incompatible Snowflake DDL (#1192)
* 83ea47503489f48777b187fc87fa4b4ce9593567 fix(transpile): compute ClickHouse bit shifts in the width of the source
* f67d61283514481d07ed432e49e0a7bf07fde0a0 fix(transpile): keep date fields, rounding and aggregate order, and read real schema dumps
* f51e6730d2b5b7f734b714258477c376e6ffca34 fix(transpile): keep row counts within int on 32-bit builds
* 6503e07a39e3288fd63c29d2414e8842471f94af fix(transpile): keep the quotes of names only the target reserves
* be0a2170cd18453266602b3c8b5ab0cacf54bae2 fix(transpile): keep the result of MD5, INSTR and empty counts in ClickHouse
* b8146f787285feb9950a8b7a5975086c5e29adaf fix(transpile): keep the result of functions two engines read differently
* 30a41a69de60ff5f02ab5436b6f2931841bb7c8d fix(transpile): keep the unit of LENGTH and other meanings Codex found
* ec12756e38d625b49db57d266dcb7f79e0f7c973 fix(transpile): list the changed keys as behaviour changes, GREATEST(a) for SQLite
* c8052c288207411e045d086b3f937142b37b0e15 fix(transpile): put column defaults in parentheses where the target needs them
* 90f0132325ac65a829f65c32f442d7bc5b114317 fix(transpile): rewrite or refuse the rest of the engine rejections (#1149)
* 72c24cc2af3cb952b2ff279a21e968617522717d fix(transpile): select limited PostgreSQL writes by tableoid and ctid
* 82f719304bad33d4ad1c9a16b90be0c57a101867 fix(transpile): translate computed SUBSTR starts and warehouse column types (#1236)
* 8ef45f9f4f39cd14cb958ad44a483171ef805fe2 fix(transpile): translate or refuse functions SQL Server does not have (#1149)
* a50f3f640c8f74105c515b5be53020b6a7a66acf fix(transpile): translate the current UTC time and refuse time zone conversions
* 3b243456c129def4772d1f8936d193e574199ae8 fix(transpile): widen generated keys and translate MEDIAN and LAST_DAY
* 370a590c2afdcf12ff620adbb5af33f43430eb7e fix(transpile): widen the literal in a masked ClickHouse shift
* 91855aa36eeda98e4e35ff212ae2952e989a2de8 fix(transpile): write column types the target lacks as its own
* 4c8f89578e721578f2bb2830e4a5629526359416 fix(transpiler): check BigQuery and Redshift output with the target parser (#1161)
* c07f5fb5df56c50e378a01fdbb6556e6a8d1687b fix(transpiler): guard PostgreSQL and SQLite output and translate text TRIM (#1172)
* 9214bf1b928ffbaa5a7020df84ea800ba53cfdf8 fix(transpiler): guard SQLite CASE ordering and compare rows on four engines (#1177)
* 2d4a2ce7463f7488e7f4f0117711fc9dbbd57a02 fix(transpiler): keep MySQL STDDEV and VARIANCE as population values (#1203)
* 98358ec3f05a9fb261055921be95128c7403ef1b fix(transpiler): keep MySQL STDDEV and VARIANCE as population values for every target (#1218)
* 617726c58d8ce9d18022fa6221f103bf8c7a67c0 fix(transpiler): keep columns beside a NULL in an IN list for ClickHouse
* 260f17bf592947008e337cb450080f5c68b4b971 fix(transpiler): keep date, time and numeric type meaning across engines (#1224)
* 04841014a4aeab0ce4a15a02ec771ce5990c2528 fix(transpiler): keep the rows of NOT IN with a NULL to and from ClickHouse
* d5c6194b59e2222f238f708388bd87ce56c9b4a5 fix(transpiler): preserve SQLite order aliases and verify translated rows (#1190)
* 214726197f8d6d1d3b10912863e6416c6f9cc0eb fix(transpiler): preserve quoted identifiers in BigQuery output (#1158)
* 171e6a985918f4c1591d7a1d7400f848769faa2b fix(transpiler): refuse -> and ->> when the target reads the right side differently
* fd54dd5119b4e39fe461f8f6eefef45c7e33db83 fix(transpiler): refuse SQLite TRIM of a value not known to be text (#1176)
* 3cf18450ab260ce4a7cf7770029b61425f34b37e fix(transpiler): refuse case-only name pairs and SYSDATE() calls that change meaning (#1216)
* d429ce47f6ed4fc39659fecf77fd8193b3117477 fix(transpiler): refuse or rewrite calls and writes that change results (#1223)
* 3649c63bfc098a5c9da5f27a43a5266ee9e06d09 fix(transpiler): reject single-argument ISNULL on SQL Server and check translated rows (#1181)
* 0bb2a5f19a7718f1aaa1c3a1022ac6b18f5bac29 fix(transpiler): translate COUNT(ALL x) to BigQuery as COUNT(x) (#1206)
* c56e3a981dfe2a853b5eb85bd104dfe7cc5e8cbb fix: keep SQL names, wildcard order and the end of line comments
* 747c42c5021fb3fd698ffbe6928b379cb952d883 fix: keep delimited @ names, compound MySQL handlers and trigger columns
* 59a732b075416ecac9c9b9fc012eebc9969ea96b fix: read source types before rewriting, refuse incomplete clauses
### Performance
* c6cd63191d82b3143b64979b72bea621c07c9d5b perf(ast): append SQL Server EXEC children to the traversal buffer (#1162)
* bb26b4fd5813b8bde063b668741fccf36b684948 perf(ast): keep rare routine details behind one pointer, list tail children directly
* caa1a611040f6a121e8c2927919c644bd2fa0baa perf(ast): reuse SQL Server statement buffers for DECLARE, EXEC and PRINT (#1179)
* 98f1bfa8587aa5b2f27ed3eb9cf755c17e3252e5 perf(ast): reuse traversal storage for SQL Server statement children (#1168)
* d83b4c01f6308028846f1700dcbce6a3b8c02dae perf(ast): reuse walk buffers for SQL Server control flow and correct arm64 benchmarks (#1191)
* eb1852acf921375b167b62fefa23d328805531e1 perf(cli): validate large scripts in linear time (#1157)
* 06e01c22af8e6c327c25c4f86533c0a60accb2f8 perf(formatter): test the dialect before comparing a table alias
* f58d95b358c214adc165625fb49091f520f1beda perf(init): build three lookup tables on first use
* 6c1d4d65e6a787564715c8d509b235ffa3b671e6 perf(lint): record only nested ORs in L021
* 72ba93a1ce8faf147ec9fda2133ea5d421941257 perf(linter): skip two tree walks when nothing can match
* ff347915b1f03cc1159bc77b372ab5598b2a6697 perf(parser): allocate a single SQL Server declaration together (#1171)
* dba4b499817715d048f00d357b3d3cb3d4752994 perf(parser): compile statement forms on first use, skip them when linting
* 08ad08b5b61dbb9fd09f495856235d65b6732007 perf(parser): keep one-dialect syntax out of the busiest parser functions
* acdc7c0e4c3f739b343dff1f7d189f15180f81cb perf(parser): reuse boxed digit strings for single-digit numeric literals (#1207)
* 5d200a6ab408834976be7a456db0ba827972f59f perf(parser): screen names before the keyword lookup
* de9c4a5726bbcd4c86fcc1919a66d4352016e2f0 perf(parser): test for PL/SQL bodies inline
* 0079c304da707209dc91dbf653dd581a2ae98bd9 perf(transpile): look for vendor syntax only where it can be
* 5f8ef133584b173f3a3bb532a0148b017eb8780a perf(transpiler): build three start-up tables on first use
* b1a742c38109cbc0810ac2a4998a04477ef5fc6a perf(transpiler): look up type plans without a sync.Map
* 37a90f515fcbe34ecc1dcd5c3c5502cf1ca03a10 perf(website): read Tailwind class names from code only
* 9bd0d8200a80392a02b408f2ba1ed8cd008c076e perf: linear-time script translation and smaller security tokens (#1227)
* f1a6a617afc1f43a0ff3f0872e3688b336c78ca3 test(perf): exclude script construction from the stacked scan benchmark (#1180)
### Other
* 62269dcdf969d74f7f25c0e35ce3db3aa19d9722 chore(ci)(deps): bump actions/setup-python from 5.6.0 to 7.1.0 (#1187)
* 96ef603024863d65f446272ca0690974ac6f7846 chore(ci)(deps): bump actions/stale from 9.1.0 to 11.0.0 (#1186)
* aaac093914e3ccb2bea2d5640ff1c8b58164e284 chore(ci)(deps): bump golangci/golangci-lint-action from 9.3.0 to 10.0.0 (#1185)
* 5da79d9c140e5911a1dd7cd5fb4da4404a036ad9 chore(ci)(deps): bump the github-actions group with 3 updates (#1184)
* b8498621bb2634443b868ed91d57279ec677ef98 chore(ci)(deps): bump treosh/lighthouse-ci-action from 12.6.2 to 13.9.0 (#1188)
* add10bee37063c20aef63ddc1d226c14367af871 chore(deps)(deps): bump pygments in /python in the python-tooling group (#1183)
* ffdd73cfdfb273bb854496a974506f6451345e2d chore(deps): upgrade the website to Next.js 16.5.3 (#1170)
* 0eece887e8ccf65637cae5edf82b24a061044219 chore(release): v1.20.0 pins and benchmark refresh (#1150)
* bf5b0fe7b144668d56824a59d02e8e361be39b2e chore(website): refresh the generated demo results
* 76e0096e49895bc483fa95f4b43331c8900e1d8e ci(release): make publishing retryable and write one release checklist (#1222)
* 6448423ebeb9a8a2aa4e1594bcaac69fb1628e03 ci(test): run each fuzz smoke target and propagate failures (#1159)
* ad50694eec8f211ea91343e0e2450ccb814e9a9e ci(windows): run the SQL Server LocalDB test before the race tests
* 2dd55e9d2fedbffc64f5a7e1cfedaefc06ad9740 ci: count the parent package's tests in the transpiler rules' coverage
* 526a62ed60899a7701442fce46cd9e7131aef0e0 docs(changelog): fix v1.20.0 comparison links (#1153)
* 525f88ca22c3455c02f18ee2b0dd425073e925eb docs(lint): describe compatible Action and CLI versions and MCP profile discovery (#1182)
* 9a70c4efb35937c82bebbaa875b51afb5287300f docs(migration): list the option, CONNECT BY, Python and MySQL changes of v1.21.0
* e1efe55ce982b4dc5bc63a83a6425944a71e0cb0 docs(project): update v1.20 guidance and check documentation examples (#1154)
* 2879ae5e4d5cff2ec1da2e6e8b1f996b8c9bb568 docs(security): correct the CI fuzzing and max_file_size statements (#1202)
* e4da5b27f38ee56df9635203e57f4049a90c4bad feat(parser)!: Redshift, Snowflake and SQL Server grammar, bare names and lint fixes (#1226)
* 84cbf621aeb7e7d364fdbb6c85055bc46538de59 feat(transpiler)!: refuse or rewrite forms the target engine rejects (#1225)
* 1b8b03011d614406a07c0e3543bd1e6cdd5dc574 fix(transpiler)!: rewrite or refuse unsupported target SQL (#1155)
* 3461e8a552cc8557519a5b714451fd76c1e09b2e perf(lint,advisor,format): make long OR conditions linear
* 5982bc9709d40cc7bccc42e401258af6dfa22b41 release: v1.21.0 (#1228)
* eb95a5e493f7959ff482603f4dffdeaa4c7f86d4 test(ast): keep stack free before the deliberate nil dereferences
* d920f48537a2f00d63d5df2b60bd790f1d24ef96 test(cli): run the stdin pipeline checks against the real binary (#1212)
* a3726f33c0a7ad91b3042395fedae15f48d0630d test(gosqlx): pin how one-statement MySQL routines split
* 21e8a4e515dbbe45bbfa43e7ab0f003160ef841c test(npm): use an unknown LOAD DATA form as the unchecked statement (#1244)
* 48524e8761f5d7219bc1d545c65ad95ad0b614fe test(parser): time the static member scan at one nesting depth (#1152)
* 30934e11d7668ef5c1bc8509adb3e8de6a9a6930 test(tokenizer): isolate inline comment scaling from buffer allocation (#1164)
* 67140b8d7c002e51698636dc0fd8daab23a8ba0e test(transpile): cover rounded casts and calls that end like CURRENT_TIMESTAMP
* e3172f3965ce94dc567cfc750f9b926c9839cb64 test(transpile): run translated SQL on real databases every night (#1237)
* c41a64c5d116c6a22d27914e32611b4de5e31138 test(transpiler): check translated rows on SQLite (#1167)
* 7c892d253d48da76bf3e84b27815d63b0e1b9481 test(transpiler): verify SQLite rows for SQL Server, ClickHouse and Oracle (#1204)

## Documentation

- [Getting Started](https://github.com/ajitpratap0/GoSQLX/blob/main/docs/USAGE_GUIDE.md)
- [API Reference](https://github.com/ajitpratap0/GoSQLX/blob/main/docs/API_REFERENCE.md)
- [Examples](https://github.com/ajitpratap0/GoSQLX/tree/main/examples)

**Full Changelog**: https://github.com/ajitpratap0/GoSQLX/compare/v1.20.0...v1.21.0

