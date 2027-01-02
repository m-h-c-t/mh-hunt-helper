<?php

/*
 * searchByItem.php: public JSON API used by the site, markethunt and tsitu's tools.
 * Must stay byte-identical through Phase 2. Data comes only from tests/fixtures/catalog.
 */

use Tests\Support\Http;
use Tests\Support\Snapshot;

// One id per type from the catalog extract's filter lists (tests/fixtures/README.md).
const SEARCH_IDS = [
    'mouse' => '214',            // Brown
    'loot' => '80',              // Brie Cheese
    'map' => '171',              // Elite Map
    'mousemaps' => '61',         // Brown (mapspotter id)
    'convertible' => '3046',     // Sky Pirate Treasure Chest
    'itemconvertibles' => '1639', // Rift Cherries
];

dataset('item types', array_keys(SEARCH_IDS));

it('lists every item of a type', function (string $type) {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => $type, 'item_id' => 'all'], [])))->toMatchSnapshot();
})->with('item types');

it('returns the rates for one item', function (string $type) {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => $type, 'item_id' => SEARCH_IDS[$type]], [])))->toMatchSnapshot();
})->with('item types');

it('returns an empty list for an unknown item', function (string $type) {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => $type, 'item_id' => '999999'], [])))->toMatchSnapshot();
})->with('item types');

it('applies the time filter whitelist to mouse rates', function (string $filter) {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => 'mouse', 'item_id' => '214', 'timefilter' => $filter], [])))->toMatchSnapshot();
})->with(['valid' => '3_months', 'all_time' => 'all_time', 'not whitelisted' => "zz'; DROP TABLE mice; --"]);

it('applies min_hunts to mouse rates', function () {
    // The fixture's smallest row has exactly 8 hunts, and the limit is exclusive, so only that row drops out.
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => 'mouse', 'item_id' => '214', 'min_hunts' => '8'], [])))->toMatchSnapshot();
});

it('applies the time filter to loot rates', function () {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => 'loot', 'item_id' => '80', 'timefilter' => '3_months'], [])))->toMatchSnapshot();
});

it('answers over POST too', function () {
    expect(Snapshot::of(Http::post('/searchByItem.php', ['item_type' => 'mouse', 'item_id' => '214'], [])))->toMatchSnapshot();
});

it('returns nothing without item_id or item_type', function (array $query) {
    expect(Snapshot::of(Http::get('/searchByItem.php', $query, [])))->toMatchSnapshot();
})->with(['no item_id' => [['item_type' => 'mouse']], 'no item_type' => [['item_id' => '214']]]);

it('handles an unknown item_type', function () {
    expect(Snapshot::of(Http::get('/searchByItem.php', ['item_type' => 'zz', 'item_id' => '214'], [])))->toMatchSnapshot();
});

it('answers preflight with any origin', function () {
    expect(Snapshot::of(Http::options('/searchByItem.php', ['Origin' => 'https://markethunt.win'])))->toMatchSnapshot();
});
