<?php
// ONE-TIME import of gymsync.sql into the Railway MySQL. Delete this file after use.
declare(strict_types=1);

require_once __DIR__ . '/config/config.php';

header('Content-Type: text/plain');
$token = getenv('IMPORT_TOKEN') ?: '';
if ($token === '' || !hash_equals($token, (string) ($_GET['token'] ?? ''))) {
    http_response_code(403);
    exit("forbidden\n");
}

$pdo = new PDO(
    'mysql:host=' . DB_HOST . ';port=' . DB_PORT . ';dbname=' . DB_NAME . ';charset=utf8mb4',
    DB_USER,
    DB_PASS,
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_EMULATE_PREPARES => true]
);

$hasUsers = $pdo->query("SHOW TABLES LIKE 'users'")->fetchColumn();
if ($hasUsers && (int) $pdo->query('SELECT COUNT(*) FROM users')->fetchColumn() > 0) {
    exit("refused: users table already has data\n");
}

$pdo->exec('SET FOREIGN_KEY_CHECKS=0');
foreach ($pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN) as $table) {
    $pdo->exec('DROP TABLE `' . str_replace('`', '', $table) . '`');
}
$pdo->exec('SET FOREIGN_KEY_CHECKS=1');

$pdo->exec(file_get_contents(__DIR__ . '/gymsync.sql'));
// exec() of a multi-statement string only reports the first; drain the rest.
echo "done\n";
foreach ($pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN) as $table) {
    echo $table . ': ' . $pdo->query('SELECT COUNT(*) FROM `' . $table . '`')->fetchColumn() . "\n";
}
