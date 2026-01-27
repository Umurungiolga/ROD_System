# Apply Database Schema
Write-Host "Creating Missing Tables..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Applying schema from create-missing-tables.sql..." -ForegroundColor Yellow
Get-Content create-missing-tables.sql | docker-compose exec -T postgres psql -U postgres -d rodsdb
Write-Host ""

Write-Host "Checking all tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Checking users table structure..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\d users"
Write-Host ""

Write-Host "Done! Tables should now exist." -ForegroundColor Green

