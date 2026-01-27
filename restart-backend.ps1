# Restart Backend to Create Missing Tables
Write-Host "Restarting Backend to Create Missing Tables..." -ForegroundColor Cyan
Write-Host ""

Write-Host "1. Stopping backend..." -ForegroundColor Yellow
docker-compose stop backend
Start-Sleep -Seconds 2
Write-Host ""

Write-Host "2. Starting backend..." -ForegroundColor Yellow
docker-compose up -d backend
Write-Host ""

Write-Host "3. Waiting 20 seconds for backend to start and create tables..." -ForegroundColor Gray
Start-Sleep -Seconds 20
Write-Host ""

Write-Host "4. Checking all tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;"
Write-Host ""

Write-Host "5. Checking backend logs for 'Started CarCompanyApplication'..." -ForegroundColor Yellow
docker-compose logs backend --tail=10
Write-Host ""

Write-Host "Done! If you see 'users' and 'purchases' tables, they were created successfully." -ForegroundColor Green

