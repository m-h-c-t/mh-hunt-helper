<?php

/*
 * map_intake.php: Ban → CORS → Version → User, then field checks and the map writes (mhmapspotter).
 * No uuid or time check (the extension sends a uuid anyway; it stays unconsumed). No transaction.
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

function map(): Payload
{
    return Payload::fixture('map')->at(0);
}

function mapRecords(): int
{
    return Db::count('mhmapspotter', 'map_records');
}

it('records a new map with its mice', function () {
    $r = Intake::post('/map_intake.php', map());

    $mice = Db::rows('mhmapspotter', 'SELECT m.name FROM map_mice mm JOIN mice m ON m.id = mm.mouse_id WHERE mm.map_id = 2000 ORDER BY m.name');
    expect(body($r))->toBe(MASKED_SUCCESS_MAP)
        ->and(Db::count('mhmapspotter', 'map_records', ['map_id' => 2000, 'map_type_id' => 171, 'user_id' => 1, 'extension_version' => 9999]))->toBe(1)
        ->and(array_column($mice, 'name'))->toBe(['Brown', 'Dwarf', 'White']);
});

it('creates unknown map types and mice', function () {
    Intake::post('/map_intake.php', map()->set('name', 'Zz New Map')->set('mice.104', 'Zz Map Mouse'));

    expect(Db::count('mhmapspotter', 'maps', ['name' => 'Zz New Map']))->toBe(1)
        ->and(Db::count('mhmapspotter', 'mice', ['name' => 'Zz Map Mouse']))->toBe(1)
        ->and(Db::count('mhmapspotter', 'map_mice', ['map_id' => 2000]))->toBe(4);
});

it('dies silently on an already-recorded map', function () {
    $r = Intake::post('/map_intake.php', map()->set('id', '1000'));

    expect(body($r))->toBe('')
        ->and(Db::count('mhmapspotter', 'map_records', ['map_id' => 1000]))->toBe(1)
        ->and(Db::count('mhmapspotter', 'map_mice', ['map_id' => 1000]))->toBe(2);
});

it('dies silently on each missing field', function (string $field) {
    $r = Intake::post('/map_intake.php', map()->without($field));

    expect(body($r))->toBe('')
        ->and(mapRecords())->toBe(1)
        ->and(State::errorLog())->toContain("$field field is missing");
})->with(['mice', 'id', 'name']);

it('dies silently on a non-numeric map id', function () {
    $r = Intake::post('/map_intake.php', map()->set('id', 'abc'));

    expect(body($r))->toBe('')
        ->and(mapRecords())->toBe(1)
        ->and(State::errorLog())->toContain('id field is not numeric');
});

it('drops old Arduous Chrome maps', function () {
    $r = Intake::post('/map_intake.php', map()->set('name', 'Arduous Chrome Map')->set('mice.105', 'Dark Templar'));

    expect(body($r))->toBe('')
        ->and(mapRecords())->toBe(1)
        ->and(State::errorLog())->toContain('Old map submitted');
});

it('masks a bad extension version', function () {
    $r = Intake::post('/map_intake.php', map()->set('extension_version', '1'));

    expect(body($r))->toBe(MASKED_SUCCESS_MAP)
        ->and(mapRecords())->toBe(1);
});

it('dies silently on a bad origin', function () {
    $r = Intake::post('/map_intake.php', map(), headers: ['Origin' => 'https://evil.example']);

    expect(body($r))->toBe('')
        ->and(mapRecords())->toBe(1);
});

it('records a map without a uuid', function () {
    Intake::post('/map_intake.php', map(), withUuid: false);

    expect(mapRecords())->toBe(2);
});
