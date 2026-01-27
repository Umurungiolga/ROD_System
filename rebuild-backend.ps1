# Rebuild Backend to Create All Tables
Write-Host "Rebuilding Backend..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Stopping backend..." -ForegroundColor Yellow
docker-compose stop backend
Write-Host ""

Write-Host "Step 2: Removing old backend container..." -ForegroundColor Yellow
docker-compose rm -f backend
Write-Host ""

Write-Host "Step 3: Rebuilding backend (this may take a few minutes)..." -ForegroundColor Yellow
docker-compose build --no-cache backend
Write-Host ""

Write-Host "Step 4: Starting backend..." -ForegroundColor Yellow
docker-compose up -d backend
Write-Host ""

Write-Host "Step 5: Waiting 30 seconds for backend to fully start and create tables..." -ForegroundColor Gray
Start-Sleep -Seconds 30
Write-Host ""

Write-Host "Step 6: Checking backend logs..." -ForegroundColor Yellow
docker-compose logs backend --tail=30
Write-Host ""

Write-Host "Step 7: Checking all tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;"
Write-Host ""

Write-Host "Done! Check if 'users' and 'purchases' tables were created." -ForegroundColor Green


