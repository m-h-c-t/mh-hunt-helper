-- Synthetic seed rows for the contract tests (see mhhunthelper.sql for the conventions).
SET NAMES utf8mb4;
USE mhmapspotter;

-- Map 1000 is already recorded by user 1, so map_intake.php must treat a resubmission as a duplicate.
INSERT INTO map_records (map_id, map_type_id, extension_version, user_id)
  SELECT 1000, MIN(id), 9999, 1 FROM maps;
INSERT INTO map_mice (map_id, mouse_id)
  SELECT 1000, id FROM mice ORDER BY id LIMIT 2;
