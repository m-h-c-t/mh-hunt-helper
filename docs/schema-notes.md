# Schema notes

Facts about the three MHCT databases that later migration phases depend on. Every item is either answered (with its source) or marked **Unknown** with who could answer it. See `docs/migration-claude.md` for the plan these feed.

## 1. Provenance

| File | Schema | Source | Date |
|---|---|---|---|
| `database/schema/hunts-schema.sql` | `mhhunthelper` | **production**, `mysqldump` via DBeaver | 2026-11-03 |
| `database/schema/maps-schema.sql` | `mhmapspotter` | **production**, `mysqldump` via DBeaver | 2026-11-03 |
| `database/schema/convertibles-schema.sql` | `mhconverter` | **production**, `mysqldump` via DBeaver | 2026-11-03 |

These files are the **canonical baseline**. Production runs **MySQL 8.0.45** (`8.0.45-0ubuntu0.22.04.1`, from the headers of the public backups at backups.mhct.win, which are dumped from production). The test stack uses `mysql:8.0` to match. Line endings were normalized to LF after export.

To re-export, use the script (or DBeaver's *Dump database* with the same options: no data, routines, events, triggers, remove DEFINER, single transaction):

```bash
MYSQL_PWD=... scripts/export-schema.sh <prod-host> <port> <user> <schema> database/schema/<name>-schema.sql
```

The exporting user needs privileges to see routines, events and triggers. Without them, those objects are silently left out. The `admin` user in the docker images lacks them.

**Drift check:** until Laravel migrations are the only way the schema changes, re-export and `git diff database/schema`.

### Production vs. the `tsitu/mhct-db-docker` images (compared 2026-11-03)

- **Tables only in production:** `rh_hint_submissions` (used by `public/rh_intake.php` since PR #284), plus the newer event filter variants `attractions_hlwn_26`, `attractions_ronza_26`, `drops_hlwn_26`, `drops_ronza_26`.
- **Table only in the images:** `stats_temp`.
- **Database default charsets:** production `mhmapspotter` is `utf16` and `mhconverter` is `utf8mb3`. The images use `utf8mb4_0900_ai_ci`. Table and column charsets match.
- **Procedure and event bodies:** identical.
- **Consequence:** the images are out of date for anything touching RH hint confirmation, so local dev against them breaks `rh_intake.php`. The test stack loads the production baseline instead.

## 2. Unique keys relevant to later phases

These come from the production export.

| Table | Keys |
|---|---|
| `hunts` | PK `id`; **UNIQUE `new_id_entry_id_timestamp (user_id, entry_id, timestamp)`** |
| `users` | PK `id`; UNIQUE `digest2022` |
| `rejections` | PK `(post_location_id, pre_location_id, extension_version)` (this is what `ON DUPLICATE KEY UPDATE count=count+1` hits) |
| `rh_hints` | **no keys at all**, so `INSERT … ON DUPLICATE KEY UPDATE` in `rh_intake.php` never deduplicates |
| `rh_tracker` | PK `date` |
| `loot` | PK `id`; UNIQUE `name`; UNIQUE `old_id` (auto-increment) |
| `hunt_loot` | PK `(hunt_id, loot_id)`, so two loot entries with the same id in one hunt make the hunt transaction fail |
| `hunt_stage` | UNIQUE `(hunt_id, stage_id)` |
| `hunt_details` | PK `(hunt_id, detail_type_id)` |
| `hunt_aura` | UNIQUE `(hunt_id, aura_id)` |
| `stages`, `detail_types`, `detail_values`, `mice` (hunts) | UNIQUE `name` |
| `auras` | non-unique KEY `code_name` |
| `traps` | PK `id` only |
| `map_records` (maps) | PK `map_id` |
| `map_mice` (maps) | PK `(map_id, mouse_id)` |
| `mice` (maps) | UNIQUE `name` |
| `entries` (converter) | PK `entry_id` |
| `convertible_item` (converter) | no unique key, which is consistent with "no dedupe" |

**Open question 5 (`hunts (user_id, entry_id, timestamp)`):** the key **exists in production**. A concurrent duplicate that gets past the SELECT check fails on insert. `hunt-intake.php` catches that error, rolls back, logs `Failed transaction`, then still notifies the giveaway and returns masked success.

## 3. Server topology

`public/searchByItem.php` queries `mhmapspotter.*` and `mhconverter.*`, and `hunt-intake.php` queries `mhhunthelper.*`, all over the hunts connection. In production at least the hunts connection must therefore see all three schemas. Whether the map and converter connections point at the same server is **Unknown**; a maintainer with access to the production `config.php` can answer it. The test stack puts all three schemas on one server.

## 4. Where the aggregate tables come from

They are generated **inside MySQL**, by stored procedures that MySQL events run. This is confirmed in production.

| Schema | Event | Schedule | Does |
|---|---|---|---|
| `mhhunthelper` | `5 Aggregate` | every 1 h | aggregation procedures (`aggregate`, `update_attractions`, `update_drops`, …) |
| `mhhunthelper` | `30 update mhmh` | every 1 h, **DISABLED** | — |
| `mhhunthelper` | `35 update stats` | every 1 h | `update_stats` and related |
| `mhhunthelper` | `40 aggregate hunt_details` | every 12 h | `hd_*` procedures (`hd_bwrift`, `hd_fort_rox`, `hd_event_*`, `hd_lucky_catch`) |
| `mhmapspotter` | `45 update map_mice_aggr` | every 1 h | rebuilds `map_mice_aggr` |
| `mhconverter` | `50 update mhc convertibles_aggr` | every 1 h | `aggregate_convertibles` |

The full bodies are in the schema files.

Consequences:
- **Ownership:** moving to Laravel migrations means also deciding whether these procedures and events become migrations (raw `DB::unprepared`) or move to the Laravel scheduler. Decide in the Phase 1 brainstorm. Until then they are part of the baseline and are not touched.
- **The test stack runs MySQL with `--event-scheduler=OFF`**, so aggregations never change fixture data mid-run.

## 5. Hosting

| Question | Answer |
|---|---|
| PHP version and extensions | **Unknown**. Local and the test stack run PHP 8.5 (serversideup). |
| `composer install` / `php artisan` / cron available | **Unknown**. The `HTID` line in `public/.htaccess` suggests managed Apache hosting. |
| `.htaccess` `php_value display_errors 1` in effect | **Unknown**. It only takes effect under mod_php. If it is in effect, PHP warnings (for example an undefined `HTTP_ORIGIN` in `check-cors.php`) are printed into response bodies in production. **The test stack runs with `display_errors=Off`**, so the contract tests assume warnings are *not* in the body. |

Whoever administers production can answer all three.

## 6. Open questions from the migration plan

1. **Hosting:** see section 5.
2. **External readers of `tracker.json`, `rejections.json`, `errors.json`, `searchByItem.php`:** **Unknown.** `searchByItem.php` is known to be used by markethunt and tsitu's tools. Readers of the JSON files can be found from the production access logs.
3. **Does the extension depend on empty-body or masked responses?** Partly answered from the extension source (`api.service.ts`, `submission.service.ts` at `5659d42`). It parses every response as `{status, message}` and shows it as a flash message; an empty body fails the parse and shows nothing; a non-200/204 status is logged as an error. So today users always see "Thanks for the hunt info!" or nothing. Unmasking real statuses would start showing users error and warning flashes, which is a UX decision to make alongside an extension release. Whether any *other* client depends on the masking is **Unknown**.
4. **Production `check-ban.php`:** **Unknown.** It's gitignored. The test stack uses `check-ban.php.example`, which defines a no-op `recordOffenders()` and bans nobody, so no ban behaviour is characterized.
5. **Unique keys:** answered, see section 2. `hunts (user_id, entry_id, timestamp)` is UNIQUE in production.
6. **Does the giveaway service handle duplicate notifications?** **Unknown.** Its operator can answer.
