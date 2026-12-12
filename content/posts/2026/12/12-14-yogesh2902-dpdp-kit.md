---
title: DPDP Kit Audit
date: 2026-12-12 14:45:45 +00:00
tags:
  - yogesh2902
  - GitHub Actions
draft: false
repo: https://github.com/yogesh2902/dpdp-kit
marketplace: https://github.com/marketplace/actions/dpdp-kit-audit
version: v0.8.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of mapping personal data in Node.js applications to comply with India's Digital Personal Data Protection Act. It helps identify and address privacy concerns by generating a `dpdp.config.ts` file that lists the purpose behind each piece of personal data, ensuring compliance with the Act's requirements. The action also includes tools for consent management, notice generation, rights enforcement, erasure procedures, and child data protection measures.
---


Version updated for **https://github.com/yogesh2902/dpdp-kit** to version **v0.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dpdp-kit-audit) to find the latest changes.

## Action Summary

This GitHub Action automates the process of mapping personal data in Node.js applications to comply with India's Digital Personal Data Protection Act. It helps identify and address privacy concerns by generating a `dpdp.config.ts` file that lists the purpose behind each piece of personal data, ensuring compliance with the Act's requirements. The action also includes tools for consent management, notice generation, rights enforcement, erasure procedures, and child data protection measures.

## What's Changed

**Supabase and plain SQL, and adults-only services.** `audit --schema` and `init` read `.sql` files, such as a Supabase migrations folder, so apps without an ORM get the same schema checks and starter config, and a new [Supabase guide](https://dpdp-kit.js.org/docs/supabase/) covers `auth.users`, Storage and the Data API. `adultsOnly` is for services that turn away anyone under 18. The docs were checked against the Gazette texts of the Act and the Rules. A 0.7 app that changes nothing keeps working, with one deliberate change: the warnings added in 0.7 now fail `--strict`, as 0.7 announced.

### Added

- **`inactivity.countFrom`**: the earliest day the inactivity period counts from. Default `"2027-05-13"`, when Rule 8 comes into force; set `"2025-11-13"` if your lawyer reads the Third Schedule's "commencement" as the day the Rules were published. The audit errors (`invalid-inactivity-start`) on anything that isn't a day between the two. `RULES_PUBLISHED` is exported next to `RULES_COMMENCE`.
- **`--schema` reads plain SQL**: a `.sql` file, or a folder of them read in name order, such as `supabase/migrations` or a `supabase db dump`. `audit --schema` checks it like the other schemas (unmapped personal columns, map entries that no longer exist, erase settings a column can't take, foreign keys that break a legal hold), and `init` writes a config from it. It reads `CREATE TABLE` and the `ALTER TABLE` changes after it (`ADD COLUMN [IF NOT EXISTS]`, `DROP COLUMN`, `RENAME`, `SET` / `DROP NOT NULL`, `TYPE`, `ADD` / `DROP CONSTRAINT`) and `DROP TABLE`, and skips functions, policies, triggers, `do $$` blocks and comments. Tables outside `public` keep their schema in the name (`billing.invoices`). Tables in a schema the SQL doesn't define, such as Supabase's `auth.users` and `storage.objects`, aren't looked for, but still count for account deletion in the legal-hold check. A folder with `.sql` files is read as SQL even if it holds code, and nothing under `supabase/functions/` is ever imported, so `--schema supabase` never runs Edge Functions. `sqlSchema(text)` is exported for use from code.
- **`dpdp-kit init` finds Supabase projects** (`supabase/schemas/`, then `supabase/migrations/`, then `.sql` files in `supabase/`), and takes a foreign key to a people table outside the schema, such as `profiles.id` referencing `auth.users`, as whose rows they are.
- **`adultsOnly: { note }`** for a service that refuses anyone under 18: it clears `children-config-missing` for a date of birth collected only to turn children away, the evidence report says the service refuses children and how (citing Fourth Schedule item B6), and recording a child's age status or a guardian's consent throws `adults-only`. The audit errors on an empty `note` (`adults-only-note-missing`) and on `adultsOnly` with `children` (`children-adults-only-conflict`). It doesn't touch `dpdp_subjects`.
- **The evidence report lists people with no age status recorded** under "What needs attention" when `children` is set: they are treated as adults, which is dpdp-kit's default, not a legal position.
- **A Supabase guide** ([dpdp-kit.js.org/docs/supabase](https://dpdp-kit.js.org/docs/supabase/)): a config from your migrations, mapping `auth.users`, the audit in CI, Supabase as a Data Processor, row-level security as access control, erasing files in Storage with a processor hook, the runtime over a Postgres connection, and keeping dpdp-kit's tables out of the Data API.
- **`init` follows foreign keys to find whose rows they are.** A table whose primary key references a people table's (`profiles.id` → `auth.users`, then `private_profiles.id` → `profiles.id`) is a people table too, and any column whose foreign key points at one marks whose rows they are, whatever its name: `spots.created_by`, `spot_fixes.sent_by`. With several such columns, one named for a person (`user_id`, `person`) wins, then the primary key, and a TODO says to check it (`reports.user_id` and `reporter_id`).
- **`init` on a schema that references Supabase's `auth.users`** adds a commented example mapping its sign-in `email` and `phone`, which the audit can't see because your SQL doesn't create that table.
- **psql `\i` and `\ir` include lines are followed** when reading SQL (`\ir` relative to the including file). Each file is read once: in a folder, a file another one includes is read where it's included, not again in name order, and include cycles stop at the first repeat. A missing included file is reported and skipped. Other meta-commands (`\set`, `\echo`) are skipped.
- `SchemaColumn.primaryKey` and `SchemaReference.targetColumns`, from `sqlSchema()`, `drizzleSchema()` and `prismaSchema()`.

### Changed

- **The warnings added in 0.7 now fail `--strict`**, as 0.7 announced: `children-config-missing`, `child-tracking-undeclared`, `child-legitimate-use`, `child-exemption-note-missing` and `inactivity-keep-empty`. Without `--strict` they are still warnings.
- **Docs checked against the Gazette texts of the Act and the Rules** by Nidhi Bharti. Corrected: cross-border transfers (Section 16 restricts by notification), consent conditions (Section 6(1)), when the Act applies (Section 3), Rule 8(3) (a one-year minimum, then erasure), and how long consent records are kept. "Who does what" marks proof of consent, erasure and access logs as shared, adds missing citations (Sections 8(1), 8(4), 8(8), 8(11), Rule 9, Rule 13), and the homepage says penalties are maximums imposed only for significant breaches after an inquiry. Choices dpdp-kit makes where the law is silent or ambiguous (inactivity start, coming of age, no age recorded, children and legitimate uses) are labelled as its reading.
- **Legal sources**: the corrigendum G.S.R. 892(E) corrects Rule 13(5) and Rule 23(1), not Rules 11 and 19 as the docs said. The Hindi corrigendum G.S.R. 113(E) (5 February 2026) and the Removal of Difficulties Order, 2026 (S.O. 5458(E), 6 October 2026: editorial changes to Sections 9(1) and 10(2)(c)(ii)) are listed; neither changes what dpdp-kit does.
- `DpdpErrorCode` adds `"adults-only"`: an exhaustive `switch` over it needs the new case.
- **`--schema` on a folder that holds both `.sql` files and TypeScript or JavaScript** reads the SQL, where 0.7 imported the modules as a Drizzle schema. It says so, and how to read the modules instead: point `--schema` at the schema file.
- The Fourth Schedule item A4 description follows the Rules' wording: an individual in whose care children in a crèche or child day care centre are entrusted.
- **The drift check and `init` no longer flag link columns or boolean columns by name alone**, where the schema gives types and foreign keys (SQL, Drizzle, Prisma). A foreign key to another table's row (`reports.photo_id` → `spot_photos`) isn't flagged by the word in its name; a link to a people table still is. A boolean column isn't flagged as contact or identity data (`whatsapp_consent`); other categories still are. `birth_date date` and `phone text` are flagged as before.

### Fixed

- **A data map table with a schema, such as `table: "auth.users"` or `"billing.invoices"`, works at runtime.** `postgresData`, `prismaData`, `drizzleData`, `mysqlData` and `sqliteData` quoted the whole name as one identifier (`"auth.users"`), so the database looked for a table named that and failed with "relation does not exist", breaking access summaries, corrections, erasure and account deletion for that table. Each part is now quoted on its own: `"auth"."users"`, `` `shop`.`orders` ``. A name already quoted the same way still works, and a table whose name has a dot in it is written quoted: `'"my.table"'`.

### Upgrading from 0.7.x

1. **Nothing to do** if you don't run `audit --strict`, or your audit has none of the five warnings above. No storage changes: no new tables or columns.
2. **`audit --strict` in CI** fails on those five warnings now. Fix them, or run without `--strict` until you do. A date of birth collected only to refuse children is the usual source of `children-config-missing`: add `adultsOnly: { note }`.
3. **`--schema` pointed at a folder with both `.sql` files and code** reads the SQL now. To read a Drizzle or Mongoose schema there, point `--schema` at the schema file.
4. **Types**: an exhaustive `switch` over `DpdpErrorCode` needs `"adults-only"`.

## Install

```bash
npm i dpdp-kit@0.8.0
```

- Docs: https://dpdp-kit.js.org/
- npm: https://www.npmjs.com/package/dpdp-kit/v/0.8.0
- Full changelog: https://github.com/yogesh2902/dpdp-kit/blob/main/CHANGELOG.md

