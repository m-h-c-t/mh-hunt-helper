# Phase 0 Safety Net Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a canonical schema baseline, a reproducible Docker test stack, black-box contract tests for every legacy endpoint, CI, and then a php-cs-fixer pass, all without changing behaviour under `public/`.

**Architecture:** `compose.test.yml` builds an app image with the repo baked in (so a test run never touches dev data), a single MySQL 8 instance holding the three schemas, Redis sharing the app's network namespace, a giveaway stub, and a Pest runner. A shared `state` volume carries the legacy JSON files, the PHP error log and the giveaway log, so tests can reset and inspect them. Intake tests use explicit assertions. Read-only endpoints use snapshots.

**Tech Stack:** PHP 8.5 (serversideup/php), MySQL 8.4, Redis 7, Pest 4, Guzzle 7, spatie/pest-plugin-snapshots 2, php-cs-fixer 3, GitHub Actions.

**Spec:** `docs/superpowers/specs/2026-11-02-phase0-safety-net-design.md` (and the parent plan `docs/migration-claude.md`)

## Global Constraints

- **Never modify** any file under `public/`, or `cleanup-redis.php`, `reset_tracker.php` or `insert_gold_values.php`, except in Task 13 (cs-fixer). If a test seems to need a code hook, stop and raise it.
- **These are characterization tests.** They assert what `HEAD` does today, bugs included. If a test fails against unmodified legacy code, the test's expectation is wrong. Re-read the legacy code, fix the expectation, and add a `// characterizes: <bug>` comment if the behaviour is a bug.
- **Prove each test can fail.** Before committing a test file, temporarily change one expected value in each test, confirm Pest reports a failure, then revert the change.
- **Schema names** in the test stack are exactly `mhhunthelper`, `mhmapspotter` and `mhconverter`. Legacy SQL refers to them by those names.
- **Baseline files** (canonical, from the spec): `database/schema/hunts-schema.sql`, `database/schema/maps-schema.sql`, `database/schema/convertibles-schema.sql`.
- **Masked success body:** `{"status":"success","message":"Thanks for the hunt info!"}` with `Content-Type: application/json`. Every `sendResponse` call returns this, whatever status it was given.
- **Silent exit body:** `""` (the empty string, from `die()`).
- **Whitelisted intake origin:** `https://www.mousehuntgame.com`.
- **Timing at `HEAD`:**
  - A normal hunt passes when `abs(age) <= 30`.
  - A linked hunt (`hunt_details[hunt_type]=linked`) passes when `-30 <= age <= 600`.
  - The 899-second gap applies only when the previous hunt's `charm_id` is non-empty and not 2584.
  - A UUID is valid for 20 seconds.
- **Boundary offsets** stay at least 3 seconds away from each limit. Use 27/33 around 30, 597/603 around 600, and 896/902 around 899.
- **New catalog IDs** that tests create must be `>= 900000`, so the per-test cleanup (delete `id > baseline max`) removes them.
- **Booleans in payloads** are the strings `"true"`/`"false"`, never PHP `true`/`false`, which `http_build_query` would encode as `1`/`0`.
- **One commit per task.** Tasks map to the spec's PRs: Task 1 → PR 1; Task 2 → PR 2; Tasks 3–4 → PR 3; Tasks 5–9 → PR 4; Tasks 10–11 → PR 5; Task 12 → PR 6; Task 13 → PR 7.

## Review Focus

1. **Missing `Origin` header on intake.** `check-cors.php` reads `$_SERVER['HTTP_ORIGIN']` without checking that it's set. The body must still be exactly `""`, and no PHP warning may appear in it. That depends on `display_errors`, which the stack sets to `Off`. Production's `.htaccess` sets `php_value display_errors 1`, so this goes in `schema-notes.md` as a known difference. Covered in Task 5.
2. **Requesting include files directly.** `GET /hunt-intake.php` and `/send_response.php` must return 404 with an empty body. `GET /config.php` and `/db-connect.php` must return an empty body and no secrets. Phase 6 deletes the guard these rely on. Covered in Task 5.
3. **Reusing a UUID.** A second intake POST with an already-consumed `uuid` exits silently and writes no hunt. Covered in Task 5.
4. **Catalog rows outlive a rejected hunt.** A duplicate hunt with a new trap `id=900001` still inserts the `traps` row, because catalog writes happen before the duplicate check. Phase 5 needs this baseline. Covered in Task 7.
5. **Rejection file cap.** With 250 entries already in `rejections.json`, one more submission leaves 250 entries with the oldest timestamp dropped. Covered in Task 8.

---

## File Map

```text
database/schema/{hunts,maps,convertibles}-schema.sql   # Task 1, canonical baseline
scripts/export-schema.sh                               # Task 1
docs/schema-notes.md                                   # Task 1 (updated in Tasks 3, 5)
tests/fixtures/extract-catalog.sh                      # Task 2
tests/fixtures/catalog/{mhhunthelper,mhmapspotter,mhconverter}.sql   # Task 2 output
tests/fixtures/seed/{mhhunthelper,mhmapspotter,mhconverter}.sql      # Task 2
tests/fixtures/payloads/*.json + README.md             # Task 4
tests/stack/app.dockerfile                             # Task 3
tests/stack/{config.php,versions.txt,check-ban.php,countdown-settings.php,php.ini}  # Task 3
tests/stack/mysql-init/00-load.sh                      # Task 3
tests/stack/giveaway-stub/index.php                    # Task 3
compose.test.yml                                       # Task 3
tests/Pest.php                                         # Task 3
tests/Support/{Http,Db,State}.php                      # Task 3
tests/Support/{Payload,Intake}.php                     # Task 4
tests/SmokeTest.php                                    # Task 3
tests/Intake/*.php                                     # Tasks 5–9
tests/ReadOnly/*.php, tests/Support/Snapshot.php       # Tasks 10–11
.github/workflows/ci.yml                               # Task 12
.php-cs-fixer.dist.php                                 # Task 13
composer.json                                          # Tasks 3, 13
```

---

### Task 1: Schema baseline and notes

**Human in the loop:** running the export against production needs a maintainer with access. If access isn't available yet, generate the files from the local `tsitu/mhct-db-docker` containers using the same script. Put `-- NON-CANONICAL: exported from tsitu/mhct-db-docker images on <date>` on line 1 of each file, and record in `schema-notes.md` that a production re-export is pending. Later tasks are not blocked.

**Files:**
- Create: `scripts/export-schema.sh`, `database/schema/hunts-schema.sql`, `database/schema/maps-schema.sql`, `database/schema/convertibles-schema.sql`, `docs/schema-notes.md`

**Interfaces:**
- Produces: the three schema files. Each one starts with `CREATE DATABASE IF NOT EXISTS <name>; USE <name>;` for `mhhunthelper`, `mhmapspotter` and `mhconverter` respectively, so the MySQL init in Task 3 can load them in order.

- [ ] **Step 1: Write `scripts/export-schema.sh`**

  - Usage: `scripts/export-schema.sh <host> <port> <user> <schema> <out-file>`. It prompts for the password through `MYSQL_PWD` or `-p`, and never takes it as an argument.
  - Runs `mysqldump --no-data --routines --triggers --events --skip-comments --set-gtid-purged=OFF --databases <schema>`, either through `docker run --rm mysql:8.4` or a local `mysqldump`.
  - Pipes the output through `sed` to:
    - strip ` AUTO_INCREMENT=[0-9]*`
    - strip `DEFINER=[^ ]*` (as in `/*!50017 DEFINER=... */`)
    - strip `/*!50013 DEFINER=... SQL SECURITY DEFINER */`

  `--databases` emits the `CREATE DATABASE`/`USE` header.

- [ ] **Step 2: Verify the script is deterministic**

  Run it twice against the same server and `diff` the outputs. Expected: no differences.

- [ ] **Step 3: Produce the three files**

  Production when access is available, otherwise the local images with the NON-CANONICAL marker. Then check:

  `grep -c "CREATE TABLE" database/schema/*.sql`

  Each count must be non-zero, and `hunts-schema.sql` must contain `CREATE TABLE \`hunts\``.

- [ ] **Step 4: Write `docs/schema-notes.md`**

  It needs these headed sections, each answered or marked **Unknown**, with who could answer it:

  1. Provenance: production or images, date, server version.
  2. Unique keys relevant to later phases. List every UNIQUE/PRIMARY key on `hunts`, `users`, `rejections`, `rh_hints`, `rh_tracker`, `loot`, `map_records`, `map_mice`, `entries`, `convertible_item`. State explicitly whether `hunts (user_id, entry_id, timestamp)` exists.
  3. Server topology: whether the three schemas share one MySQL server in production. Evidence: `searchByItem.php` queries `mhmapspotter.*` and `mhconverter.*` on the hunts connection.
  4. What generates `attractions*`, `drops*` and `aggr_*`, and whether those tables should be owned by this repo's migrations.
  5. Hosting: PHP version and extensions, whether `composer`/`artisan`/cron are available, and whether `.htaccess` `php_value display_errors 1` is in effect.
  6. The plan's open questions 2, 3, 4 and 6, copied with answers or **Unknown**.

- [ ] **Step 5: Commit**

  ```bash
  git add scripts/export-schema.sh database/schema docs/schema-notes.md
  git commit -m "chore: add canonical schema baseline export and schema notes"
  ```

---

### Task 2: Catalog extract and synthetic seeds

**Files:**
- Create: `tests/fixtures/extract-catalog.sh`, `tests/fixtures/catalog/{mhhunthelper,mhmapspotter,mhconverter}.sql`, `tests/fixtures/seed/{mhhunthelper,mhmapspotter,mhconverter}.sql`, `tests/fixtures/README.md`

**Interfaces:**
- Consumes: schema files (Task 1).
- Produces:
  - Catalog SQL: plain `INSERT` statements, with no DDL.
  - Seed SQL with these fixed rows, which later tasks rely on:
    - `mhhunthelper.users`: `(1,'hash-alice')`, `(2,'hash-bob')`, `(3,'hash-carol')` in column `digest2022`
    - `mhhunthelper.rh_hints`: one confirmed hint `'seeded hint text'` → the location named `Gnawnian Express Station`
    - `mhmapspotter.map_records` and `map_mice`: map `map_id=1000` already recorded by user 1
  - `tests/fixtures/README.md` lists every seeded row, plus the catalog IDs chosen for payloads (Task 4).

- [ ] **Step 1: Write `tests/fixtures/extract-catalog.sh`**

  1. Download the nightly dumps for all three databases from `https://backups.mhct.win/nightly/`. The hunt dump is `hunthelper_nightly.sql.gz`; check the index for the map spotter and converter file names and put all three URLs in variables at the top of the script.
  2. Load each dump into a throwaway `mysql:8.4` container.
  3. `mysqldump --no-create-info --skip-extended-insert --skip-comments` these tables:
     - **Full tables:**
       - `mhhunthelper`: `locations`, `traps`, `bases`, `charms`, `cheese`, `mice`, `stages`, `loot`, `detail_types`, `detail_values`, `auras`, `filters`
       - `mhmapspotter`: `maps`, `mice`
       - `mhconverter`: `convertibles`, `items`
     - **Filtered** with `--where`:
       - `mhhunthelper.attractions` and `drops`, plus each time-filter variant listed in `filters.code_name`, limited to the `MOUSE_IDS`/`LOOT_IDS` lists at the top of the script
       - `mhmapspotter.map_mice_aggr` for `MAP_IDS`
       - the converter aggregate tables used by `searchByItem.php` (`getConvertibleQuery` and `getItemConvertiblesQuery`) for `CONVERTIBLE_IDS`

     Choose 3 IDs per list and document them in the README.

  If a listed table doesn't exist in the dump, the script must fail loudly.

- [ ] **Step 2: Run it and check the output**

  Run: `bash tests/fixtures/extract-catalog.sh`

  Expected: the three catalog files exist, each under 15 MB. `grep -c "INSERT INTO \`mice\`" tests/fixtures/catalog/mhhunthelper.sql` must be greater than 1000.

- [ ] **Step 3: Write the seed SQL files** with the rows listed under Interfaces. Use explicit IDs and a comment on each row explaining why it exists.

- [ ] **Step 4: Commit**

  ```bash
  git add tests/fixtures
  git commit -m "test: add catalog extract and synthetic seed fixtures"
  ```

---

### Task 3: Test stack, support classes and smoke test

**Files:**
- Create:
  - `compose.test.yml`
  - `tests/stack/app.dockerfile`
  - `tests/stack/config.php`, `versions.txt`, `check-ban.php`, `countdown-settings.php`, `php.ini`
  - `tests/stack/mysql-init/00-load.sh`
  - `tests/stack/giveaway-stub/index.php`
  - `tests/Pest.php`
  - `tests/Support/Http.php`, `Db.php`, `State.php`
  - `tests/SmokeTest.php`
  - `phpunit.xml`
- Modify: `composer.json` (require-dev and PSR-4 `autoload-dev` `"Tests\\": "tests/"`), `.gitignore` (add `/.phpunit.cache`), `docs/schema-notes.md` (record that the stack runs with `display_errors=Off`)

**Interfaces:**
- Produces:
  - `Tests\Support\Http`:
    - `const ORIGIN = 'https://www.mousehuntgame.com'`
    - `static post(string $path, array $form = [], array $headers = ['Origin' => self::ORIGIN]): Psr\Http\Message\ResponseInterface`
    - `static get(string $path, array $query = [], array $headers = ['Origin' => self::ORIGIN]): ResponseInterface`
    - `static options(string $path, array $headers = ['Origin' => self::ORIGIN]): ResponseInterface`

    The base URI is `http://app:8080`. Forms are sent with `http_build_query`. There are no redirects, and `http_errors` is false.
  - `Tests\Support\Db`:
    - `static pdo(string $schema): PDO` (root on `mysql:3306`, `ERRMODE_EXCEPTION`)
    - `static rows(string $schema, string $sql, array $params = []): array` (assoc rows)
    - `static count(string $schema, string $table, array $where = []): int` (equality `AND`)
    - `static insert(string $schema, string $table, array $row): int` (returns `lastInsertId`)
  - `Tests\Support\State`:
    - `static reset(): void`
    - `static writeJson(string $name, array|object $data): void` and `static readJson(string $name): ?array`, where `$name` is one of `tracker`, `rejections`, `errors`. `readJson` returns `null` when the file is missing.
    - `static giveawayRequests(): array` (a list of parsed query arrays)
    - `static errorLog(): string` (the PHP error log since the last reset)
    - `static redis(): Predis\Client` (connects to `app:6379`)
  - `tests/Pest.php` defines `const MASKED_SUCCESS = '{"status":"success","message":"Thanks for the hunt info!"}';` and runs `State::reset()` before each test in `Intake` and `ReadOnly`.

- [ ] **Step 1: Write the failing smoke test `tests/SmokeTest.php`**

  ```php
  it('serves the home page', function () {
      expect(Http::get('/index.php', [], [])->getStatusCode())->toBe(200);
  });
  it('can reach all three schemas', function () {
      expect(Db::count('mhhunthelper', 'users'))->toBe(3)
          ->and(Db::count('mhmapspotter', 'map_records', ['map_id' => 1000]))->toBe(1)
          ->and(Db::count('mhconverter', 'items'))->toBeGreaterThan(0);
  });
  it('reset restores seeds and clears state', function () {
      Db::insert('mhhunthelper', 'users', ['digest2022' => 'hash-temp']);
      State::writeJson('tracker', ['rh' => ['location' => 'x', 'last_seen' => 1]]);
      State::redis()->set('k', '1');
      State::reset();
      expect(Db::count('mhhunthelper', 'users'))->toBe(3)
          ->and(State::readJson('tracker'))->toBeNull()
          ->and(State::redis()->get('k'))->toBeNull();
  });
  ```

- [ ] **Step 2: Run it to confirm it fails**

  Run: `docker compose -f compose.test.yml run --rm tests`

  Expected: an error, because there is no `compose.test.yml` yet.

- [ ] **Step 3: Build the stack**

  - **`tests/stack/app.dockerfile`:**
    - `FROM serversideup/php:8.5-fpm-nginx` and `install-php-extensions gd`, with no xdebug.
    - `COPY . /var/www/html`, then `COPY` the stack files over `public/config.php`, `public/versions.txt`, `public/check-ban.php` and `public/countdown-settings.php`.
    - `RUN composer install --no-dev`.
    - `RUN` symlinks `public/{tracker,rejections,errors}.json` → `/state/{name}.json`.
    - Copy `php.ini` into the PHP conf dir.

    The image's document root must be `public/`. Verify how the existing dev setup sets this in the serversideup image (the `NGINX_WEBROOT` env var) and set it the same way. Add a `.dockerignore` excluding `vendor`, `DB/data`, `.git` and `node_modules`.
  - **`php.ini`:** `display_errors=Off`, `log_errors=On`, `error_log=/state/php-error.log`, `date.timezone=UTC`.
  - **`config.php`:** the same variables as `public/config.php.example`, with these values:
    - hunt DB: `mysql`/`root`/`test`/`mhhunthelper`
    - `mms_*`: the same server, dbname `mhmapspotter`
    - `convertible_*`: the same server, dbname `mhconverter`
    - `$giveaway_url = 'http://giveaway-stub:8000/'`, `$giveaway_key = 'test-key'`, `$giveaway_start_time = 0`, `$giveaway_end_time = PHP_INT_MAX`
    - `$allowed_extension_versions` read from `versions.txt` exactly as in the example
  - **`versions.txt`:** the single line `9999`.
  - **`check-ban.php`:** a copy of `check-ban.php.example`, with a header comment saying the production contents are unknown (see `schema-notes.md`).
  - **`giveaway-stub/index.php`:** appends `json_encode($_GET)."\n"` to `/state/giveaway.log`. Run it with `php -S 0.0.0.0:8000`.
  - **`mysql-init/00-load.sh`:** for each of `hunts`/`maps`/`convertibles`, load `database/schema/<x>-schema.sql`, then load the catalog and seed files for its schema.
  - **`compose.test.yml`:**
    - `app`: build `tests/stack/app.dockerfile` with context `.`; volume `state:/state`; depends on `mysql` being healthy; healthcheck `curl -f http://localhost:8080/faq.php`.
    - `redis`: `redis:7-alpine`, `network_mode: service:app`.
    - `mysql`: `mysql:8.4`, `MYSQL_ROOT_PASSWORD=test`, init dir mounted, healthcheck `mysqladmin ping`.
    - `giveaway-stub`: `php:8.5-cli` running the stub; volume `state:/state`.
    - `tests`: `serversideup/php:8.5-cli`; repo bind-mounted at `/app`; volume `state:/state`; working dir `/app`; command `sh -c "composer install --no-interaction && vendor/bin/pest"`; depends on app, giveaway-stub and redis.
  - **`composer.json` require-dev:** `pestphp/pest:^4`, `guzzlehttp/guzzle:^7`, `spatie/pest-plugin-snapshots:^2`.
  - **The three support classes**, per Interfaces. `State::reset()`:
    1. Truncates, with `SET FOREIGN_KEY_CHECKS=0`, the mutable tables:
       - `mhhunthelper`: `hunts`, `hunt_stage`, `hunt_loot`, `hunt_pillages`, `hunt_details`, `hunt_aura`, `hd_claw_shot_city`, `users`, `rejections`, `rh_hint_submissions`, `rh_hints`, `rh_tracker`
       - `mhmapspotter`: `map_records`, `map_mice`
       - `mhconverter`: `entries`, `convertible_item`

       If a table name differs from these in the schema export, use the exported name and fix the list.
    2. Re-runs the seed files.
    3. Deletes catalog rows whose `id` is above the per-table max, recorded once per process in a static array. Catalog tables:
       - `mhhunthelper`: `locations`, `traps`, `bases`, `charms`, `cheese`, `mice`, `stages`, `loot`, `detail_types`, `detail_values`, `auras`
       - `mhmapspotter`: `maps`, `mice`
       - `mhconverter`: `convertibles`, `items`
    4. Runs `FLUSHDB` on Redis.
    5. Deletes `/state/{tracker,rejections,errors}.json`.
    6. Truncates `/state/giveaway.log` and `/state/php-error.log`.

- [ ] **Step 4: Run the smoke tests**

  Run: `docker compose -f compose.test.yml up --build --wait app mysql redis giveaway-stub && docker compose -f compose.test.yml run --rm tests`

  Expected: 3 passed.

- [ ] **Step 5: Commit**

  ```bash
  git add compose.test.yml .dockerignore tests/stack tests/Pest.php tests/Support tests/SmokeTest.php phpunit.xml composer.json composer.lock .gitignore docs/schema-notes.md
  git commit -m "test: add docker test stack, support helpers and smoke tests"
  ```

---

### Task 4: Payload fixtures and intake helpers

**Files:**
- Create: `tests/fixtures/payloads/{hunt,map,convertible,rejection,error,rh_hint}.json`, `tests/fixtures/payloads/README.md`, `tests/Support/Payload.php`, `tests/Support/Intake.php`, `tests/Intake/PayloadTest.php`

**Interfaces:**
- Consumes: `Http`, `State`, and the seed users from Task 2.
- Produces:
  - `Tests\Support\Payload`:
    - `static fixture(string $name): self`
    - `set(string $dotPath, mixed $value): self` (dot paths such as `hunt_details.hunt_type`)
    - `without(string $dotPath): self`
    - `at(int $offsetSeconds): self` (sets `entry_timestamp = time() + $offset`)
    - `forUser(string $hash): self`
    - `toArray(): array`
    - Every method except `fixture` returns a clone.
  - `Tests\Support\Intake`:
    - `static uuid(string $hash, int $timestamp): string` (calls `uuid.php` the way the extension does, with Origin, and returns the body)
    - `static post(string $path, Payload $p, bool $withUuid = true): ResponseInterface` (when `$withUuid`, fetches a UUID for the payload's `hunter_id_hash`/`entry_timestamp` and sets the `uuid` field first)

- [ ] **Step 1: Capture the payloads**

  Use the real extension (m-h-c-t/mh-helper-extension) against the dev stack at `HEAD` with no dev shortcuts, read from devtools. If that isn't possible, reconstruct them from the extension source.

  Normalize the captures:
  - `hunter_id_hash` → `hash-alice`
  - `extension_version` → `9999`
  - catalog IDs/names → rows that exist in the Task 2 catalog
  - `entry_timestamp` → `0` (tests set it with `at()`)

  `hunt.json` must have `location`/`trap`/`base`/`cheese`/`charm` as `{id,name}`, plus `mouse`, `caught`, `attracted`, `attraction_bonus`, `total_power`, `total_luck`, `shield`, `entry_id`, `stage` (a string), `loot` (one item), `hunt_details` and `auras`.

  The README records where each payload came from and the catalog IDs used.

- [ ] **Step 2: Write the failing test `tests/Intake/PayloadTest.php`**

  ```php
  it('builds payloads immutably with dot paths', function () {
      $base = Payload::fixture('hunt');
      $p = $base->set('hunt_details.hunt_type', 'linked')->without('charm')->at(-5);
      expect($p->toArray()['hunt_details']['hunt_type'])->toBe('linked')
          ->and($p->toArray())->not->toHaveKey('charm')
          ->and($base->toArray())->toHaveKey('charm')
          ->and($p->toArray()['entry_timestamp'])->toBeGreaterThanOrEqual(time() - 6);
  });
  it('issues a uuid for a valid request', function () {
      expect(Intake::uuid('hash-alice', time()))->toMatch('/^[0-9a-f-]{36}$/');
  });
  ```

- [ ] **Step 3: Run it to confirm it fails**

  Run: `docker compose -f compose.test.yml run --rm tests vendor/bin/pest tests/Intake/PayloadTest.php`

  Expected: FAIL with "Class Tests\Support\Payload not found".

- [ ] **Step 4: Implement `Payload` and `Intake`** per Interfaces.

- [ ] **Step 5: Run it to confirm it passes.** Same command as Step 3. Expected: 2 passed.

- [ ] **Step 6: Commit**

  ```bash
  git add tests/fixtures/payloads tests/Support/Payload.php tests/Support/Intake.php tests/Intake/PayloadTest.php
  git commit -m "test: add extension payload fixtures and intake helpers"
  ```

---

### Tasks 5–9: Intake contract tests (common step pattern)

Each of these tasks follows the same steps:

1. Write the listed tests.
2. Run `docker compose -f compose.test.yml run --rm tests vendor/bin/pest <file>`.
3. Characterize any failures (see Global Constraints).
4. Prove each test can fail.
5. Commit with `git commit -m "test: characterize <endpoint>"`.

In the tables, "silent" means `toBe('')` on the body, and "masked" means body `MASKED_SUCCESS`. Each row is one `it(...)`, and its name is the row's first column. Seed users come from Task 2.

### Task 5: UUID, CORS and direct-access contract

**Files:** Create `tests/Intake/UuidTest.php`, `tests/Intake/CorsTest.php`, `tests/Intake/DirectAccessTest.php`. Modify `docs/schema-notes.md` (Review Focus item 1).

| Test | Request | Assert |
|---|---|---|
| issues a uuid stored in redis with the current time | `GET /uuid.php?entry_timestamp=<now>&hunter_id_hash=hash-alice` | 200; body matches UUID v4; `State::redis()->get($body)` is within 2 s of `time()`; `Access-Control-Allow-Origin: https://www.mousehuntgame.com`; `Vary: Origin` |
| dies silently without entry_timestamp | uuid.php without `entry_timestamp` | silent; Redis `dbsize` 0 |
| dies silently without hunter_id_hash | uuid.php without `hunter_id_hash` | silent; Redis `dbsize` 0 |
| dies silently for a non-whitelisted origin | uuid.php with `Origin: https://evil.example` | silent; no ACAO header |
| dies silently with no origin header and leaks no warning | uuid.php, `headers: []` | body exactly `''` |
| answers preflight for the intake origin | `OPTIONS /intake.php` | `Access-Control-Allow-Methods: GET, POST, OPTIONS`; `Access-Control-Allow-Headers: X-Requested-With, Content-Type, Accept`; `Access-Control-Max-Age: 86400`; silent |
| answers preflight on rh_intake standalone | `OPTIONS /rh_intake.php` | same headers as above; silent (not 404) |
| rejects a consumed uuid | post `hunt` with a UUID, then post the same payload again with the **same** `uuid` and a new `entry_id` | second: silent; `Db::count(hunts)` 1 |
| rejects a uuid older than 20 seconds | `State::redis()->set($u, time() - 25)`; post with that `uuid` | silent; no hunt |
| returns 404 for include files requested directly | dataset `hunt-intake.php`, `send_response.php`, `check-time.php`, `check-15mins.php`, `temp-fixes.php`, `giveaway-intake.php` | status 404; silent |
| serves config and db-connect directly without output | dataset `config.php`, `db-connect.php` | body `''` (status as observed) |

### Task 6: `intake.php` checks pipeline

**Files:** Create `tests/Intake/IntakeChecksTest.php`.

Order at `HEAD`: Ban → CORS → Version → UUID → User → Time → RH short-circuit → 15-minute rule → temp fixes → hunt write → giveaway. Post `Payload::fixture('hunt')->at(0)` through `Intake::post('/intake.php', …)` unless a row says otherwise.

| Test | Variation | Assert |
|---|---|---|
| stores a valid hunt and returns masked success | none | masked; `Content-Type` `application/json`; 1 `hunts` row for user 1 with the payload's `entry_id` |
| dies silently on a bad origin | `Origin: https://evil.example` | silent; 0 hunts |
| masks a bad extension version | `extension_version=1` | masked; 0 hunts; error log contains `Bad version: 1` |
| dies silently without a uuid | `withUuid: false` | silent; 0 hunts |
| creates an unknown user before the time check rejects | `forUser('hash-new')`, `at(-300)` | masked; `users` row `hash-new` exists; 0 hunts |
| dies silently on a missing timestamp before the time check runs | `withUuid: false`; `set('uuid', Intake::uuid('hash-alice', time()))`; `set('entry_timestamp','')` | silent: `uuid.php` dies on an empty `entry_timestamp` before `check-time.php` is reached; 0 hunts |
| accepts a normal hunt 27 s old / 27 s ahead | dataset `at(-27)`, `at(27)` | 1 hunt |
| rejects a normal hunt 33 s old / 33 s ahead | dataset `at(-33)`, `at(33)` | masked; 0 hunts; log `Time didn't match` |
| accepts a linked hunt 597 s old | `set('hunt_details.hunt_type','linked')->at(-597)` | 1 hunt |
| rejects a linked hunt 603 s old / 33 s ahead | linked, dataset `at(-603)`, `at(33)` | masked; 0 hunts; log `(linked)` |
| rejects a hunt 896 s after a charmed hunt | insert a prior hunt for user 1 at `time()-896` with `charm_id` 1 | masked; 1 hunt total; log `faster than 15 minutes` |
| accepts a hunt 902 s after a charmed hunt | prior at `time()-902` | 2 hunts |
| skips the 15-minute rule when the previous hunt had no charm | prior at `time()-60`, `charm_id` NULL | 2 hunts (`// characterizes: charmless bypass`) |
| skips the 15-minute rule after rewind charm 2584 | prior at `time()-60`, `charm_id` 2584 | 2 hunts |
| records RH environment instead of a hunt | `set('rh_environment','Twisted Garden')` | masked; 0 hunts; `rh_tracker` row for `gmdate('Y-m-d')` with the `Living/Twisted Garden` location id; `readJson('tracker')['rh']['location']` is `Living/Twisted Garden` |
| drops Frostwing Commander at location 39 | `mouse='Frostwing Commander'`, `location.id=39` | masked; 0 hunts |
| drops prize-mouse hunts | `mouse='Lucky me, a prize mouse wandered by!'` | masked; 0 hunts |
| rewrites zokor stage names at location 51 | `location.id=51`, `stage='Garden'` | 1 hunt whose `hunt_stage` → `stages.name='Farming 0+'` |

Prior hunts are inserted with `Db::insert` including every NOT NULL column from the schema. Write a local helper `priorHunt(int $userId, int $ts, ?int $charmId)` in the test file.

### Task 7: `intake.php` hunt write and giveaway

**Files:** Create `tests/Intake/HuntWriteTest.php`.

| Test | Variation | Assert |
|---|---|---|
| writes stage, loot, details and aura child rows | fixture as is | one row each in `hunt_stage`, `hunt_loot`, `hunt_details` (per unprocessed detail key), `hunt_aura` for the new `hunt_id` |
| accepts stage and auras as arrays | `stage=['A','B']`, `auras=['x','y']` | 2 `hunt_stage`, 2 `hunt_aura` rows |
| stores shield "false" as 0 and "true" as 1 | dataset | `hunts.shield` |
| stores is_lucky_catch case-insensitively | dataset `'True'`→1, `'false'`→0; key absent → 0 | `hunts.is_lucky_catch`; no `hunt_details` row for `is_lucky_catch` |
| stores no charm_id when charm is absent | `without('charm')` | `hunts.charm_id` IS NULL |
| stores no mouse_id on a miss | `without('mouse')`, `caught=0` | `hunts.mouse_id` NULL; `caught` 0 |
| masks each missing required field | dataset: `location.name`, `trap.name`, `base.name`, `entry_id`, `location.id`, `trap.id`, `base.id`, `attraction_bonus`, `total_luck`, `total_power`, `attracted`, `caught` | masked; 0 hunts. For `caught`, the log says `Location name is missing` (`// characterizes`) |
| accepts zero for numeric fields but not absence | `attraction_bonus=0`, `total_luck=0` | 1 hunt |
| dies silently when cheese is missing but writes catalog rows first | `without('cheese')`, `trap.id=900001`, `trap.name='Test Trap'` | silent; 0 hunts; `traps` row 900001 exists |
| dies silently on a duplicate hunt but keeps new catalog rows | post fixture; post again with a new UUID, the same `entry_id`/`entry_timestamp`, and `trap.id=900002` | second: silent; 1 hunt; `traps` row 900002 exists (Review Focus 4); log `Hunt already existed` |
| skips loot with amount below 1 | loot `amount=0` | 0 `hunt_loot` rows |
| creates unknown detail types and values | `hunt_details.zz_new_detail='zz_value'` | rows in `detail_types`/`detail_values`/`hunt_details` |
| does not store hunt_count of 1 as a detail | `hunt_details.hunt_count=1` | no `detail_types` row named `hunt_count` linked to the hunt |
| writes pillage rows from hunt details | `pillage_type='gold'`, `pillage_amount=50` | `hunt_pillages` row `('g',50)`; no `hunt_details` rows for those keys |
| writes Claw Shot City details and treats "false" as at_boss | `location.id=43`, `at_boss='false'`, `poster_type='Rare Bounty'` | `hd_claw_shot_city` `(at_boss=1, poster_type='Bounty', is_rare_poster=1)` (`// characterizes: string "false" is truthy`) |
| notifies the giveaway with the numeric user id | fixture | exactly 1 request: `user='1'`, `ts=<entry_timestamp>`, `mykey='test-key'` |
| returns success and notifies the giveaway even when the hunt transaction fails | choose a payload that throws inside the transaction (see note) | masked; 0 hunts; log `Failed transaction`; 1 giveaway request (`// characterizes: Phase 5 fixes`) |

**Note on the failing transaction:** use the schema export to find a child-table insert that MySQL strict mode rejects. Candidates:
- a `hunt_details` value longer than the `detail_values.name` column
- a loot item with `name` empty when `loot.name` is NOT NULL.

Record which one you used in a comment. If none is possible without code changes, mark the test `->todo()` and add it to `schema-notes.md` as a known gap.

### Task 8: Map, convertible, rejection and error intake

**Files:** Create `tests/Intake/MapIntakeTest.php`, `ConvertibleIntakeTest.php`, `RejectionIntakeTest.php`, `ErrorIntakeTest.php`.

Map and convertible posts use `withUuid: false` because those endpoints never check a UUID. Rejection and error posts use a UUID.

| File | Test | Variation | Assert |
|---|---|---|---|
| Map | records a new map with its mice | fixture `map` (`id=2000`) | masked; `map_records` row `map_id=2000,user_id=1`; `map_mice` count equals `count(mice)` |
| Map | creates unknown map types and mice | `name='Zz New Map'`, one unknown mouse | `maps`/`mice` rows created |
| Map | dies silently on an already-recorded map | `id=1000` (seeded) | silent; still 1 `map_records` row |
| Map | dies silently on each missing field | dataset `mice`, `id`, `name`; plus `id='abc'` | silent; 0 new rows |
| Map | drops old Arduous Chrome maps | `name='Arduous Chrome Map'`, mice includes `Dark Templar` | silent |
| Map | masks a bad version / dies on bad origin | dataset | masked / silent respectively |
| Convertible | records an entry, convertible and items | fixture `convertible` | masked; one `entries` row; `convertible_item` rows equal `count(items)` |
| Convertible | records duplicates twice | post the fixture twice | 2 `entries` rows (`// characterizes: no dedupe`) |
| Convertible | dies silently on each missing field | dataset `asset_package_hash`, `items`, `convertible.name`, `convertible.id`, `convertible.quantity`; plus `convertible.id='x'` | silent; 0 entries |
| Rejection | records in file and table | fixture `rejection` | masked; `readJson('rejections')[<ts>]` has keys `date`, `extension_version`, `mouse`, `pre`, `post`; `rejections` row `count=1` |
| Rejection | increments count on repeat | post twice with distinct timestamps (−5, 0) | `rejections.count` 2 |
| Rejection | keeps at most 250 entries | `writeJson('rejections', 250 entries keyed 1000..1249)` | 250 keys after; key `1000` gone; new ts present |
| Rejection | masks each missing field | dataset `pre`, `post` | masked; file unchanged |
| Error | records in file | fixture `error` | masked; `readJson('errors')[<ts>]['issues']` equals the decoded issues |
| Error | masks invalid JSON / oversized fields | dataset: `issues='{'`, `context='{'`, `issues` of 10001 chars | masked; file absent |
| Error | reinitializes a corrupt file | `/state/errors.json` = `not json` | 1 entry after |

### Task 9: Standalone `rh_intake.php`

**Files:** Create `tests/Intake/RhIntakeTest.php`.

Post `Payload::fixture('rh_hint')` (`hint`, `hunter_id_hash`, `entry_timestamp`) via `Intake::post('/rh_intake.php', …)`.

| Test | Variation | Assert |
|---|---|---|
| applies a known hint immediately | `hint='seeded hint text'` | masked; `rh_tracker` row for today → `Gnawnian Express Station`; tracker file updated |
| records but does not confirm with fewer than 5 hunters | 4 posts from `hash-rh1..4` | 4 `rh_hint_submissions`; 0 new `rh_hints` |
| confirms a hint on the 5th distinct hunter within 24 h | insert `rh_tracker` row for today → `Sand Crypts`; 5 posts from `hash-rh1..5` | `rh_hints` row → `Sand Crypts` location id; tracker file location `Sand Dunes/Crypts`. `rh_tracker` is then updated by `LIKE 'Sand Dunes/Crypts'`, which only matches if the catalog has a location with that alias name. Assert whichever row `HEAD` leaves, and comment which case applies. |
| does not count submissions older than 24 h | 4 submissions inserted at `time()-90000`, 1 live post | no `rh_hints` row |
| confirms but logs when no UTC-day location exists | 5 hunters, no `rh_tracker` row | no `rh_hints` row; log `no UTC-day location` |
| ignores older sightings in the tracker file | tracker file `last_seen=time()+100` | file unchanged |
| returns 404 when hint is missing | post without `hint` | status 404; silent |
| applies the three location aliases | dataset Living/Twisted, Sand Dunes/Crypts, Lost/Cursed, via intake `rh_environment` | tracker file location is the alias |

---

### Task 10: `searchByItem.php` and `filters.php` snapshots

**Files:** Create `tests/Support/Snapshot.php`, `tests/ReadOnly/SearchByItemTest.php`, `tests/ReadOnly/FiltersTest.php`.

**Interfaces:**
- Produces `Tests\Support\Snapshot::of(ResponseInterface $r, array $replace = []): string`. Its output is:
  - `"HTTP <status>\n"`
  - then the headers `Content-Type`, `Cache-Control`, `Access-Control-Allow-Origin`, `Vary`, in that fixed order, one `Name: value` line each if present
  - then a blank line and the body
  - with every `pattern => replacement` in `$replace` applied

  Tests call `expect(Snapshot::of($r))->toMatchSnapshot()`. Snapshots land in the plugin's default `__snapshots__` directory next to each test file.

- [ ] **Step 1: Write the tests.** Each uses a dataset:
  - **searchByItem:**
    - for each `item_type` in `mouse`, `loot`, `map`, `mousemaps`, `convertible`, `itemconvertibles`:
      - `item_id=all`
      - one ID from the Task 2 lists
      - an unknown ID `999999`
    - `mouse` with `timefilter` set to a valid code name, `all_time`, and an invalid `zz'; DROP`
    - `mouse` with `min_hunts=5`
    - missing `item_id`
    - an unknown `item_type`
    - `OPTIONS`
  - **filters:**
    - `GET /filters.php` with no Origin
    - with `Origin: https://markethunt.win`
    - with a non-whitelisted origin (body `''`)
    - `OPTIONS`
- [ ] **Step 2: First run creates the snapshots**

  Run: `docker compose -f compose.test.yml run --rm tests vendor/bin/pest tests/ReadOnly`

  Inspect every new snapshot file by eye. Each must contain real data, or the `[]`/empty body you expect. None may contain a PHP warning or a stack trace.
- [ ] **Step 3: Second run passes.** Same command. Expected: all pass, and `git status` shows no snapshot changes.
- [ ] **Step 4: Prove failure.** Edit one byte in one snapshot, confirm the test fails, then revert.
- [ ] **Step 5: Commit**

  ```bash
  git commit -m "test: snapshot searchByItem and filters"
  ```

### Task 11: HTML page snapshots and XSS probes

**Files:** Create `tests/ReadOnly/PagesTest.php`, `tests/ReadOnly/XssTest.php`.

- [ ] **Step 1: Write `PagesTest`** as a dataset of `[path, query]`, one row per page:
  - `index`, `attractions`, `loot`, `mapper`, `maphelper`, `scavhelper`, `rh-tracker`, `searchByUser`, `faq`, `contributors`, `converter`, `donations`, `reverse-converter`, `reverse-mapper`, `rejections`, `stats`, `tracker`, `countdown`, `searchByMouse`, `searchByDrop`
  - Pages that take a parameter get one row with a real catalog value: `attractions?mouse=`, `loot?item=`, `mapper?item=`, `converter?item=`, `searchByMouse?mice[]=`, `searchByDrop?items[]=`, `searchByUser?hunter_id_hash=hash-alice`.

  Seed `tracker.json` and `rejections.json` with fixed content before the pages that read them. Pass `$replace` only for values derived from the current time, and comment each one.
- [ ] **Step 2: Write `XssTest`**, also as snapshots:
  - `attractions.php?mouse=<script>alert(1)</script>`
  - `loot.php?item=<script>alert(1)</script>`
  - `searchByUser.php?hunter_id_hash=hash-alice` after inserting `mice` row `id=900010,name='<script>alert(2)</script>'` and a hunt for user 1 catching it
  - **Not a snapshot:** `searchByUser.php?hunter_id_hash=hash-unknown`, then assert that a `users` row `hash-unknown` now exists (`// characterizes: GET writes`)

  Each probe also asserts `->toContain('<script>alert(')`, so Phase 3 has an explicit line to flip.
- [ ] **Steps 3–5:** create the snapshots, re-run them, prove they can fail, and commit, as in Task 10. Commit message: `"test: snapshot HTML pages and characterize XSS"`.

---

### Task 12: GitHub Actions CI

**Files:** Create `.github/workflows/ci.yml`.

- [ ] **Step 1: Write the workflow.** It runs on `pull_request` and on `push` to `main`, with two jobs:
  - **`lint`:**
    - `shivammathur/setup-php@v2`, PHP `8.5`
    - `git ls-files '*.php' | xargs -n1 php -l`
  - **`contract`:**
    - `docker compose -f compose.test.yml up --build --wait app mysql redis giveaway-stub`
    - `docker compose -f compose.test.yml run --rm tests`
    - On `failure()`: `docker compose -f compose.test.yml cp app:/state ./state-dump`, plus `docker compose logs app > state-dump/app.log`, then `actions/upload-artifact@v4` with name `contract-state`
- [ ] **Step 2: Verify the steps locally.** Run the `lint` command locally. Expected: no `Errors parsing`. Push the branch and open a draft PR. Expected: both jobs pass.
- [ ] **Step 3: Prove CI fails.** Push a commit that breaks one assertion and confirm `contract` goes red and uploads the artifact. Then revert with a new commit.
- [ ] **Step 4: Commit**

  ```bash
  git commit -m "ci: add lint and contract test workflow"
  ```

### Task 13: php-cs-fixer pass

**Files:**
- Create: `.php-cs-fixer.dist.php`
- Modify: `composer.json` (require-dev `friendsofphp/php-cs-fixer:^3`), `.github/workflows/ci.yml` (add the `cs` job), `.gitignore` (add `/.php-cs-fixer.cache`), and every PHP file the fixer touches

- [ ] **Step 1: Write the config**
  - Rules: `@PER-CS`.
  - Finder: `public/`, `tests/` and the root `*.php` scripts, excluding `vendor` and `tests/**/__snapshots__`.
  - `setRiskyAllowed(false)`.
  - If the fixer refuses to run on PHP 8.5, set `PHP_CS_FIXER_IGNORE_ENV=1` in the composer script and the CI job.
- [ ] **Step 2: Run the fixer.** Run: `vendor/bin/php-cs-fixer fix`. Expected: a list of changed files.
- [ ] **Step 3: Run the full contract suite** with no test or snapshot edits allowed.

  Run: `docker compose -f compose.test.yml up --build --wait app mysql redis giveaway-stub && docker compose -f compose.test.yml run --rm tests`

  Expected: everything passes. If something fails:
  1. Revert the reformat with `git checkout -- public`.
  2. Find the rule responsible by bisecting the `@PER-CS` rules.
  3. Disable that rule in the config with a comment naming the failing test.
  4. Re-run from Step 2.
- [ ] **Step 4: Add the `cs` job** to CI: setup-php 8.5, `composer install`, then `vendor/bin/php-cs-fixer fix --dry-run --diff`.
- [ ] **Step 5: Commit the config and the reformat separately**

  ```bash
  git add .php-cs-fixer.dist.php composer.json composer.lock .gitignore .github/workflows/ci.yml
  git commit -m "chore: add php-cs-fixer config and CI check"
  git add -A public tests *.php
  git commit -m "style: apply php-cs-fixer (no behaviour change; contract suite unchanged)"
  ```

---

## Exit check (from the spec)

- `docker compose -f compose.test.yml up --build --wait … && … run --rm tests` passes from a fresh clone.
- Every endpoint in the plan's intake table, both read-only APIs and every page listed in Task 11 has a test file.
- `docs/schema-notes.md` has no empty sections. Each item is answered or marked **Unknown**.
- CI is green with the `lint`, `contract` and `cs` jobs.
