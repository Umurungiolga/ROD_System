# Create Database Tables by Restarting Backend
Write-Host "Creating Database Tables..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Checking current tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Step 2: Checking backend logs..." -ForegroundColor Yellow
docker-compose logs backend --tail=20
Write-Host ""

Write-Host "Step 3: Restarting backend to create tables..." -ForegroundColor Yellow
docker-compose restart backend
Write-Host "Waiting 15 seconds for backend to start and create tables..." -ForegroundColor Gray
Start-Sleep -Seconds 15
Write-Host ""

Write-Host "Step 4: Checking if tables were created..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Step 5: Checking users table..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT COUNT(*) FROM users;"
Write-Host ""

Write-Host "Done! If you see tables listed, they were created successfully." -ForegroundColor Green

