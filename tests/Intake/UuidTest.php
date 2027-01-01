<?php

use Tests\Support\Db;
use Tests\Support\Http;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

const UUID_V4 = '/^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[0-9a-f]{4}-[0-9a-f]{12}$/';

it('issues a uuid stored in redis with the current time', function () {
    $r = Http::post('/uuid.php', ['entry_timestamp' => (string) time(), 'hunter_id_hash' => 'hash-alice', 'extension_version' => '9999']);

    expect($r->getStatusCode())->toBe(200)
        ->and(body($r))->toMatch(UUID_V4)
        ->and((int) State::redis()->get(body($r)))->toBeGreaterThanOrEqual(time() - 2)->toBeLessThanOrEqual(time())
        ->and($r->getHeaderLine('Access-Control-Allow-Origin'))->toBe(Http::ORIGIN)
        // nginx in the test stack appends its own "Accept-Encoding"; only the app's token is contract.
        ->and($r->getHeader('Vary'))->toContain('Origin');
});

it('also issues a uuid over GET', function () {
    $r = Http::get('/uuid.php', ['entry_timestamp' => (string) time(), 'hunter_id_hash' => 'hash-alice']);

    expect(body($r))->toMatch(UUID_V4);
});

it('dies silently without entry_timestamp', function () {
    $r = Http::post('/uuid.php', ['hunter_id_hash' => 'hash-alice']);

    expect(body($r))->toBe('')
        ->and(State::redis()->dbsize())->toBe(0)
        ->and(State::errorLog())->toContain('UUID Request Failed, missing entry_timestamp');
});

it('dies silently without hunter_id_hash', function () {
    $r = Http::post('/uuid.php', ['entry_timestamp' => (string) time()]);

    expect(body($r))->toBe('')
        ->and(State::redis()->dbsize())->toBe(0)
        ->and(State::errorLog())->toContain('UUID Request Failed, missing user_id');
});

it('rejects a consumed uuid', function () {
    $hunt = Payload::fixture('hunt')->at(0);
    $uuid = Intake::uuid('hash-alice', $hunt->get('entry_timestamp'));

    $first = Intake::post('/intake.php', $hunt->set('uuid', $uuid), withUuid: false);
    $second = Intake::post('/intake.php', $hunt->set('uuid', $uuid)->set('entry_id', '123456790'), withUuid: false);

    expect(body($first))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(body($second))->toBe('')
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(1)
        ->and(State::errorLog())->toContain('Failed uuid test with hunter_id_hash: hash-alice');
});

it('rejects a uuid older than 20 seconds', function () {
    State::redis()->set('11111111-1111-4111-8111-111111111111', (string) (time() - 25));
    $hunt = Payload::fixture('hunt')->at(0)->set('uuid', '11111111-1111-4111-8111-111111111111');

    $r = Intake::post('/intake.php', $hunt, withUuid: false);

    expect(body($r))->toBe('')
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(0);
});

it('accepts a uuid 17 seconds old', function () {
    State::redis()->set('22222222-2222-4222-8222-222222222222', (string) (time() - 17));
    $hunt = Payload::fixture('hunt')->at(0)->set('uuid', '22222222-2222-4222-8222-222222222222');

    $r = Intake::post('/intake.php', $hunt, withUuid: false);

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(1)
        ->and(State::redis()->exists('22222222-2222-4222-8222-222222222222'))->toBe(0);
});
