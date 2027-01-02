-- Synthetic, hand-written seed rows for the contract tests. Loaded after tests/fixtures/catalog.
-- Re-applied before every test by Tests\Support\State::reset(), so every statement must be idempotent
-- against freshly truncated tables. No real hunter data.
SET NAMES utf8mb4;
USE mhhunthelper;

-- Users. Readable hashes so test failures are easy to follow.
INSERT INTO users (id, digest2022) VALUES
  (1, 'hash-alice'),  -- default submitter in payload fixtures
  (2, 'hash-bob'),    -- a second hunter (e.g. different-user duplicate checks)
  (3, 'hash-carol');  -- spare hunter for tests that need a clean history

-- One already-confirmed Relic Hunter hint, so a standalone rh_intake.php post with this hint
-- skips the 5-hunter confirmation and records the sighting immediately.
INSERT INTO rh_hints (hint, location_id)
  SELECT 'seeded hint text', id FROM locations WHERE name = 'Gnawnian Express Station';
