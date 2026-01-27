# Diagnose Backend Issues
Write-Host "=== Backend Diagnosis ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "1. Container Status:" -ForegroundColor Yellow
docker-compose ps backend
Write-Host ""

Write-Host "2. Recent Backend Logs (Last 100 lines):" -ForegroundColor Yellow
docker-compose logs backend --tail=100
Write-Host ""

Write-Host "3. Checking for 'Started CarCompanyApplication':" -ForegroundColor Yellow
docker-compose logs backend | Select-String -Pattern "Started CarCompanyApplication"
Write-Host ""

Write-Host "4. Checking for Hibernate table creation:" -ForegroundColor Yellow
docker-compose logs backend | Select-String -Pattern "create table|Hibernate|users|purchases" -Context 1
Write-Host ""

Write-Host "5. Checking for errors:" -ForegroundColor Yellow
docker-compose logs backend | Select-String -Pattern "error|Error|ERROR|exception|Exception|Failed|failed" -Context 2
Write-Host ""

Write-Host "6. Testing if backend responds:" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/api/cars" -Method GET -TimeoutSec 5
    Write-Host "✅ Backend is responding" -ForegroundColor Green
} catch {
    Write-Host "❌ Backend is NOT responding: $($_.Exception.Message)" -ForegroundColor Red
}
Write-Host ""

Write-Host "Done!" -ForegroundColor Green
