#!/bin/bash
# Runs once when the test MySQL container initializes: production schema, then public catalog, then seeds.
set -euo pipefail
m() { mysql --default-character-set=utf8mb4 -uroot -p"$MYSQL_ROOT_PASSWORD" "$@"; }

for s in hunts maps convertibles; do m < "/fixtures/schema/$s-schema.sql"; done
for s in mhhunthelper mhmapspotter mhconverter; do
    m < "/fixtures/tests/catalog/$s.sql"
    m < "/fixtures/tests/seed/$s.sql"
done

# Highest catalog id per table after loading, so State::reset() can delete rows tests created.
# Kept in its own schema so the three application schemas stay exactly as exported.
m <<'SQL'
CREATE DATABASE fixture_meta;
CREATE TABLE fixture_meta.catalog_baseline (
    schema_name VARCHAR(64) NOT NULL,
    table_name  VARCHAR(64) NOT NULL,
    max_id      BIGINT NOT NULL,
    PRIMARY KEY (schema_name, table_name)
);
INSERT INTO fixture_meta.catalog_baseline
          SELECT 'mhhunthelper', 'locations', COALESCE(MAX(id), 0) FROM mhhunthelper.locations
UNION ALL SELECT 'mhhunthelper', 'traps', COALESCE(MAX(id), 0) FROM mhhunthelper.traps
UNION ALL SELECT 'mhhunthelper', 'bases', COALESCE(MAX(id), 0) FROM mhhunthelper.bases
UNION ALL SELECT 'mhhunthelper', 'charms', COALESCE(MAX(id), 0) FROM mhhunthelper.charms
UNION ALL SELECT 'mhhunthelper', 'cheese', COALESCE(MAX(id), 0) FROM mhhunthelper.cheese
UNION ALL SELECT 'mhhunthelper', 'mice', COALESCE(MAX(id), 0) FROM mhhunthelper.mice
UNION ALL SELECT 'mhhunthelper', 'stages', COALESCE(MAX(id), 0) FROM mhhunthelper.stages
UNION ALL SELECT 'mhhunthelper', 'loot', COALESCE(MAX(id), 0) FROM mhhunthelper.loot
UNION ALL SELECT 'mhhunthelper', 'detail_types', COALESCE(MAX(id), 0) FROM mhhunthelper.detail_types
UNION ALL SELECT 'mhhunthelper', 'detail_values', COALESCE(MAX(id), 0) FROM mhhunthelper.detail_values
UNION ALL SELECT 'mhhunthelper', 'auras', COALESCE(MAX(id), 0) FROM mhhunthelper.auras
UNION ALL SELECT 'mhmapspotter', 'maps', COALESCE(MAX(id), 0) FROM mhmapspotter.maps
UNION ALL SELECT 'mhmapspotter', 'mice', COALESCE(MAX(id), 0) FROM mhmapspotter.mice
UNION ALL SELECT 'mhconverter', 'convertibles', COALESCE(MAX(id), 0) FROM mhconverter.convertibles
UNION ALL SELECT 'mhconverter', 'items', COALESCE(MAX(id), 0) FROM mhconverter.items;
SQL
