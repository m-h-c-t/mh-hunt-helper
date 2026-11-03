<?php

/*
 * HTML pages: one golden snapshot per page, so the Phase 3 move to Blade can prove it changes nothing
 * (or exactly what it means to). Data comes only from fixtures; the JSON state files are seeded with
 * fixed content.
 */

use Tests\Support\Db;
use Tests\Support\Http;
use Tests\Support\Snapshot;
use Tests\Support\State;

beforeEach(function () {
    State::writeJson('tracker', ['rh' => ['location' => 'Living/Twisted Garden', 'last_seen' => 1762128000]]);
    State::writeJson('rejections', [1762128000 => [
        'date' => '2025-11-03T00:00:00', 'extension_version' => '9999', 'mouse' => 'Brown',
        'pre' => ['location' => 'Meadow', 'stage' => 'Day'], 'post' => ['location' => 'Harbour', 'stage' => ''],
    ]]);
    // One recorded sighting, as in production; with none, rh-tracker.php crashes (see the test below).
    Db::pdo('mhhunthelper')->exec("INSERT INTO rh_tracker (date, location_id)
        SELECT '2025-11-03', id FROM locations WHERE name = 'Living/Twisted Garden'");
});

it('renders the page', function (string $path, array $query, array $replace = []) {
    expect(Snapshot::of(Http::get($path, $query, []), $replace))->toMatchSnapshot();
})->with([
    'index' => ['/index.php', []],
    'attractions' => ['/attractions.php', []],
    'attractions for a mouse' => ['/attractions.php', ['mouse' => '214', 'timefilter' => '3_months']],
    'loot' => ['/loot.php', []],
    'loot for an item' => ['/loot.php', ['item' => '80', 'timefilter' => '3_months']],
    'mapper' => ['/mapper.php', []],
    'mapper for a map' => ['/mapper.php', ['item' => '171']],
    'reverse-mapper for a mouse' => ['/reverse-mapper.php', ['item' => '61']],
    'converter for a convertible' => ['/converter.php', ['item' => '3046']],
    'reverse-converter for an item' => ['/reverse-converter.php', ['item' => '1639']],
    'maphelper' => ['/maphelper.php', []],
    'maphelper with mice' => ['/maphelper.php', ['mice' => "Brown\nDwarf\nNot A Real Mouse"]],
    'scavhelper' => ['/scavhelper.php', []],
    'scavhelper with items' => ['/scavhelper.php', ['items' => "Brie Cheese\nRift Cherries"]],
    // searchByMouse/searchByDrop are includes for maphelper/scavhelper: requested directly they print nothing.
    'searchByMouse' => ['/searchByMouse.php', ['mice' => "Brown\nDwarf\nNot A Real Mouse"]],
    'searchByDrop' => ['/searchByDrop.php', ['items' => "Brie Cheese\nRift Cherries"]],
    'searchByUser without id' => ['/searchByUser.php', []],
    'searchByUser with no hunts' => ['/searchByUser.php', ['hunter_id' => 'hash-alice']],
    // "Last seen … ago" is computed from the request time; %h also drops whole days (format bug kept as is).
    'rh-tracker' => ['/rh-tracker.php', [], ['/\d+ hour\(s\) and \d+ minute\(s\)/' => 'H hour(s) and M minute(s)']],
    'tracker' => ['/tracker.php', []],
    'rejections' => ['/rejections.php', []],
    'stats' => ['/stats.php', []],
    'countdown' => ['/countdown.php', []],
    'faq' => ['/faq.php', []],
    'contributors' => ['/contributors.php', []],
    'donations' => ['/donations.php', []],
]);

it('crashes rh-tracker with a division by zero when no sighting is recorded', function () {
    Db::pdo('mhhunthelper')->exec('DELETE FROM rh_tracker');

    $r = Http::get('/rh-tracker.php', [], []);

    // characterizes: percentages divide by the rh_tracker row count while aggr_rh_locations has rows.
    // The status (200 vs 500) depends on whether output passed output_buffering before the fatal, so it isn't pinned.
    expect(State::errorLog())->toContain('Uncaught DivisionByZeroError: Division by zero')
        ->and(body($r))->not->toContain('</html>');

    State::reset(); // clears the expected fatal so the read-only fatal guard (tests/Pest.php) passes
});
