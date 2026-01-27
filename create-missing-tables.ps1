# Create Missing Tables Manually
Write-Host "Creating Missing Tables..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Creating users table..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "CREATE TABLE IF NOT EXISTS users (id BIGSERIAL PRIMARY KEY, email VARCHAR(255) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL, first_name VARCHAR(255), last_name VARCHAR(255), phone VARCHAR(255), address VARCHAR(255), city VARCHAR(255), role VARCHAR(50) NOT NULL DEFAULT 'CUSTOMER');"
Write-Host ""

Write-Host "Step 2: Creating purchases table..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "CREATE TABLE IF NOT EXISTS purchases (id BIGSERIAL PRIMARY KEY, car_id BIGINT NOT NULL, user_id BIGINT NOT NULL, price DOUBLE PRECISION NOT NULL, status VARCHAR(50) NOT NULL DEFAULT 'PENDING', purchase_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, payment_method VARCHAR(255), notes TEXT, CONSTRAINT fk_purchase_car FOREIGN KEY (car_id) REFERENCES car(id), CONSTRAINT fk_purchase_user FOREIGN KEY (user_id) REFERENCES users(id));"
Write-Host ""

Write-Host "Step 3: Creating indexes..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);"
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "CREATE INDEX IF NOT EXISTS idx_purchases_user_id ON purchases(user_id);"
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "CREATE INDEX IF NOT EXISTS idx_purchases_car_id ON purchases(car_id);"
Write-Host ""

Write-Host "Step 4: Verifying tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Step 5: Restarting backend to sync with new tables..." -ForegroundColor Yellow
docker-compose restart backend
Write-Host ""

Write-Host "Done! Tables should now exist." -ForegroundColor Green


