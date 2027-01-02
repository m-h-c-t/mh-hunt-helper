<?php

/*
 * error_intake.php: CORS → UUID → Ban → Time → Version, required fields, then errors.json only.
 */

use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

function errorReport(): Payload
{
    return Payload::fixture('error')->at(0);
}

it('records the error in the file', function () {
    $p = errorReport();
    $r = Intake::post('/error_intake.php', $p);

    $ts = (int) $p->get('entry_timestamp');
    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('errors'))->toBe([$ts => [
            'date' => gmdate('Y-m-d\TH:i:s', $ts),
            'issues' => json_decode($p->get('issues'), true),
            'context' => ['location' => 'Meadow'],
            'url' => 'https://www.mousehuntgame.com/managers/ajax/turns/activeturn.php',
            'extension_version' => '9999',
        ]]);
});

it('masks invalid or oversized JSON fields without writing', function (string $field, string $value) {
    $r = Intake::post('/error_intake.php', errorReport()->set($field, $value));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('errors'))->toBeNull();
})->with([
    'invalid issues' => ['issues', '{'],
    'invalid context' => ['context', '{'],
    'oversized issues' => ['issues', '"' . str_repeat('a', 9999) . '"'],
]);

it('masks a missing required field', function (string $field) {
    $r = Intake::post('/error_intake.php', errorReport()->without($field));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('errors'))->toBeNull()
        ->and(State::errorLog())->toContain('Missing required field in error_intake.');
})->with(['issues', 'url', 'context']);

it('reinitializes a corrupt file', function () {
    State::writeRaw('errors', 'not json');

    Intake::post('/error_intake.php', errorReport());

    expect(State::readJson('errors'))->toHaveCount(1)
        ->and(State::errorLog())->toContain('Invalid JSON in errors.json');
});

it('masks a stale timestamp', function () {
    $r = Intake::post('/error_intake.php', errorReport()->at(-60));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('errors'))->toBeNull();
});
