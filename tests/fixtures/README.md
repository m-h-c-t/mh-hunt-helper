# Test fixtures

Load order (`tests/stack/mysql-init/`): `database/schema/*-schema.sql` → `catalog/<schema>.sql` → `seed/<schema>.sql`.

## `catalog/` (generated: do not edit by hand)

Public game data from <https://backups.mhct.win>, produced by `bash tests/fixtures/extract-catalog.sh`:

| Schema | Source dump | Full tables | Filtered tables |
|---|---|---|---|
| `mhhunthelper` | `nightly/hunthelper_nightly.sql.gz` | `locations traps bases charms cheese mice stages loot detail_types detail_values auras filters top_contributors stats missing_mice aggr_rh_locations` | `attractions*` (every time-filter variant) and `drops*` |
| `mhmapspotter` | `weekly/mapspotter_weekly.sql.gz` | `maps mice` | `map_mice_aggr` |
| `mhconverter` | `weekly/converter_weekly.sql.gz` | `convertibles items item_markethunt` | `aggr_convertible_item` |

No users, hunts or other hunter-linked rows are extracted.

Filter IDs (set at the top of the script). Tests use these for real data:

| List | IDs |
|---|---|
| `MOUSE_IDS` (attractions) | 214 Brown, 174 Frostwing Commander, 110 Sand Cavalry |
| `LOOT_IDS` (drops) | 80 Brie Cheese, 1639 Rift Cherries, 923 Ancient Relic |
| `MAP_IDS` (map_mice_aggr by map type) | 171 Elite Map |
| `MAP_MOUSE_IDS` (map_mice_aggr by mouse, mapspotter ids) | 61 Brown, 568 Sand Cavalry |
| `CONVERTIBLE_IDS` | 3046 Sky Pirate Treasure Chest, 2558 Gilded Birthday Scroll Case |
| `ITEM_IDS` (converter) | 1639 Rift Cherries |

Locations that the intake tests depend on: 39 Slushy Shoreline (Frostwing temp fix), 43 Claw Shot City (location handler), 51 Zokor (stage rewrite), plus `Gnawnian Express Station` and the RH alias names `Living/Twisted Garden`, `Sand Dunes/Crypts` and `Lost/Cursed City`.

Regenerating changes the snapshot tests' data, so update the snapshots in the same PR.

## `seed/` (hand-written, synthetic)

`Tests\Support\State::reset()` re-applies these before every test, after truncating the mutable tables.

| Schema | Rows | Why |
|---|---|---|
| `mhhunthelper.users` | 1 `hash-alice`, 2 `hash-bob`, 3 `hash-carol` | readable hunters; `hash-alice` is the default submitter |
| `mhhunthelper.rh_hints` | `'seeded hint text'` → Gnawnian Express Station | an already-confirmed RH hint |
| `mhmapspotter.map_records` / `map_mice` | map 1000 (first map type, 2 mice), user 1 | a map that already exists, for the duplicate check |

New catalog rows that tests create use IDs `>= 90000000` (production game IDs already exceed 2,600,000). The test stack removes them before every test, along with anything above the loaded baseline.
