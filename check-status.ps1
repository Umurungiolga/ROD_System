# Check Application Status
Write-Host "Checking Application Status..." -ForegroundColor Cyan
Write-Host ""

# Check Docker containers
Write-Host "=== Docker Containers ===" -ForegroundColor Yellow
docker-compose ps
Write-Host ""

# Check if backend is responding
Write-Host "=== Backend Health Check ===" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/api/cars" -Method GET -TimeoutSec 5
    Write-Host "✅ Backend is RUNNING on http://localhost:8080" -ForegroundColor Green
    Write-Host "Status Code: $($response.StatusCode)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Backend is NOT responding" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
Write-Host ""

# Check if frontend is responding
Write-Host "=== Frontend Health Check ===" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000" -Method GET -TimeoutSec 5
    Write-Host "✅ Frontend is RUNNING on http://localhost:3000" -ForegroundColor Green
    Write-Host "Status Code: $($response.StatusCode)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Frontend is NOT responding" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
Write-Host ""

# Check backend logs for errors
Write-Host "=== Recent Backend Logs (last 10 lines) ===" -ForegroundColor Yellow
docker-compose logs backend --tail=10
Write-Host ""

Write-Host "Done!" -ForegroundColor Green

