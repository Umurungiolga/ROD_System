# Quick Fix - Create Missing Tables
Write-Host "Creating Missing Tables..." -ForegroundColor Cyan
Write-Host ""

# Create users table
Write-Host "Creating users table..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c @"
CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(255),
    role VARCHAR(50) NOT NULL DEFAULT 'CUSTOMER'
);
"@
Write-Host ""

# Create purchases table
Write-Host "Creating purchases table..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c @"
CREATE TABLE IF NOT EXISTS purchases (
    id BIGSERIAL PRIMARY KEY,
    car_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    price DOUBLE PRECISION NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    purchase_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(255),
    notes TEXT,
    CONSTRAINT fk_purchase_car FOREIGN KEY (car_id) REFERENCES car(id),
    CONSTRAINT fk_purchase_user FOREIGN KEY (user_id) REFERENCES users(id)
);
"@
Write-Host ""

# Verify tables
Write-Host "Verifying tables..." -ForegroundColor Yellow
docker-compose exec -T postgres psql -U postgres -d rodsdb -c "\dt"
Write-Host ""

Write-Host "Done! Tables should now exist." -ForegroundColor Green

