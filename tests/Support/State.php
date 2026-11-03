<?php

namespace Tests\Support;

use Predis\Client;

/** Resets and inspects everything a legacy request can mutate. */
final class State
{
    private const STATE_DIR = '/state';

    /** Tables intake writes to; truncated and re-seeded before every test. */
    private const MUTABLE = [
        'mhhunthelper' => ['hunts', 'hunt_stage', 'hunt_loot', 'hunt_pillages', 'hunt_details', 'hunt_aura',
            'hd_claw_shot_city', 'users', 'rejections', 'rh_hint_submissions', 'rh_hints', 'rh_tracker'],
        'mhmapspotter' => ['map_records', 'map_mice'],
        'mhconverter' => ['entries', 'convertible_item'],
    ];

    private const JSON_FILES = ['tracker', 'rejections', 'errors'];

    private static ?Client $redis = null;

    public static function reset(): void
    {
        foreach (self::MUTABLE as $schema => $tables) {
            $pdo = Db::pdo($schema);
            // DELETE, not TRUNCATE: TRUNCATE is DDL and costs ~100 ms per table on InnoDB.
            // Auto-increment ids therefore keep growing across tests; never assert on them.
            $pdo->exec('SET FOREIGN_KEY_CHECKS=0');
            foreach ($tables as $table) {
                $pdo->exec("DELETE FROM `$table`");
            }
            $pdo->exec('SET FOREIGN_KEY_CHECKS=1');
        }

        // Catalog rows created by intake (new traps, mice, stages…) sit above the loaded baseline.
        foreach (Db::rows('fixture_meta', 'SELECT schema_name, table_name, max_id FROM catalog_baseline') as $b) {
            Db::pdo($b['schema_name'])->prepare("DELETE FROM `{$b['table_name']}` WHERE id > ?")->execute([$b['max_id']]);
        }

        foreach (array_keys(self::MUTABLE) as $schema) {
            Db::pdo($schema)->exec(file_get_contents(dirname(__DIR__) . "/fixtures/seed/$schema.sql"));
        }

        self::redis()->flushdb();

        foreach (self::JSON_FILES as $name) {
            if (file_exists(self::path("$name.json"))) {
                unlink(self::path("$name.json"));
            }
        }
        foreach (['giveaway.log', 'php-error.log'] as $log) {
            if (file_exists(self::path($log))) {
                file_put_contents(self::path($log), '');
            }
        }
    }

    public static function writeJson(string $name, array|object $data): void
    {
        self::assertJsonName($name);
        file_put_contents(self::path("$name.json"), json_encode($data));
    }

    /** Write arbitrary bytes (e.g. corrupt JSON) to a legacy JSON state file. */
    public static function writeRaw(string $name, string $contents): void
    {
        self::assertJsonName($name);
        file_put_contents(self::path("$name.json"), $contents);
    }

    public static function readJson(string $name): ?array
    {
        self::assertJsonName($name);
        $path = self::path("$name.json");

        return file_exists($path) ? json_decode(file_get_contents($path), true) : null;
    }

    /** @return list<array<string, string>> query parameters of each giveaway call, in order */
    public static function giveawayRequests(): array
    {
        $path = self::path('giveaway.log');
        if (! file_exists($path)) {
            return [];
        }
        $lines = array_filter(explode("\n", file_get_contents($path)));

        return array_values(array_map(fn ($line) => json_decode($line, true), $lines));
    }

    /** The legacy app's PHP error log since the last reset. */
    public static function errorLog(): string
    {
        $path = self::path('php-error.log');

        return file_exists($path) ? file_get_contents($path) : '';
    }

    public static function redis(): Client
    {
        return self::$redis ??= new Client(['host' => getenv('REDIS_HOST') ?: 'app', 'port' => 6379]);
    }

    private static function path(string $file): string
    {
        return self::STATE_DIR . '/' . $file;
    }

    private static function assertJsonName(string $name): void
    {
        if (! in_array($name, self::JSON_FILES, true)) {
            throw new \InvalidArgumentException("Unknown legacy JSON file: $name");
        }
    }
}
