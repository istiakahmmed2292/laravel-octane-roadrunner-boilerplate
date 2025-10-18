<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Http\Request;

Route::get('/', function () {
    return view('welcome');
});

// Test route to verify Octane is running
Route::get('/octane-test', function (Request $request) {
    return response()->json([
        'message' => 'Laravel Octane is working!',
        'server' => config('octane.server'),
        'timestamp' => now()->toDateTimeString(),
        'request_id' => $request->header('X-Request-ID', 'N/A'),
        'memory_usage' => round(memory_get_usage() / 1024 / 1024, 2) . ' MB',
        'peak_memory' => round(memory_get_peak_usage() / 1024 / 1024, 2) . ' MB',
    ]);
});

// Performance test route
Route::get('/performance-test', function () {
    $start = microtime(true);
    
    // Simulate some work
    $result = [];
    for ($i = 0; $i < 1000; $i++) {
        $result[] = [
            'id' => $i,
            'name' => 'Item ' . $i,
            'value' => rand(1, 100)
        ];
    }
    
    $duration = round((microtime(true) - $start) * 1000, 2);
    
    return response()->json([
        'message' => 'Performance test completed',
        'items_generated' => count($result),
        'duration_ms' => $duration,
        'memory_used' => round(memory_get_usage() / 1024 / 1024, 2) . ' MB',
    ]);
});
