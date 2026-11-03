<?php

/*
 * rejection_intake.php: CORS → UUID → Ban → Time → Version, field checks, then rejections.json and the
 * `rejections` table (ON DUPLICATE KEY UPDATE count=count+1).
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

function rejection(): Payload
{
    return Payload::fixture('rejection')->at(0);
}

it('records the rejection in the file and the table', function () {
    $p = rejection();
    $r = Intake::post('/rejection_intake.php', $p);

    $ts = (int) $p->get('entry_timestamp');
    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('rejections'))->toBe([$ts => [
            'date' => gmdate('Y-m-d\TH:i:s', $ts),
            'extension_version' => '9999',
            'mouse' => 'Brown',
            'pre' => ['location' => 'Meadow', 'stage' => 'Day'],
            'post' => ['location' => 'Harbour', 'stage' => ''],
        ]])
        ->and(Db::count('mhhunthelper', 'rejections', ['pre_location_id' => 18, 'post_location_id' => 13, 'extension_version' => 9999, 'count' => 1]))->toBe(1);
});

it('increments the count on a repeat', function () {
    Intake::post('/rejection_intake.php', rejection()->at(-5));
    Intake::post('/rejection_intake.php', rejection());

    expect(Db::rows('mhhunthelper', 'SELECT count FROM rejections'))->toBe([['count' => 2]])
        ->and(State::readJson('rejections'))->toHaveCount(2);
});

it('keeps at most 250 entries in the file', function () {
    $old = [];
    foreach (range(1000, 1249) as $ts) {
        $old[$ts] = ['date' => 'x'];
    }
    State::writeJson('rejections', $old);
    $p = rejection();

    Intake::post('/rejection_intake.php', $p);

    $file = State::readJson('rejections');
    expect($file)->toHaveCount(250)
        ->and($file)->not->toHaveKey(1000)
        ->and($file)->toHaveKey(1001)
        ->and($file)->toHaveKey((int) $p->get('entry_timestamp'));
});

it('masks a missing pre or post', function (string $field) {
    $r = Intake::post('/rejection_intake.php', rejection()->without($field));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('rejections'))->toBeNull()
        ->and(Db::count('mhhunthelper', 'rejections'))->toBe(0)
        ->and(State::errorLog())->toContain("Missing $field in rejection_intake.");
})->with(['pre', 'post']);

it('masks a stale timestamp', function () {
    $r = Intake::post('/rejection_intake.php', rejection()->at(-60));

    expect(body($r))->toBe(MASKED_SUCCESS)
        ->and(State::readJson('rejections'))->toBeNull();
});

it('dies silently without a uuid', function () {
    $r = Intake::post('/rejection_intake.php', rejection(), withUuid: false);

    expect(body($r))->toBe('')
        ->and(State::readJson('rejections'))->toBeNull();
});

it('writes the file but fails the table insert for an unknown location', function () {
    $r = Intake::post('/rejection_intake.php', rejection()->set('post.location', 'Nowhere'));

    // characterizes: the file is written first; the unknown location id (false) then violates NOT NULL → 500.
    expect($r->getStatusCode())->toBe(500)
        ->and(State::readJson('rejections'))->toHaveCount(1)
        ->and(Db::count('mhhunthelper', 'rejections'))->toBe(0);
});
