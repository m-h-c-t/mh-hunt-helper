<?php

/*
 * filters.php: public JSON list of time filters, with the public CORS whitelist (check-public-cors.php).
 * Also included by searchByItem.php in "silent" mode (covered by SearchByItemTest's time filter tests).
 */

use Tests\Support\Http;
use Tests\Support\Snapshot;

it('serves the filters', function (array $headers) {
    expect(Snapshot::of(Http::get('/filters.php', [], $headers)))->toMatchSnapshot();
})->with([
    'no origin' => [[]],
    'markethunt origin' => [['Origin' => 'https://markethunt.win']],
    'dev markethunt origin' => [['Origin' => 'https://dev.markethunt.win']],
    'game origin' => [['Origin' => 'https://www.mousehuntgame.com']],
]);

it('dies silently for a non-whitelisted origin', function () {
    $r = Http::get('/filters.php', [], ['Origin' => 'https://evil.example']);

    expect(body($r))->toBe('')
        ->and(Snapshot::of($r))->toMatchSnapshot();
});

it('answers preflight', function (array $headers) {
    expect(Snapshot::of(Http::options('/filters.php', $headers)))->toMatchSnapshot();
})->with(['no origin' => [[]], 'markethunt origin' => [['Origin' => 'https://markethunt.win']]]);
