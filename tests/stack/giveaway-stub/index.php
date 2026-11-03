<?php

// Records each giveaway notification so tests can assert on it (Tests\Support\State::giveawayRequests()).
file_put_contents('/state/giveaway.log', json_encode($_GET) . "\n", FILE_APPEND | LOCK_EX);
echo 'ok';
