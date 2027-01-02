<?php

namespace Tests\Support;

use GuzzleHttp\Client;
use Psr\Http\Message\ResponseInterface;

/** Black-box HTTP access to the legacy app in the test stack. */
final class Http
{
    public const ORIGIN = 'https://www.mousehuntgame.com';

    private static ?Client $client = null;

    public static function post(string $path, array $form = [], array $headers = ['Origin' => self::ORIGIN]): ResponseInterface
    {
        return self::client()->post($path, ['form_params' => $form, 'headers' => $headers]);
    }

    public static function get(string $path, array $query = [], array $headers = ['Origin' => self::ORIGIN]): ResponseInterface
    {
        return self::client()->get($path, ['query' => $query, 'headers' => $headers]);
    }

    public static function options(string $path, array $headers = ['Origin' => self::ORIGIN]): ResponseInterface
    {
        return self::client()->request('OPTIONS', $path, ['headers' => $headers]);
    }

    private static function client(): Client
    {
        return self::$client ??= new Client([
            'base_uri' => getenv('APP_URL') ?: 'http://app:8080',
            'http_errors' => false,
            'allow_redirects' => false,
            'timeout' => 30,
        ]);
    }
}
