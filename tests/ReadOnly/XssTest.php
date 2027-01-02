<?php

/*
 * Text from the URL or from submitted hunts must reach the page as text, never as markup.
 * The names in the database come from whoever submitted them.
 */

use Tests\Support\Db;
use Tests\Support\Http;
use Tests\Support\State;

const XSS = '"><script>alert(1)</script>';

it('escapes the request parameter', function (string $path, string $param) {
    $html = body(Http::get($path, [$param => XSS], []));

    expect($html)->not->toContain('<script>alert(1)')
        ->and($html)->toContain('value="&quot;&gt;&lt;script&gt;alert(1)&lt;/script&gt;"');
})->with([
    ['/attractions.php', 'mouse'],
    ['/attractions.php', 'timefilter'],
    ['/loot.php', 'item'],
    ['/loot.php', 'timefilter'],
    ['/mapper.php', 'item'],
    ['/reverse-mapper.php', 'item'],
    ['/converter.php', 'item'],
    ['/reverse-converter.php', 'item'],
]);

/** Catalog rows with a hostile name each; State::reset() deletes them again. */
function hostileCatalog(): void
{
    foreach (['locations', 'stages', 'mice', 'cheese', 'loot'] as $table) {
        Db::insert('mhhunthelper', $table, ['id' => 90000010, 'name' => "<script>$table</script>"]);
    }
}

function expectEscaped(string $html, string ...$tables): void
{
    foreach ($tables as $table) {
        expect($html)->not->toContain("<script>$table")
            ->and($html)->toContain("&lt;script&gt;$table&lt;/script&gt;");
    }
}

it('escapes stored names in a hunter history', function () {
    hostileCatalog();
    $hunt = Db::insert('mhhunthelper', 'hunts', [
        'user_id' => 1, 'entry_id' => 1, 'timestamp' => 1762128000, 'trap_id' => 61, 'base_id' => 17,
        'cheese_id' => 90000010, 'location_id' => 90000010, 'caught' => 1, 'attracted' => 1, 'mouse_id' => 90000010,
        'extension_version' => 9999,
    ]);
    Db::insert('mhhunthelper', 'hunt_stage', ['hunt_id' => $hunt, 'stage_id' => 90000010]);
    Db::insert('mhhunthelper', 'hunt_loot', ['hunt_id' => $hunt, 'loot_id' => 90000010, 'amount' => 1, 'lucky' => 0]);

    $html = body(Http::get('/searchByUser.php', ['hunter_id' => 'hash-alice'], []));

    expectEscaped($html, 'locations', 'stages', 'mice', 'cheese', 'loot');
});

it('escapes stored names in the map helper', function () {
    hostileCatalog();
    $row = ['mouse_id' => 90000010, 'location_id' => 90000010, 'stage_id' => 90000010, 'cheese_id' => 90000010,
        'attracted_hunts' => 50, 'total_hunts' => 100, 'rate' => 5000];
    Db::insert('mhhunthelper', 'attractions', $row);

    try {
        $html = body(Http::get('/maphelper.php', ['mice' => '<script>mice</script>'], []));
    } finally {
        Db::pdo('mhhunthelper')->exec('DELETE FROM attractions WHERE mouse_id = 90000010');
    }

    expectEscaped($html, 'locations', 'stages', 'mice', 'cheese');
});

it('escapes stored names in the rejections list', function () {
    hostileCatalog();
    Db::insert('mhhunthelper', 'rejections', ['extension_version' => 99999, 'count' => 1,
        'pre_location_id' => 90000010, 'post_location_id' => 90000010]);

    expectEscaped(body(Http::get('/rejections.php', [], [])), 'locations');
});

it('escapes stored names in the Relic Hunter tracker', function () {
    hostileCatalog();
    State::writeJson('tracker', ['rh' => ['location' => '<script>current</script>', 'last_seen' => 1762128000]]);
    Db::insert('mhhunthelper', 'rh_tracker', ['date' => '2025-11-03', 'location_id' => 90000010]);
    Db::insert('mhhunthelper', 'aggr_rh_locations', ['location_id' => 90000010, 'last_seen' => '2025-11-03', 'times_seen' => 1]);

    try {
        $html = body(Http::get('/rh-tracker.php', [], []));
    } finally {
        Db::pdo('mhhunthelper')->exec('DELETE FROM aggr_rh_locations WHERE location_id = 90000010');
    }

    expectEscaped($html, 'current', 'locations');
});

it('shows an apostrophe in the current Relic Hunter location', function (string $stored) {
    State::writeJson('tracker', ['rh' => ['location' => $stored, 'last_seen' => 1762128000]]);
    Db::insert('mhhunthelper', 'rh_tracker', ['date' => '2025-11-03', 'location_id' => 18]);

    $html = body(Http::get('/rh-tracker.php', [], []));
    preg_match('/Current RH Location: (.*?)\.<br/', $html, $heading);

    expect(html_entity_decode($heading[1], ENT_QUOTES | ENT_HTML5))->toBe("Balack's Cove");
})->with([
    'sighting, encoded by rh_intake.php' => 'Balack&#39;s Cove',
    'hint, stored as is' => "Balack's Cove",
]);

it('creates a user row when an unknown hunter is looked up', function () {
    Http::get('/searchByUser.php', ['hunter_id' => 'hash-unknown'], []);

    // characterizes: a GET writes to the database (check-userid.php inserts the user).
    expect(Db::count('mhhunthelper', 'users', ['digest2022' => 'hash-unknown']))->toBe(1);
});
