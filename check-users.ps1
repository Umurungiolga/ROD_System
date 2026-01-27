# Quick script to check users in database
Write-Host "Connecting to database..." -ForegroundColor Cyan
Write-Host ""

docker-compose exec -T postgres psql -U postgres -d rodsdb -c "SELECT id, email, first_name, last_name, role, city FROM users ORDER BY id;"

Write-Host ""
Write-Host "Done!" -ForegroundColor Green

