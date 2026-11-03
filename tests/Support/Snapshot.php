<?php

namespace Tests\Support;

use Psr\Http\Message\ResponseInterface;

/** A stable text rendering of a response for golden-file comparison. */
final class Snapshot
{
    /** Headers that are part of the contract, in a fixed order. */
    private const HEADERS = ['Content-Type', 'Cache-Control', 'Access-Control-Allow-Origin', 'Vary'];

    /**
     * "HTTP <status>", the contract headers present (one "Name: value" line each), a blank line, then the body.
     *
     * @param array<string, string> $replace regex => replacement, applied to the whole rendering, for
     *                                       values derived from the request time
     */
    public static function of(ResponseInterface $r, array $replace = []): string
    {
        $lines = ['HTTP ' . $r->getStatusCode()];
        foreach (self::HEADERS as $name) {
            $values = $r->getHeader($name);
            if ($name === 'Vary') {
                // nginx in the test stack adds its own Accept-Encoding token; it is not the app's contract.
                $values = array_values(array_filter(
                    array_map('trim', explode(',', implode(',', $values))),
                    fn ($v) => $v !== '' && strcasecmp($v, 'Accept-Encoding') !== 0,
                ));
            }
            if ($values !== []) {
                $lines[] = $name . ': ' . implode(', ', $values);
            }
        }
        $text = implode("\n", $lines) . "\n\n" . $r->getBody();

        foreach ($replace as $pattern => $replacement) {
            $text = preg_replace($pattern, $replacement, $text);
        }

        return $text;
    }
}
