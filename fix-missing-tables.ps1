# Fix Missing Tables
Write-Host "Fixing Missing Tables..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Current tables:" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Checking backend logs for errors..." -ForegroundColor Yellow
docker-compose logs backend --tail=100
Write-Host ""

Write-Host "Stopping backend..." -ForegroundColor Yellow
docker-compose stop backend
Write-Host ""

Write-Host "Starting backend (this will create missing tables)..." -ForegroundColor Yellow
docker-compose up -d backend
Write-Host ""

Write-Host "Waiting 20 seconds for backend to start and create tables..." -ForegroundColor Gray
Start-Sleep -Seconds 20
Write-Host ""

Write-Host "Checking tables again..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Checking if users table exists..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;"
Write-Host ""

Write-Host "Done!" -ForegroundColor Green

