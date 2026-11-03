<?php

namespace Tests\Support;

/**
 * An extension submission body, loaded from tests/fixtures/payloads/<name>.json and varied per test.
 * Immutable: every modifier returns a copy. Values stay strings, as the extension's jQuery-style
 * param() encoding sends them ("true"/"false", never PHP booleans).
 */
final class Payload
{
    private function __construct(private readonly array $data) {}

    public static function fixture(string $name): self
    {
        $path = dirname(__DIR__) . "/fixtures/payloads/$name.json";

        return new self(json_decode(file_get_contents($path), true, flags: JSON_THROW_ON_ERROR));
    }

    /** Set a value at a dot path such as "hunt_details.hunt_type"; intermediate arrays are created. */
    public function set(string $dotPath, mixed $value): self
    {
        $data = $this->data;
        $node = &$data;
        foreach (explode('.', $dotPath) as $key) {
            if (! is_array($node)) {
                $node = [];
            }
            $node = &$node[$key];
        }
        $node = $value;
        unset($node);

        return new self($data);
    }

    /** Remove the key at a dot path, so the field is not sent at all. */
    public function without(string $dotPath): self
    {
        $data = $this->data;
        $keys = explode('.', $dotPath);
        $last = array_pop($keys);
        $node = &$data;
        foreach ($keys as $key) {
            if (! isset($node[$key]) || ! is_array($node[$key])) {
                return new self($data);
            }
            $node = &$node[$key];
        }
        unset($node[$last]);
        unset($node);

        return new self($data);
    }

    /** entry_timestamp = now + $offsetSeconds (negative = in the past). */
    public function at(int $offsetSeconds): self
    {
        return $this->set('entry_timestamp', (string) (time() + $offsetSeconds));
    }

    public function forUser(string $hash): self
    {
        return $this->set('hunter_id_hash', $hash);
    }

    public function get(string $dotPath): mixed
    {
        $node = $this->data;
        foreach (explode('.', $dotPath) as $key) {
            if (! is_array($node) || ! array_key_exists($key, $node)) {
                return null;
            }
            $node = $node[$key];
        }

        return $node;
    }

    public function toArray(): array
    {
        return $this->data;
    }
}
