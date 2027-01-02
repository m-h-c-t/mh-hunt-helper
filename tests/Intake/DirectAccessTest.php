<?php

use Tests\Support\Http;

it('returns 404 for include files requested directly', function (string $path) {
    $r = Http::get($path);

    expect($r->getStatusCode())->toBe(404)
        ->and(body($r))->toBe('');
})->with([
    '/hunt-intake.php', '/send_response.php', '/check-time.php', '/check-15mins.php',
    '/check-userid.php', '/check-version.php', '/temp-fixes.php', '/giveaway-intake.php',
    '/check-direct-access.php',
]);

it('serves config and db-connect directly without output', function (string $path) {
    $r = Http::get($path);

    expect($r->getStatusCode())->toBe(200)
        ->and(body($r))->toBe('');
})->with(['/config.php', '/db-connect.php']);
