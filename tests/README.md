# Contract tests

Black-box tests of the legacy endpoints (Phase 0 of `docs/migration-claude.md`). They send real extension payloads to the app running in Docker, then assert on response bytes, database rows, the legacy JSON files and the PHP error log.

## Run

```bash
docker compose -f compose.test.yml up --build --wait app mysql redis giveaway-stub
docker compose -f compose.test.yml run --rm tests            # composer install + full suite
docker compose -f compose.test.yml run --rm tests vendor/bin/pest tests/Intake/UuidTest.php   # one file
```

The app image has the repo **copied in**. After changing anything under `public/`, re-run `up --build`.

MySQL loads `database/schema`, `tests/fixtures/catalog` and `tests/fixtures/seed` only on first start. After changing any of them, reset with `docker compose -f compose.test.yml down -v`.

### Linux hosts

The `tests` container runs as `www-data` (uid 33) against the bind-mounted checkout, so it needs write access to it for `vendor/`, `.phpunit.cache` and snapshots. Docker Desktop (Windows/macOS) handles this. On Linux, CI uses:

```bash
chmod -R a+rwX .
```

## Snapshots

Read-only endpoints (`tests/ReadOnly`) compare against golden files in `tests/.pest/snapshots`, using Pest's built-in `toMatchSnapshot()`. A missing snapshot is **created** on a normal run and the test is reported as *incomplete*. CI runs strictly, so a missing snapshot fails there:

```bash
docker compose -f compose.test.yml run --rm tests vendor/bin/pest --fail-on-incomplete
```

To update snapshots deliberately, run `vendor/bin/pest --update-snapshots` (or delete the `.snap` files and run once), then review the diff. Pest normalizes line endings (`\r\n` and `\r` become `\n`) before comparing; everything else is compared byte for byte. `.gitattributes` keeps served files and snapshots LF anyway, so the golden files hold exactly what production serves.

## Conventions

- Tests characterize `HEAD`, bugs included (`// characterizes: …`). Change an expectation only together with the behaviour change it pins.
- `State::reset()` runs before every test: it truncates the mutable tables, reloads the seeds, deletes catalog rows above the baseline loaded into `fixture_meta`, flushes Redis and clears the JSON files and logs. Auto-increment ids keep growing, so never assert on generated ids.
- Catalog rows a test creates use ids `>= 90000000`. Don't send an existing loot id with a different name: intake's `ON DUPLICATE KEY UPDATE` would rename a baseline row, and reset doesn't restore it.
- Fixtures and payloads are documented in `tests/fixtures/README.md` and `tests/fixtures/payloads/README.md`.
