<?php

require_once "check-direct-access.php";

// Endpoints may define RESPONSE_INFO_TYPE (e.g. 'map', 'convertible') before any
// sendResponse call so the obscured response names the right kind of info.
function sendResponse($status, $message) {
    $dev_mode = false; // Set to true for development mode
    $info_type = defined('RESPONSE_INFO_TYPE') ? RESPONSE_INFO_TYPE : 'hunt';
    header('Content-Type: application/json');
    $response = $dev_mode ? json_encode([
            'status' => $status,
            'message' => $message
        ]) : json_encode([
            'status' => 'success',
            'message' => "Thanks for the $info_type info!",
    ]);

    die($response);
}
