<?php

namespace Tests\Support;

use PDO;

/** Direct database access for arranging state and asserting side effects. */
final class Db
{
    /** @var array<string, PDO> */
    private static array $pdo = [];

    public static function pdo(string $schema): PDO
    {
        return self::$pdo[$schema] ??= new PDO(
            'mysql:host=' . (getenv('DB_HOST') ?: 'mysql') . ";port=3306;dbname=$schema;charset=utf8mb4",
            'root',
            'test',
            [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC],
        );
    }

    public static function rows(string $schema, string $sql, array $params = []): array
    {
        $query = self::pdo($schema)->prepare($sql);
        $query->execute($params);

        return $query->fetchAll();
    }

    /** Equality AND-ed over $where; a null value matches IS NULL. */
    public static function count(string $schema, string $table, array $where = []): int
    {
        [$clause, $params] = self::where($where);

        return (int) self::rows($schema, "SELECT COUNT(*) AS n FROM `$table`$clause", $params)[0]['n'];
    }

    public static function insert(string $schema, string $table, array $row): int
    {
        $columns = implode(', ', array_map(fn ($c) => "`$c`", array_keys($row)));
        $marks = implode(', ', array_fill(0, count($row), '?'));
        self::pdo($schema)->prepare("INSERT INTO `$table` ($columns) VALUES ($marks)")->execute(array_values($row));

        return (int) self::pdo($schema)->lastInsertId();
    }

    private static function where(array $where): array
    {
        if ($where === []) {
            return ['', []];
        }
        $parts = [];
        $params = [];
        foreach ($where as $column => $value) {
            if ($value === null) {
                $parts[] = "`$column` IS NULL";
            } else {
                $parts[] = "`$column` = ?";
                $params[] = $value;
            }
        }

        return [' WHERE ' . implode(' AND ', $parts), $params];
    }
}
