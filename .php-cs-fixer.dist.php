<?php

// One-time reformat of the legacy code (Phase 0, PR 7); CI enforces it with --dry-run afterwards.
// The contract suite must pass unchanged after any change to these rules.

$finder = PhpCsFixer\Finder::create()
    ->in([__DIR__ . '/public', __DIR__ . '/tests'])
    ->append([__DIR__ . '/cleanup-redis.php', __DIR__ . '/reset_tracker.php', __DIR__ . '/insert_gold_values.php'])
    ->exclude(['.pest'])
    ->name('*.php');

return (new PhpCsFixer\Config())
    ->setRules([
        '@PER-CS' => true,
    ])
    ->setRiskyAllowed(false)
    ->setFinder($finder);
