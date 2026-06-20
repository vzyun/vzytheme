<?php
// Stub API for finance dashboard widgets (v2)
header('Content-Type: application/json');
$data = [
    'total' => 128530,
    'growth' => '+2.4%',
    'pending' => 3200,
    'pending_count' => 3,
    'month_income' => 15800,
    'month_growth' => '+12%'
];
echo json_encode($data);
?>