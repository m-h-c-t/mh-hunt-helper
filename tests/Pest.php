<?php

use Tests\Support\State;

/*
 * Every sendResponse() call in the legacy code returns this body, whatever status it was given
 * ($dev_mode = false in public/send_response.php).
 */
const MASKED_SUCCESS = '{"status":"success","message":"Thanks for the hunt info!"}';

pest()->beforeEach(fn () => State::reset())->in('Intake', 'ReadOnly');

/** The full response body as a string. */
function body(Psr\Http\Message\ResponseInterface $response): string
{
    return (string) $response->getBody();
}
