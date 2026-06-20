<?php
// Simple stub for theme customization persistence (v2)
// Expected methods: GET - return saved config JSON; POST - save config JSON.
header('Content-Type: application/json');
$storageFile = __DIR__.'/../../storage/theme_custom.json';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = file_get_contents('php://input');
    if ($data) {
        file_put_contents($storageFile, $data);
        echo json_encode(['status'=>'ok','msg'=>'Settings saved']);
        exit;
    }
    http_response_code(400);
    echo json_encode(['status'=>'error','msg'=>'No data']);
    exit;
}
// GET
if (file_exists($storageFile)) {
    echo file_get_contents($storageFile);
} else {
    echo json_encode([]);
}
?>