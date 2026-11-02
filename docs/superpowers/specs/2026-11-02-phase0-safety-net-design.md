# Phase 0: Safety net (design)

Part of [the Laravel migration plan](../../migration-claude.md). Phase 0 adds no framework code and changes no file under `public/`. It builds what every later phase depends on:

- a canonical schema baseline
- a reproducible test stack
- contract tests for every legacy endpoint
- CI.

## Goals and success criteria

- A fresh clone can run the full contract suite with one command, locally and in GitHub Actions.
- Every intake endpoint has explicit contract tests covering each `die()` and `sendResponse` exit and the input variations listed in the migration plan.
- Every read-only JSON endpoint and HTML page has snapshot tests.
- The production schema of all three databases is committed as the canonical baseline.
- Each open question in the migration plan is either answered in `docs/schema-notes.md` or recorded there as unknown.
- After the suite exists, a php-cs-fixer pass lands with the suite passing unchanged.

## Decisions

| Topic | Decision | Reason |
|---|---|---|
| Schema source | Export from **production** (`mysqldump --no-data --routines --triggers --events`) | Unique keys, triggers and views have to be the real ones. |
| Schema ownership | No source of truth exists today, so the export becomes the **canonical baseline** at `database/schema/<connection>-schema.sql`. Laravel migrations take over in Phase 1. | This is the format and path Laravel loads as a squashed migration baseline. |
| Fixture data | Catalog tables (locations, stages, traps, mice, items…) are extracted from the public nightly dump. Users, hunts, maps, convertibles and RH state are **hand-written synthetic seeds**. | Real names make reporting queries meaningful, and no hunter data needs sanitizing. |
| Assertion style | **Explicit assertions** for intake endpoints, **golden snapshots** for read-only JSON and HTML. | Intake behaviour will change on purpose later; read-only output must stay byte-identical through Phases 2–3. |
| Stack | A dedicated `compose.test.yml` with **one MySQL container holding all three schemas** | Legacy SQL references schemas across names (`mhmapspotter.`, `mhhunthelper.stages`). Split it if the production export shows separate servers. |
| cs-fixer ordering | **After** the contract tests | Reformatting inline-HTML PHP can change response bytes, so the suite has to prove the reformat is neutral. |
| Dev shortcuts (plan item 1) | No separate PR. Contract tests enforce it (for example, a missing `uuid` must be rejected). | A committed shortcut fails CI. |

## PR sequence

Each PR has one purpose (CONTRIBUTING rule 1). PRs 4 and 5 may be split per endpoint.

1. **Schema baseline**
   - `scripts/export-schema.sh`: re-runnable. It strips `AUTO_INCREMENT=` counters and `DEFINER=` clauses so diffs stay stable.
   - Output: `database/schema/hunts-schema.sql`, `database/schema/maps-schema.sql`, `database/schema/convertibles-schema.sql`.
   - `docs/schema-notes.md` covers:
     - Unique keys relevant to later phases, especially whether `hunts (user_id, entry_id, timestamp)` exists.
     - Whether the three schemas share a server in production.
     - What generates `attractions`, `drops` and `aggr_*`, and whether those tables will be owned by this repo's migrations or stay external.
     - Production PHP version and extensions, hosting model, and the other open questions from the plan, each answered or marked unknown.
   - Drift check: until migrations are the only way the schema changes, re-run the script against production and diff the result against the committed baseline.
2. **Fixtures**
   - `tests/fixtures/extract-catalog.sh` pulls the catalog tables from the nightly dump. Its output is committed as `tests/fixtures/catalog/*.sql`.
   - `tests/fixtures/seed/*.sql`: synthetic users with readable hashes (`hash-alice`, `hash-banned`…), recent hunts for the duplicate and 15-minute tests, RH hint rows, maps and convertibles. IDs are chosen deliberately and commented.
   - `tests/fixtures/payloads/*.json`: real extension payloads captured at `HEAD` for every intake endpoint.
3. **Test stack**: `compose.test.yml`, `tests/stack/`, Pest in `require-dev`, and one smoke test (`GET /index.php` → 200).
4. **Intake contract tests**: `tests/Intake/*`.
5. **Read-only contract tests**: `tests/ReadOnly/*`.
6. **CI**: `.github/workflows/ci.yml`.
7. **cs-fixer**: `.php-cs-fixer.dist.php`, the full reformat, and a CI `cs` job. The contract suite must pass with no test or snapshot changes.

## Test stack (`compose.test.yml`)

| Service | Details |
|---|---|
| `app` | Built from `tests/stack/app.dockerfile` (serversideup 8.5, no xdebug). The repo is **copied into the image**, not bind-mounted, so a test run never touches the developer's `public/*.json` or dev config. Test versions of `config.php`, `versions.txt`, `check-ban.php` and `countdown-settings.php` are copied over the gitignored paths. `public/{tracker,rejections,errors}.json` are symlinks into a shared `state` volume, which also holds the PHP error log and the giveaway log. |
| `redis` | `network_mode: service:app`. Legacy `new Predis\Client()` connects to `127.0.0.1:6379`, so Redis has to share the app's network namespace. |
| `mysql` | MySQL 8. An init script creates the three schemas from `database/schema/*.sql`, then loads `tests/fixtures/catalog` and `tests/fixtures/seed`. Healthcheck-gated. |
| `giveaway-stub` | PHP built-in server that appends each request (method, query, body) to a log file on a shared volume. The test `config.php` points `$giveaway_url` at it and sets a giveaway window that is always active. |
| `tests` | PHP CLI with Composer. Runs Pest. Reaches `http://app:8080`, `app:6379` (Redis) and `mysql:3306` by service name, and mounts the `state` volume to reset and inspect file state and logs. |

Local and CI both run: `docker compose -f compose.test.yml up --build --wait && docker compose -f compose.test.yml run --rm tests`.

## State isolation

A `beforeEach` in the shared test case resets state:

- **Mutable tables:** truncate `hunts` and every child table, `users`, `rejections`, and the map and convertible record tables, then reload `tests/fixtures/seed`.
- **Catalog tables:** the suite records `MAX(id)` per catalog table once at startup. Each test deletes rows above it, which removes any catalog rows intake auto-created.
- **Redis:** `FLUSHDB`.
- **JSON state:** delete `/state/{tracker,rejections,errors}.json` (the targets of the `public/` symlinks). Tests that need existing content write a seed version first.
- **Giveaway log and PHP error log:** truncate both. Tests can assert on logged messages, which is the only way to tell masked failure paths apart.

**Time:** containers share the host clock. Tests build timestamps as `time() + offset` and test boundaries a few seconds either side of each limit, never exactly on it:
- normal hunts: ±30 s
- linked hunts: −30 s / +600 s
- the 899 s hunt gap.

## Test layout

```text
tests/
  Pest.php
  Support/
    Http.php        # Guzzle client, form-encoded, no redirects, no exceptions on 4xx/5xx
    Db.php          # PDO per schema; rowExists / rowMissing / countRows helpers
    Payloads.php    # fluent builders over tests/fixtures/payloads (hunt()->linked()->noCharm())
    State.php       # reset logic above
  Intake/
    IntakeTest.php  MapIntakeTest.php  ConvertibleIntakeTest.php
    RejectionIntakeTest.php  ErrorIntakeTest.php  RhIntakeTest.php  UuidTest.php
  ReadOnly/
    SearchByItemTest.php  FiltersTest.php  PagesTest.php
  __snapshots__/
```

### Intake tests (explicit)

Each test is named after the exit it covers and asserts on:
- status code and the exact body (`""` included)
- CORS headers
- DB rows written or not written
- giveaway-stub requests
- JSON-file effects.

Each endpoint's checks run in the order shown in the migration plan's table, and each check gets at least one rejecting test. Required variations:

- string booleans (`"true"`/`"false"`), missing vs. zero values, no charm
- `stage`/`auras` sent as a string vs. an array
- unrecognized hunt details, the Claw Shot City location handler
- duplicate hunt
- the RH short-circuit (`rh_environment`)
- a failed hunt transaction still reaching the giveaway and returning success: a characterization of today's bug, used as the baseline for Phase 5.

Behaviour at `HEAD` that the tests pin down, and that the migration plan had wrong (the plan is updated alongside this spec):

- The linked-hunt window is **−30 s to +600 s**.
- The 899-second rule applies only when the previous hunt had a charm **and** that charm wasn't 2584. If the previous hunt had no charm, the rule is skipped.

### Read-only tests (snapshots)

Use `pest-plugin-snapshots`. Before comparing, normalize the `Date` header and any value derived from the request time. Everything else is compared byte for byte. Cover every `item_type` branch of `searchByItem.php`, `filters.php` (both as an entry point and through its include side effects), and a 200 snapshot for each HTML page.

XSS probes send a `<script>` payload in `attractions.php?mouse=` and `loot.php?item=`, and seed a user name in `searchByUser.php`. They snapshot today's unescaped output, so Phase 3 flips them to escaped output on purpose.

## CI (`.github/workflows/ci.yml`)

Runs on pull requests and pushes to `main`.

1. `lint`: `php -l` on every tracked `.php` file, PHP 8.5.
2. `contract`: compose up, run Pest. On failure, upload the app's PHP error log and nginx log as artifacts, since most legacy failure paths only log.
3. `cs` (added in PR 7): `php-cs-fixer fix --dry-run --diff`.

## Out of scope

- Any change to files under `public/`. If a behaviour can't be tested without a code hook, raise it as a separate decision.
- PHPStan, coverage thresholds.
- ORM design: models, relationships, cross-schema references. Those get their own Phase 1 brainstorm.
- Fixing any characterized bug.

## Risks

- **Production access is needed for PR 1.** Everything after PR 1 depends on it. If access is slow, the fixture loader can run temporarily against an export from the `tsitu/mhct-db-docker` images, clearly labelled non-canonical.
- **Gitignored production files** (`check-ban.php`, `versions.txt`, `config.php`) are replaced by test versions. Behaviour specific to the real `check-ban.php` stays unknown until someone with access documents it in `schema-notes.md`.
- **Real payload capture** needs a working extension against a local stack at `HEAD` with no dev shortcuts applied.
