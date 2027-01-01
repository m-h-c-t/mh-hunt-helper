<?php

use Tests\Support\State;

/*
 * Every sendResponse() call in the legacy code returns one of these bodies, whatever status it was given
 * ($dev_mode = false in public/send_response.php). The endpoint's RESPONSE_INFO_TYPE picks the wording;
 * without one it says "hunt".
 */
const MASKED_SUCCESS = '{"status":"success","message":"Thanks for the hunt info!"}';
const MASKED_SUCCESS_MAP = '{"status":"success","message":"Thanks for the map info!"}';
const MASKED_SUCCESS_CONVERTIBLE = '{"status":"success","message":"Thanks for the convertible info!"}';
const MASKED_SUCCESS_RH = '{"status":"success","message":"Thanks for the Relic Hunter info!"}';

// characterizes: intake.php includes rh_intake.php for every hunt, and that file defines RESPONSE_INFO_TYPE
// unconditionally, so any hunt that gets past check-time.php is answered with the Relic Hunter wording.
// Hunts rejected earlier (version, time) still get MASKED_SUCCESS.
const MASKED_SUCCESS_PAST_RH_INCLUDE = MASKED_SUCCESS_RH;

pest()->beforeEach(fn() => State::reset())->in('Intake', 'ReadOnly');

// A read-only page that dies mid-render can still return 200 with a truncated body (output already flushed),
// and display_errors is Off, so the snapshot alone cannot tell. Fail any read-only test that logged a fatal.
pest()->afterEach(fn() => expect(State::errorLog())->not->toContain('PHP Fatal error'))->in('ReadOnly');

/** The full response body as a string. */
function body(Psr\Http\Message\ResponseInterface $response): string
{
    return (string) $response->getBody();
}

/** The default hunt payload (tests/fixtures/payloads/hunt.json), timestamped now. */
function hunt(): Tests\Support\Payload
{
    return Tests\Support\Payload::fixture('hunt')->at(0);
}

/** Number of stored hunts for a user (seed user 1 = hash-alice). */
function huntsFor(int $userId = 1): int
{
    return Tests\Support\Db::count('mhhunthelper', 'hunts', ['user_id' => $userId]);
}
