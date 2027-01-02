<?php

/*
 * rh_intake.php standalone (a `hint` is posted): CORS → UUID → Ban → Time, then hint confirmation
 * (5 distinct hunters within 24 h) → rh_hints, the UTC-day rh_tracker row and tracker.json.
 * The RH sighting path through intake.php (rh_environment) is covered in IntakeChecksTest.
 */

use Tests\Support\Db;
use Tests\Support\Intake;
use Tests\Support\Payload;
use Tests\Support\State;

function rhHint(string $hint = 'seeded hint text'): Payload
{
    return Payload::fixture('rh_hint')->set('hint', $hint)->at(0);
}

function locationId(string $name): int
{
    return Db::rows('mhhunthelper', 'SELECT id FROM locations WHERE name = ?', [$name])[0]['id'];
}

function todaysTracker(): ?int
{
    $rows = Db::rows('mhhunthelper', 'SELECT location_id FROM rh_tracker WHERE date = ?', [gmdate('Y-m-d')]);

    return $rows[0]['location_id'] ?? null;
}

function postHintFrom(array $hunters, string $hint): void
{
    foreach ($hunters as $hash) {
        Intake::post('/rh_intake.php', rhHint($hint)->forUser($hash));
    }
}

it('applies a known hint immediately', function () {
    $r = Intake::post('/rh_intake.php', rhHint());

    expect(body($r))->toBe(MASKED_SUCCESS_RH)
        ->and(todaysTracker())->toBe(locationId('Gnawnian Express Station'))
        ->and(State::readJson('tracker')['rh']['location'])->toBe('Gnawnian Express Station')
        ->and(Db::count('mhhunthelper', 'rh_hint_submissions'))->toBe(0);
});

it('records but does not confirm a hint with fewer than 5 hunters', function () {
    postHintFrom(['hash-rh1', 'hash-rh2', 'hash-rh3', 'hash-rh4'], 'new hint');

    expect(Db::count('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint']))->toBe(4)
        ->and(Db::count('mhhunthelper', 'rh_hints', ['hint' => 'new hint']))->toBe(0)
        ->and(todaysTracker())->toBeNull()
        ->and(State::readJson('tracker'))->toBeNull();
});

it('records the same hunter only once per hint', function () {
    postHintFrom(array_fill(0, 5, 'hash-rh1'), 'new hint');

    expect(Db::count('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint']))->toBe(1)
        ->and(Db::count('mhhunthelper', 'rh_hints', ['hint' => 'new hint']))->toBe(0);
});

it('lets the same hunter submit a different hint', function () {
    postHintFrom(['hash-rh1'], 'new hint');
    postHintFrom(['hash-rh1'], 'other hint');

    expect(Db::count('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint']))->toBe(1)
        ->and(Db::count('mhhunthelper', 'rh_hint_submissions', ['hint' => 'other hint']))->toBe(1);
});

it('lets a hunter resubmit a hint only after the 24 h window', function (int $age, int $rows) {
    Db::insert('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint', 'hunter_id_hash' => 'hash-rh1', 'entry_timestamp' => time() - $age]);

    postHintFrom(['hash-rh1'], 'new hint');

    expect(Db::count('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint']))->toBe($rows);
})->with(['23 h ago' => [82800, 1], '25 h ago' => [90000, 2]]);

it('confirms a hint on the 5th distinct hunter within 24 h', function () {
    Db::insert('mhhunthelper', 'rh_tracker', ['date' => gmdate('Y-m-d'), 'location_id' => locationId('Sand Crypts')]);

    postHintFrom(['hash-rh1', 'hash-rh2', 'hash-rh3', 'hash-rh4', 'hash-rh5'], 'new hint');

    // The hint is stored against today's tracked location; the sighting is then recorded under the alias,
    // which exists as its own location, so today's rh_tracker row moves to it.
    expect(Db::count('mhhunthelper', 'rh_hints', ['hint' => 'new hint', 'location_id' => locationId('Sand Crypts')]))->toBe(1)
        ->and(todaysTracker())->toBe(locationId('Sand Dunes/Crypts'))
        ->and(State::readJson('tracker')['rh']['location'])->toBe('Sand Dunes/Crypts');
});

it('does not count submissions older than 24 h', function () {
    foreach (['hash-rh1', 'hash-rh2', 'hash-rh3', 'hash-rh4'] as $hash) {
        Db::insert('mhhunthelper', 'rh_hint_submissions', ['hint' => 'new hint', 'hunter_id_hash' => $hash, 'entry_timestamp' => time() - 90000]);
    }
    Db::insert('mhhunthelper', 'rh_tracker', ['date' => gmdate('Y-m-d'), 'location_id' => locationId('Sand Crypts')]);

    postHintFrom(['hash-rh5'], 'new hint');

    expect(Db::count('mhhunthelper', 'rh_hints', ['hint' => 'new hint']))->toBe(0);
});

it('confirms but records nothing when no UTC-day location exists', function () {
    postHintFrom(['hash-rh1', 'hash-rh2', 'hash-rh3', 'hash-rh4', 'hash-rh5'], 'new hint');

    expect(Db::count('mhhunthelper', 'rh_hints', ['hint' => 'new hint']))->toBe(0)
        ->and(todaysTracker())->toBeNull()
        ->and(State::readJson('tracker'))->toBeNull()
        ->and(State::errorLog())->toContain('RH Hint confirmed but no UTC-day location is available.');
});

it('ignores older sightings in the tracker file but still writes the table', function () {
    $newer = ['rh' => ['location' => 'Somewhere', 'last_seen' => time() + 100]];
    State::writeJson('tracker', $newer);

    Intake::post('/rh_intake.php', rhHint());

    expect(State::readJson('tracker'))->toBe($newer)
        ->and(todaysTracker())->toBe(locationId('Gnawnian Express Station'));
});

it('returns 404 when hint is missing', function () {
    $r = Intake::post('/rh_intake.php', rhHint()->without('hint'));

    expect($r->getStatusCode())->toBe(404)
        ->and(body($r))->toBe('');
});

it('masks a stale timestamp', function () {
    $r = Intake::post('/rh_intake.php', rhHint('new hint')->at(-60));

    expect(body($r))->toBe(MASKED_SUCCESS_RH)
        ->and(Db::count('mhhunthelper', 'rh_hint_submissions'))->toBe(0);
});

it('applies the location aliases to sightings', function (string $environment, string $recorded) {
    Intake::post('/intake.php', Payload::fixture('rh_sighting')->set('rh_environment', $environment)->at(0));

    expect(State::readJson('tracker')['rh']['location'])->toBe($recorded)
        ->and(todaysTracker())->toBe(locationId($recorded));
})->with([
    ['Living Garden', 'Living/Twisted Garden'],
    ['Twisted Garden', 'Living/Twisted Garden'],
    ['Sand Dunes', 'Sand Dunes/Crypts'],
    ['Sand Crypts', 'Sand Dunes/Crypts'],
    ['Lost City', 'Lost/Cursed City'],
    ['Cursed City', 'Lost/Cursed City'],
    ['Meadow', 'Meadow'],
]);
