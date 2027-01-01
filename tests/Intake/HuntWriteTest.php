<?php

/*
 * intake.php → hunt-intake.php (+ locations/*.php) → giveaway-intake.php.
 * Field checks, catalog get-or-create, duplicate check, then one transaction for the hunt and its child rows.
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\State;

/** The single stored hunt row (fails the test if there isn't exactly one). */
function storedHunt(): array
{
    $rows = Db::rows('mhhunthelper', 'SELECT * FROM hunts');
    expect($rows)->toHaveCount(1);

    return $rows[0];
}

function childCount(string $table, array $where = []): int
{
    return Db::count('mhhunthelper', $table, ['hunt_id' => storedHunt()['id']] + $where);
}

/** Names of the detail types stored for the single hunt. */
function storedDetailTypes(): array
{
    return array_column(Db::rows(
        'mhhunthelper',
        'SELECT dt.name FROM hunt_details hd JOIN detail_types dt ON dt.id = hd.detail_type_id ORDER BY dt.name',
    ), 'name');
}

it('writes stage, loot, details and aura child rows', function () {
    Intake::post('/intake.php', hunt());

    expect(childCount('hunt_stage'))->toBe(1)
        ->and(childCount('hunt_loot', ['loot_id' => 80, 'amount' => 2, 'lucky' => 0]))->toBe(1)
        ->and(storedDetailTypes())->toBe(['has_hourglass'])
        ->and(childCount('hunt_aura'))->toBe(1);
});

it('accepts stage and auras as arrays', function () {
    Intake::post('/intake.php', hunt()->set('stage', ['Day', 'Night'])->set('auras', ['MiniEventFestiveAura', 'QuestChromeAura']));

    expect(childCount('hunt_stage'))->toBe(2)
        ->and(childCount('hunt_aura'))->toBe(2);
});

it('stores the shield flag from its string form', function (string $sent, int $stored) {
    Intake::post('/intake.php', hunt()->set('shield', $sent));

    expect((int) storedHunt()['shield'])->toBe($stored);
})->with([['true', 1], ['false', 0], ['', 0]]);

it('stores is_lucky_catch case-insensitively and not as a detail', function (?string $sent, int $stored) {
    $p = $sent === null ? hunt()->without('hunt_details.is_lucky_catch') : hunt()->set('hunt_details.is_lucky_catch', $sent);

    Intake::post('/intake.php', $p);

    expect((int) storedHunt()['is_lucky_catch'])->toBe($stored)
        ->and(storedDetailTypes())->not->toContain('is_lucky_catch');
})->with([['True', 1], ['true', 1], ['false', 0], 'absent' => [null, 0]]);

it('stores loot lucky flags', function (string $sent, ?int $stored) {
    Intake::post('/intake.php', hunt()->set('loot.0.lucky', $sent));

    expect(Db::rows('mhhunthelper', 'SELECT lucky FROM hunt_loot')[0]['lucky'])->toBe($stored);
})->with([['true', 1], ['false', 0], ['', null]]);

it('stores no charm_id when charm is absent or sent empty', function (string $how) {
    // The extension sends a null charm as an empty `charm=` field (param() maps null to '').
    $p = $how === 'absent' ? hunt()->without('charm') : hunt()->set('charm', '');

    Intake::post('/intake.php', $p);

    expect(storedHunt()['charm_id'])->toBeNull();
})->with(['absent', 'empty']);

it('stores no mouse_id on a miss', function (string $how) {
    $p = ($how === 'absent' ? hunt()->without('mouse') : hunt()->set('mouse', ''))->set('caught', '0');

    Intake::post('/intake.php', $p);

    expect(storedHunt()['mouse_id'])->toBeNull()
        ->and((int) storedHunt()['caught'])->toBe(0);
})->with(['absent', 'empty']);

it('creates an unknown mouse by name', function () {
    Intake::post('/intake.php', hunt()->set('mouse', 'Zz Test Mouse'));

    $mouse = Db::rows('mhhunthelper', "SELECT id FROM mice WHERE name = 'Zz Test Mouse'");
    expect($mouse)->toHaveCount(1)
        ->and(storedHunt()['mouse_id'])->toBe($mouse[0]['id']);
});

it('masks each missing required field', function (string $field, string $logged) {
    $r = Intake::post('/intake.php', hunt()->without($field));

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(0)
        ->and(State::errorLog())->toContain($logged);
})->with([
    ['location.name', 'Location name is missing'],
    ['trap.name', 'Trap name is missing'],
    ['base.name', 'Base name is missing'],
    ['entry_id', 'Entry id is missing'],
    ['location.id', 'Location ID is missing'],
    ['trap.id', 'Trap ID is missing'],
    ['base.id', 'Base ID is missing'],
    ['attraction_bonus', 'Attraction bonus is missing'],
    ['total_luck', 'Total Luck is missing'],
    ['total_power', 'Total Power is missing'],
    ['attracted', 'Attracted field is missing'],
    // characterizes: the `caught` check logs the wrong message.
    ['caught', 'Location name is missing'],
]);

it('masks non-numeric ids and stats', function (string $field) {
    $r = Intake::post('/intake.php', hunt()->set($field, 'abc'));

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(0);
})->with(['entry_id', 'location.id', 'trap.id', 'base.id', 'attraction_bonus', 'total_luck', 'total_power']);

it('accepts zero for numeric stats but not for entry_id', function () {
    Intake::post('/intake.php', hunt()->set('attraction_bonus', '0')->set('total_luck', '0')->set('total_power', '0'));
    expect(huntsFor())->toBe(1);

    State::reset();
    $r = Intake::post('/intake.php', hunt()->set('entry_id', '0'));
    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(0);
});

it('dies silently when cheese is missing but writes catalog rows first', function () {
    $r = Intake::post('/intake.php', hunt()->without('cheese')->set('trap', ['id' => '90000001', 'name' => 'Test Trap']));

    expect(body($r))->toBe('')
        ->and(huntsFor())->toBe(0)
        ->and(Db::count('mhhunthelper', 'traps', ['id' => 90000001, 'name' => 'Test Trap']))->toBe(1)
        ->and(State::errorLog())->toContain('Cheese missing');
});

it('dies silently on a duplicate hunt but keeps new catalog rows', function () {
    // Charmless, so the 15-minute rule (which needs a charmed previous hunt) does not stop it first.
    $first = hunt()->without('charm');
    Intake::post('/intake.php', $first);

    $r = Intake::post('/intake.php', $first->set('trap', ['id' => '90000002', 'name' => 'Dup Trap']));

    expect(body($r))->toBe('')
        ->and(huntsFor())->toBe(1)
        ->and(Db::count('mhhunthelper', 'traps', ['id' => 90000002]))->toBe(1)
        ->and(State::errorLog())->toContain('Hunt already existed')
        ->and(State::giveawayRequests())->toHaveCount(1);
});

it('stops a charmed duplicate at the 15-minute rule instead', function () {
    Intake::post('/intake.php', hunt());

    $r = Intake::post('/intake.php', hunt());

    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(huntsFor())->toBe(1)
        ->and(State::errorLog())->toContain('faster than 15 minutes')
        ->and(State::errorLog())->not->toContain('Hunt already existed');
});

it('skips loot with an amount below 1', function () {
    Intake::post('/intake.php', hunt()->set('loot.0.amount', '0'));

    expect(childCount('hunt_loot'))->toBe(0);
});

it('creates unknown detail types and values', function () {
    Intake::post('/intake.php', hunt()->set('hunt_details.zz_new_detail', 'zz_value'));

    expect(Db::count('mhhunthelper', 'detail_types', ['name' => 'zz_new_detail']))->toBe(1)
        ->and(Db::count('mhhunthelper', 'detail_values', ['name' => 'zz_value']))->toBe(1)
        ->and(storedDetailTypes())->toBe(['has_hourglass', 'zz_new_detail']);
});

it('stores hunt_count only when it is not 1', function (string $count, array $types) {
    Intake::post('/intake.php', hunt()->set('hunt_details.hunt_count', $count));

    expect(storedDetailTypes())->toBe($types);
})->with([['1', ['has_hourglass']], ['2', ['has_hourglass', 'hunt_count']]]);

it('writes pillage rows from hunt details', function () {
    Intake::post('/intake.php', hunt()->set('hunt_details.pillage_type', 'gold')->set('hunt_details.pillage_amount', '50'));

    expect(childCount('hunt_pillages', ['pillage_type' => 'g', 'amount' => 50]))->toBe(1)
        ->and(storedDetailTypes())->toBe(['has_hourglass']);
});

it('writes Claw Shot City details and treats "false" as at_boss', function () {
    Intake::post('/intake.php', hunt()
        ->set('location', ['id' => '43', 'name' => 'Claw Shot City'])
        ->set('hunt_details.at_boss', 'false')
        ->set('hunt_details.poster_type', 'Rare Bounty'));

    // characterizes: the string "false" is truthy, so at_boss is stored as 1.
    expect(childCount('hd_claw_shot_city', ['at_boss' => 1, 'poster_type' => 'Bounty', 'is_rare_poster' => 1]))->toBe(1)
        ->and(storedDetailTypes())->toBe(['has_hourglass']);
});

it('notifies the giveaway with the numeric user id', function () {
    $p = hunt();
    Intake::post('/intake.php', $p);

    expect(State::giveawayRequests())->toBe([
        ['user' => '1', 'ts' => $p->get('entry_timestamp'), 'mykey' => 'test-key'],
    ]);
});

it('returns success and notifies the giveaway even when the hunt transaction fails', function () {
    // Two loot entries with the same id violate hunt_loot's PRIMARY KEY (hunt_id, loot_id) inside the transaction.
    $loot = hunt()->get('loot.0');
    $r = Intake::post('/intake.php', hunt()->set('loot.1', $loot));

    // characterizes: Phase 5 fixes this (failed hunts must not reach the giveaway).
    expect(body($r))->toBe(MASKED_SUCCESS_PAST_RH_INCLUDE)
        ->and(Db::count('mhhunthelper', 'hunts'))->toBe(0)
        ->and(Db::count('mhhunthelper', 'hunt_loot'))->toBe(0)
        ->and(State::errorLog())->toContain('Failed transaction')
        ->and(State::giveawayRequests())->toHaveCount(1);
});
