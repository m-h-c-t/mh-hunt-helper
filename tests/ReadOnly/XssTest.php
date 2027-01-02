<?php

/*
 * Reflected and stored XSS as it exists at HEAD. Each probe snapshots today's unescaped output and asserts the
 * raw <script> is present, so Phase 3 (Blade auto-escaping) has an explicit assertion to flip.
 */

use Tests\Support\Db;
use Tests\Support\Http;
use Tests\Support\Snapshot;

const XSS = '<script>alert(1)</script>';

it('reflects the request parameter unescaped', function (string $path, string $param) {
    $r = Http::get($path, [$param => XSS], []);

    // characterizes: reflected XSS (Phase 3 makes this escaped).
    expect(body($r))->toContain('value="' . XSS . '"')
        ->and(Snapshot::of($r))->toMatchSnapshot();
})->with([
    ['/attractions.php', 'mouse'],
    ['/loot.php', 'item'],
    ['/mapper.php', 'item'],
    ['/reverse-mapper.php', 'item'],
    ['/converter.php', 'item'],
    ['/reverse-converter.php', 'item'],
]);

it('prints stored names unescaped in a hunter history', function () {
    Db::insert('mhhunthelper', 'mice', ['id' => 90000010, 'name' => '<script>alert(2)</script>']);
    Db::insert('mhhunthelper', 'hunts', [
        'user_id' => 1, 'entry_id' => 1, 'timestamp' => 1762128000, 'trap_id' => 61, 'base_id' => 17,
        'cheese_id' => 80, 'location_id' => 18, 'caught' => 1, 'attracted' => 1, 'mouse_id' => 90000010,
        'extension_version' => 9999,
    ]);

    $r = Http::get('/searchByUser.php', ['hunter_id' => 'hash-alice'], []);

    // characterizes: stored XSS via user-submitted catalog names (Phase 3 makes this escaped).
    expect(body($r))->toContain('<script>alert(2)</script>')
        ->and(Snapshot::of($r))->toMatchSnapshot();
});

it('creates a user row when an unknown hunter is looked up', function () {
    Http::get('/searchByUser.php', ['hunter_id' => 'hash-unknown'], []);

    // characterizes: a GET writes to the database (check-userid.php inserts the user).
    expect(Db::count('mhhunthelper', 'users', ['digest2022' => 'hash-unknown']))->toBe(1);
});
