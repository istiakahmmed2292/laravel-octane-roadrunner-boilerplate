# Laravel Octane Performance Test Script
# Run this to compare regular PHP vs Octane performance

Write-Host "=== Laravel Performance Test ===" -ForegroundColor Cyan
Write-Host ""

# Test regular Laravel serve
Write-Host "Testing regular PHP (artisan serve)..." -ForegroundColor Yellow
$regularTimes = @()
for ($i = 1; $i -le 10; $i++) {
    $time = Measure-Command {
        Invoke-WebRequest -Uri "http://127.0.0.1:8001/performance-test" -UseBasicParsing -ErrorAction SilentlyContinue
    }
    $regularTimes += $time.TotalMilliseconds
    Write-Host "  Request $i : $([math]::Round($time.TotalMilliseconds, 2)) ms"
}

$avgRegular = ($regularTimes | Measure-Object -Average).Average
Write-Host ""
Write-Host "Average Time (Regular PHP): $([math]::Round($avgRegular, 2)) ms" -ForegroundColor Green
Write-Host ""

# If Octane is running on different port, uncomment and modify:
# Write-Host "Testing with Octane (RoadRunner)..." -ForegroundColor Yellow
# $octaneTimes = @()
# for ($i = 1; $i -le 10; $i++) {
#     $time = Measure-Command {
#         Invoke-WebRequest -Uri "http://127.0.0.1:8000/performance-test" -UseBasicParsing
#     }
#     $octaneTimes += $time.TotalMilliseconds
#     Write-Host "  Request $i : $([math]::Round($time.TotalMilliseconds, 2)) ms"
# }
# $avgOctane = ($octaneTimes | Measure-Object -Average).Average
# Write-Host ""
# Write-Host "Average Time (Octane): $([math]::Round($avgOctane, 2)) ms" -ForegroundColor Green
# $improvement = (($avgRegular - $avgOctane) / $avgRegular) * 100
# Write-Host "Performance Improvement: $([math]::Round($improvement, 2))%" -ForegroundColor Cyan
