<?php

// Test stand-in for the gitignored public/config.php. Same variables as config.php.example.

$allowed_extension_versions = file("versions.txt", FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);

$servername = "mysql";
$username = "root";
$password = "test";
$dbname = "mhhunthelper";
$port = "3306";

$htapi = "";

$mms_servername = "mysql";
$mms_username = "root";
$mms_password = "test";
$mms_dbname = "mhmapspotter";
$mms_port = "3306";

$convertible_servername = "mysql";
$convertible_username = "root";
$convertible_password = "test";
$convertible_dbname = "mhconverter";
$convertible_port = "3306";

$random_uuid_hash_1 = 'test-uuid-hash-1';
$random_uuid_hash_2 = 'test-uuid-hash-2';

// The giveaway stub records every call to /state/giveaway.log; the window is always open.
$giveaway_url = 'http://giveaway-stub:8000/';
$giveaway_key = 'test-key';
$giveaway_start_time = 0;
$giveaway_end_time = PHP_INT_MAX;

// 3rd party integrations
$query_user_agent = 'mhct-test';

$markethunt_domain = 'api.markethunt.win';
