<?php

use Tests\Support\Http;
use Tests\Support\State;

$uuidRequest = fn () => ['entry_timestamp' => (string) time(), 'hunter_id_hash' => 'hash-alice'];

it('dies silently for a non-whitelisted origin', function () use ($uuidRequest) {
    $r = Http::post('/uuid.php', $uuidRequest(), ['Origin' => 'https://evil.example']);

    expect(body($r))->toBe('')
        ->and($r->hasHeader('Access-Control-Allow-Origin'))->toBeFalse()
        ->and(State::redis()->dbsize())->toBe(0)
        ->and(State::errorLog())->toContain("Origin didn't match, requests origin was: https://evil.example");
});

it('accepts the http intake origin', function () use ($uuidRequest) {
    $r = Http::post('/uuid.php', $uuidRequest(), ['Origin' => 'http://www.mousehuntgame.com']);

    expect($r->getHeaderLine('Access-Control-Allow-Origin'))->toBe('http://www.mousehuntgame.com')
        ->and(body($r))->not->toBe('');
});

it('dies silently with no origin header and leaks no warning', function () use ($uuidRequest) {
    $r = Http::post('/uuid.php', $uuidRequest(), []);

    // display_errors is Off in the test stack; production may differ (docs/schema-notes.md section 5).
    expect(body($r))->toBe('')
        ->and(State::errorLog())->toContain('Undefined array key "HTTP_ORIGIN"');
});

it('answers preflight for the intake origin', function (string $path) {
    $r = Http::options($path);

    expect($r->getStatusCode())->toBe(200)
        ->and(body($r))->toBe('')
        ->and($r->getHeaderLine('Access-Control-Allow-Origin'))->toBe(Http::ORIGIN)
        ->and($r->getHeaderLine('Access-Control-Allow-Methods'))->toBe('GET, POST, OPTIONS')
        ->and($r->getHeaderLine('Access-Control-Allow-Headers'))->toBe('X-Requested-With, Content-Type, Accept')
        ->and($r->getHeaderLine('Access-Control-Max-Age'))->toBe('86400');
})->with([
    'intake.php', 'uuid.php', 'map_intake.php', 'convertible_intake.php',
    'rejection_intake.php', 'error_intake.php', 'rh_intake.php',
]);
