<?php

/*
 * convertible_intake.php: Ban → CORS → Version → User, then field checks and the writes (mhconverter).
 * No uuid or time check, no duplicate check, no transaction.
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

function convertible(): Payload
{
    return Payload::fixture('convertible')->at(0);
}

function entries(): int
{
    return Db::count('mhconverter', 'entries');
}

it('records an entry with one row per item', function () {
    $r = Intake::post('/convertible_intake.php', convertible());

    $rows = Db::rows('mhconverter', 'SELECT convertible_id, convertible_quantity, item_id, item_quantity FROM convertible_item ORDER BY item_id');
    expect(body($r))->toBe(MASKED_SUCCESS_CONVERTIBLE)
        ->and(Db::count('mhconverter', 'entries', ['user_id' => 1, 'asset_hash' => '1762185600000', 'extension_version' => 9999]))->toBe(1)
        ->and($rows)->toBe([
            ['convertible_id' => 3046, 'convertible_quantity' => 1, 'item_id' => 431, 'item_quantity' => 5000],
            ['convertible_id' => 3046, 'convertible_quantity' => 1, 'item_id' => 1639, 'item_quantity' => 3],
        ]);
});

it('creates unknown convertibles and items', function () {
    Intake::post('/convertible_intake.php', convertible()
        ->set('convertible', ['id' => '90000003', 'name' => 'Zz Chest', 'quantity' => '1'])
        ->set('items.2', ['id' => '90000004', 'name' => 'Zz Item', 'quantity' => '7']));

    expect(Db::count('mhconverter', 'convertibles', ['id' => 90000003, 'name' => 'Zz Chest']))->toBe(1)
        ->and(Db::count('mhconverter', 'items', ['id' => 90000004, 'name' => 'Zz Item']))->toBe(1)
        ->and(Db::count('mhconverter', 'convertible_item'))->toBe(3);
});

it('records duplicates twice', function () {
    Intake::post('/convertible_intake.php', convertible());
    Intake::post('/convertible_intake.php', convertible());

    // characterizes: no duplicate check (see the TODO in convertible_intake.php).
    expect(entries())->toBe(2)
        ->and(Db::count('mhconverter', 'convertible_item'))->toBe(4);
});

it('leaves a partial entry when a later insert fails', function () {
    // A new id with an existing name violates convertibles.name UNIQUE after `entries` was written.
    $r = Intake::post('/convertible_intake.php', convertible()->set('convertible.id', '90000005'));

    // characterizes: no transaction, so the entry row survives with no items; the request is a 500.
    expect($r->getStatusCode())->toBe(500)
        ->and(entries())->toBe(1)
        ->and(Db::count('mhconverter', 'convertible_item'))->toBe(0)
        ->and(State::errorLog())->toContain('Integrity constraint violation');
});

it('dies silently on each missing field', function (string $field) {
    $r = Intake::post('/convertible_intake.php', convertible()->without($field));

    expect(body($r))->toBe('')
        ->and(entries())->toBe(0);
})->with(['asset_package_hash', 'items', 'convertible.name', 'convertible.id', 'convertible.quantity']);

it('dies silently on non-numeric convertible id or quantity', function (string $field) {
    $r = Intake::post('/convertible_intake.php', convertible()->set($field, 'x'));

    expect(body($r))->toBe('')
        ->and(entries())->toBe(0)
        ->and(State::errorLog())->toContain("['convertible'] " . explode('.', $field)[1] . ' field is not numeric');
})->with(['convertible.id', 'convertible.quantity']);

it('masks a bad extension version', function () {
    $r = Intake::post('/convertible_intake.php', convertible()->set('extension_version', '1'));

    expect(body($r))->toBe(MASKED_SUCCESS_CONVERTIBLE)
        ->and(entries())->toBe(0);
});
