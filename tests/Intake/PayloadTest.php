<?php

use Tests\Support\Intake;
use Tests\Support\Payload;

it('builds payloads immutably with dot paths', function () {
    $base = Payload::fixture('hunt');
    $p = $base->set('hunt_details.hunt_type', 'linked')->without('charm')->at(-5);

    expect($p->toArray()['hunt_details']['hunt_type'])->toBe('linked')
        ->and($p->toArray())->not->toHaveKey('charm')
        ->and($base->toArray())->toHaveKey('charm')
        ->and($p->toArray()['entry_timestamp'])->toBeGreaterThanOrEqual(time() - 6)
        ->and($p->toArray()['entry_timestamp'])->toBeLessThanOrEqual(time() - 4);
});

it('switches the submitting hunter', function () {
    expect(Payload::fixture('hunt')->forUser('hash-bob')->toArray()['hunter_id_hash'])->toBe('hash-bob');
});

it('issues a uuid for a valid request', function () {
    expect(Intake::uuid('hash-alice', time()))->toMatch('/^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[0-9a-f]{4}-[0-9a-f]{12}$/');
});
