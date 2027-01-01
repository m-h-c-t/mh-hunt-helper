<?php

/*
 * intake.php, checks in order at HEAD:
 * Ban → CORS → Version → UUID → User → Time → RH short-circuit → 15-minute rule → temp fixes → hunt write → giveaway
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

/** An earlier hunt for $userId, with every NOT NULL column of `hunts` filled. */
function priorHunt(int $userId, int $timestamp, ?int $charmId): void
{
    Db::insert('mhhunthelper', 'hunts', [
        'user_id' => $userId, 'entry_id' => 1, 'timestamp' => $timestamp, 'trap_id' => 61, 'base_id' => 17,
        'charm_id' => $charmId, 'cheese_id' => 80, 'location_id' => 18, 'caught' => 1, 'attracted' => 1,
        'extension_version' => 9999,
    ]);
}

it('stores a valid hunt and returns masked success', function () {
    $r = Intake::post('/intake.php', hunt());

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and($r->getHeaderLine('Content-Type'))->toBe('application/json')
        ->and(Db::count('mhhunthelper', 'hunts', ['user_id' => 1, 'entry_id' => 123456789]))->toBe(1);
});

it('dies silently on a bad origin', function () {
    $r = Intake::post('/intake.php', hunt(), headers: ['Origin' => 'https://evil.example']);

    expect(body($r))->toBe('')
        ->and(huntsFor())->toBe(0);
});

it('masks a bad extension version', function () {
    $r = Intake::post('/intake.php', hunt()->set('extension_version', '1'));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(huntsFor())->toBe(0)
        ->and(State::errorLog())->toContain('Bad version: 1');
});

it('dies silently without a uuid', function () {
    $r = Intake::post('/intake.php', hunt(), withUuid: false);

    expect(body($r))->toBe('')
        ->and(huntsFor())->toBe(0);
});

it('creates an unknown user before the time check rejects', function () {
    $r = Intake::post('/intake.php', hunt()->forUser('hash-new')->at(-300));

    // characterizes: check-userid.php runs before check-time.php, so a rejected hunt still creates the user.
    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(Db::count('mhhunthelper', 'users', ['digest2022' => 'hash-new']))->toBe(1)
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(0);
});

it('dies silently on a missing timestamp before the time check runs', function () {
    $p = hunt()->set('uuid', Intake::uuid('hash-alice', time()))->set('entry_timestamp', '');

    $r = Intake::post('/intake.php', $p, withUuid: false);

    // uuid.php dies on an empty entry_timestamp before check-time.php is reached.
    expect(body($r))->toBe('')
        ->and(huntsFor())->toBe(0);
});

it('accepts a normal hunt within 30 seconds', function (int $offset) {
    Intake::post('/intake.php', hunt()->at($offset));

    expect(huntsFor())->toBe(1);
})->with(['27 s old' => -27, '27 s ahead' => 27]);

it('rejects a normal hunt more than 30 seconds off', function (int $offset) {
    $r = Intake::post('/intake.php', hunt()->at($offset));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(huntsFor())->toBe(0)
        ->and(State::errorLog())->toContain("Time didn't match:");
})->with(['33 s old' => -33, '33 s ahead' => 33]);

it('accepts a linked hunt up to 600 seconds old', function () {
    Intake::post('/intake.php', hunt()->set('hunt_details.hunt_type', 'linked')->at(-597));

    expect(huntsFor())->toBe(1);
});

it('rejects a linked hunt outside -30..600 seconds', function (int $offset) {
    $r = Intake::post('/intake.php', hunt()->set('hunt_details.hunt_type', 'linked')->at($offset));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(huntsFor())->toBe(0)
        ->and(State::errorLog())->toContain("Time didn't match (linked)");
})->with(['603 s old' => -603, '33 s ahead' => 33]);

it('rejects a hunt 896 s after a charmed hunt', function () {
    priorHunt(1, time() - 896, 399);

    $r = Intake::post('/intake.php', hunt());

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(1)
        ->and(State::errorLog())->toContain('Tried to submit a hunt faster than 15 minutes');
});

it('accepts a hunt 902 s after a charmed hunt', function () {
    priorHunt(1, time() - 902, 399);

    Intake::post('/intake.php', hunt());

    expect(huntsFor())->toBe(2);
});

it('skips the 15-minute rule when the previous hunt had no charm', function () {
    priorHunt(1, time() - 60, null);

    Intake::post('/intake.php', hunt());

    // characterizes: the rule only fires when the previous hunt's charm_id is non-empty.
    expect(huntsFor())->toBe(2);
});

it('skips the 15-minute rule after rewind charm 2584', function () {
    priorHunt(1, time() - 60, 2584);

    Intake::post('/intake.php', hunt());

    expect(huntsFor())->toBe(2);
});

it('records a relic hunter sighting instead of a hunt', function () {
    $r = Intake::post('/intake.php', Payload::fixture('rh_sighting')->at(0));

    $aliasId = Db::rows('mhhunthelper', "SELECT id FROM locations WHERE name = 'Living/Twisted Garden'")[0]['id'];
    expect(body($r))->toBe(MASKED_SUCCESS_RH)
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(0)
        ->and(Db::count('mhhunthelper', 'rh_tracker', ['date' => gmdate('Y-m-d'), 'location_id' => $aliasId]))->toBe(1)
        ->and(State::readJson('tracker')['rh']['location'])->toBe('Living/Twisted Garden');
});

it('drops Frostwing Commander hunts at location 39', function () {
    $r = Intake::post('/intake.php', hunt()->set('mouse', 'Frostwing Commander')->set('location.id', '39'));

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(0);
});

it('drops prize-mouse hunts', function () {
    $r = Intake::post('/intake.php', hunt()->set('mouse', 'Lucky me, a prize mouse wandered by!'));

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(0);
});

it('rewrites zokor stage names at location 51', function () {
    Intake::post('/intake.php', hunt()->set('location', ['id' => '51', 'name' => 'Zokor'])->set('stage', 'Garden'));

    $stages = Db::rows('mhhunthelper', 'SELECT s.name FROM hunt_stage hs JOIN stages s ON s.id = hs.stage_id');
    expect(huntsFor())->toBe(1)
        ->and(array_column($stages, 'name'))->toBe(['Farming 0+'])
        ->and(State::errorLog())->toContain('zokor stages still fire');
});
