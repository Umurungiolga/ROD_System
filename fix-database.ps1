# Fix Database - Create Tables
Write-Host "Checking Backend Status and Creating Tables..." -ForegroundColor Cyan
Write-Host ""

# Check if backend is running
Write-Host "=== Backend Container Status ===" -ForegroundColor Yellow
docker-compose ps backend
Write-Host ""

# Check backend logs for errors
Write-Host "=== Backend Logs (Last 50 lines) ===" -ForegroundColor Yellow
docker-compose logs backend --tail=50
Write-Host ""

# Check if backend can connect to database
Write-Host "=== Testing Database Connection ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT version();"
Write-Host ""

# Restart backend to trigger table creation
Write-Host "=== Restarting Backend to Create Tables ===" -ForegroundColor Yellow
Write-Host "This will trigger Hibernate to create the tables..." -ForegroundColor Gray
docker-compose restart backend
Write-Host ""

Write-Host "Waiting 10 seconds for backend to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 10
Write-Host ""

# Check if tables were created
Write-Host "=== Checking if Tables Were Created ===" -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Done! Check the output above to see if tables were created." -ForegroundColor Green

