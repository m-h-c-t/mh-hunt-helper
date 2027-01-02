<?php

namespace Tests\Support;

use Psr\Http\Message\ResponseInterface;

/**
 * Submits payloads the way the extension does (mh-helper-extension SubmissionService::postData):
 * POST uuid.php with hunter_id_hash / entry_timestamp / extension_version, then POST the endpoint
 * with the payload plus that uuid. Every endpoint gets a uuid, including those that never check it.
 */
final class Intake
{
    public const EXTENSION_VERSION = '9999';

    public static function uuid(string $hash, int|string $timestamp): string
    {
        return (string) Http::post('/uuid.php', [
            'extension_version' => self::EXTENSION_VERSION,
            'hunter_id_hash' => $hash,
            'entry_timestamp' => (string) $timestamp,
        ], self::headers())->getBody();
    }

    public static function post(string $path, Payload $p, bool $withUuid = true, array $headers = []): ResponseInterface
    {
        if ($withUuid) {
            $p = $p->set('uuid', self::uuid((string) $p->get('hunter_id_hash'), (string) $p->get('entry_timestamp')));
        }

        return Http::post($path, $p->toArray(), $headers + self::headers());
    }

    private static function headers(): array
    {
        return [
            'Origin' => Http::ORIGIN,
            'Accept' => 'application/json',
            'X-Requested-By' => 'MHCT/' . self::EXTENSION_VERSION,
        ];
    }
}
