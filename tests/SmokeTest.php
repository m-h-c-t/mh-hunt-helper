<?php

use Tests\Support\Db;
use Tests\Support\Http;
use Tests\Support\State;

// Same isolation as Intake/ and ReadOnly/ (tests/Pest.php): earlier files may leave rows behind.
beforeEach(fn () => State::reset());

it('serves the home page', function () {
    expect(Http::get('/index.php', [], [])->getStatusCode())->toBe(200);
});

it('can reach all three schemas', function () {
    expect(Db::count('mhhunthelper', 'users'))->toBe(3)
        ->and(Db::count('mhmapspotter', 'map_records', ['map_id' => 1000]))->toBe(1)
        ->and(Db::count('mhconverter', 'items'))->toBeGreaterThan(0);
});

it('reset restores seeds and clears state', function () {
    Db::insert('mhhunthelper', 'users', ['digest2022' => 'hash-temp']);
    State::writeJson('tracker', ['rh' => ['location' => 'x', 'last_seen' => 1]]);
    State::redis()->set('k', '1');

    State::reset();

    expect(Db::count('mhhunthelper', 'users'))->toBe(3)
        ->and(State::readJson('tracker'))->toBeNull()
        ->and(State::redis()->get('k'))->toBeNull();
});
