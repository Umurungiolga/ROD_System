# Check Database Tables
Write-Host "Checking Database..." -ForegroundColor Cyan
Write-Host ""

Write-Host "=== All Tables in Database ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "=== Backend Logs (checking for table creation) ===" -ForegroundColor Yellow
docker-compose logs backend --tail=50 | Select-String -Pattern "Hibernate|table|schema|error|Error|Exception" -Context 1
Write-Host ""

Write-Host "=== Backend Status ===" -ForegroundColor Yellow
docker-compose ps backend
Write-Host ""

Write-Host "Done!" -ForegroundColor Green

