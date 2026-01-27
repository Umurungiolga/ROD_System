# Check All Tables and Backend Status
Write-Host "=== All Tables in Database ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "=== Checking for 'users' table (case-insensitive) ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' AND table_name LIKE '%user%';"
Write-Host ""

Write-Host "=== Checking for 'purchases' table ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' AND table_name LIKE '%purchase%';"
Write-Host ""

Write-Host "=== Backend Logs (checking for errors) ===" -ForegroundColor Yellow
docker-compose logs backend --tail=100 | Select-String -Pattern "user|User|purchase|Purchase|error|Error|Exception|Failed" -Context 2
Write-Host ""

Write-Host "=== Backend Container Status ===" -ForegroundColor Yellow
docker-compose ps backend
Write-Host ""

