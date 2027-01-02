# Extension payload fixtures

Reconstructed from the extension source, [m-h-c-t/mh-helper-extension](https://github.com/m-h-c-t/mh-helper-extension) at commit `5659d42` (2026-10-22), not captured from a live browser. If you capture real traffic later, keep the normalizations below.

How the extension sends them (`src/scripts/services/submission.service.ts`, `api.service.ts`, `util/param.ts`):

- Every submission first POSTs `uuid.php` with `extension_version`, `hunter_id_hash` and `entry_timestamp`, then POSTs the endpoint with the payload, the same three fields, and `uuid`. **Every endpoint gets a uuid**, including map and convertible intake, which never check it. `Tests\Support\Intake::post()` does the same.
- Bodies are `application/x-www-form-urlencoded` via a jQuery `param()` clone:
  - booleans become the strings `"true"`/`"false"`
  - `null`/`undefined` become an empty string (so a missing charm is sent as `charm=`, not omitted)
  - scalar arrays are encoded as `auras[]=…`
  - arrays of objects are encoded as `loot[0][id]=…`
- Headers: `X-Requested-By: MHCT/<version>`, `Accept: application/json`. Origin is `https://www.mousehuntgame.com` (content script).
- The extension parses the response as `{status: error|warning|success, message}` and flashes it. An empty body fails that parse and shows nothing.

| File | Endpoint | Source in extension |
|---|---|---|
| `hunt.json` | `intake.php` | `intakeMessageSchema` (`types/mhct.ts`) |
| `rh_sighting.json` | `intake.php` | `submitRelicHunterSighting` (`main.ts`) |
| `rh_hint.json` | `rh_intake.php` | `submitRelicHunterHint` |
| `map.json` | `map_intake.php` | `treasureMap.ts`: `mice` keyed by HitGrab `unique_id` |
| `convertible.json` | `convertible_intake.php` | `submitConvertible`: `asset_package_hash` is `Date.now()` |
| `rejection.json` | `rejection_intake.php` | `createRejectionMessage`: `pre`/`post` = `{location, stage, mouse}` |
| `error.json` | `error_intake.php` | `submitZodError`: `issues`/`context` are JSON strings |

Normalizations: `hunter_id_hash` = `hash-alice` (seed user 1), `extension_version` = `9999` (`tests/stack/versions.txt`), `entry_timestamp` = `0` (tests set it with `Payload::at()`). Catalog ids and names are real rows from `tests/fixtures/catalog`:

- hunt: Meadow 18, Mouse Trebuchet 61, Aqua 17, Brie 80, Attraction charm 399, mouse Brown, stage Day, aura MiniEventFestiveAura, loot Brie Cheese 80. `has_hourglass` is the one hunt detail not handled specially, so the fixture writes exactly one `hunt_details` row.
- map: Elite Map; mice Brown/Dwarf/White; map id 2000 (map 1000 is seeded as already recorded).
- convertible: Sky Pirate Treasure Chest 3046 → Gold 431, Rift Cherries 1639.
