# ROD'S Car Company - Start Application Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ROD'S Car Company - Starting Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is running
Write-Host "Checking Docker..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Docker not found"
    }
    Write-Host "✓ Docker is installed: $dockerVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Docker is not installed or not running!" -ForegroundColor Red
    Write-Host "Please install Docker Desktop and start it, then try again." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Download Docker Desktop: https://www.docker.com/products/docker-desktop" -ForegroundColor Cyan
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if Docker daemon is running
Write-Host "Checking Docker daemon..." -ForegroundColor Yellow
try {
    docker ps 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Docker daemon not running"
    }
    Write-Host "✓ Docker daemon is running" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Docker Desktop is not running!" -ForegroundColor Red
    Write-Host "Please start Docker Desktop and wait for it to fully start, then try again." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Building and starting services..." -ForegroundColor Yellow
Write-Host "This may take a few minutes on first run..." -ForegroundColor Gray
Write-Host ""

# Stop any existing containers
Write-Host "Stopping any existing containers..." -ForegroundColor Gray
docker-compose down 2>&1 | Out-Null

# Build and start services
Write-Host "Building and starting services..." -ForegroundColor Yellow
docker-compose up -d --build

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ Application started successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "Waiting for services to be ready..." -ForegroundColor Yellow
    Start-Sleep -Seconds 10
    
    Write-Host ""
    Write-Host "📊 Service URLs:" -ForegroundColor Cyan
    Write-Host "   Frontend:    http://localhost:3000" -ForegroundColor White
    Write-Host "   Backend API: http://localhost:8080/api" -ForegroundColor White
    Write-Host "   Health Check: http://localhost:8080/api/health" -ForegroundColor White
    Write-Host ""
    
    Write-Host "🔐 Default Admin Login:" -ForegroundColor Cyan
    Write-Host "   Email:    admin@rodstcompany.com" -ForegroundColor White
    Write-Host "   Password: admin123" -ForegroundColor White
    Write-Host ""
    
    Write-Host "📝 Useful Commands:" -ForegroundColor Cyan
    Write-Host "   View logs:        docker-compose logs -f" -ForegroundColor Gray
    Write-Host "   View backend:     docker-compose logs -f backend" -ForegroundColor Gray
    Write-Host "   View frontend:    docker-compose logs -f frontend" -ForegroundColor Gray
    Write-Host "   Stop services:    docker-compose down" -ForegroundColor Gray
    Write-Host "   Restart services: docker-compose restart" -ForegroundColor Gray
    Write-Host "   Check status:     docker-compose ps" -ForegroundColor Gray
    Write-Host ""
    
    Write-Host "Checking service health..." -ForegroundColor Yellow
    Start-Sleep -Seconds 5
    
    # Check backend health
    try {
        $healthResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -TimeoutSec 5 -UseBasicParsing -ErrorAction SilentlyContinue
        if ($healthResponse.StatusCode -eq 200) {
            Write-Host "✓ Backend is healthy" -ForegroundColor Green
        }
    } catch {
        Write-Host "⚠ Backend is starting up... (may take 30-60 seconds)" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "Opening browser..." -ForegroundColor Yellow
    Start-Sleep -Seconds 2
    Start-Process "http://localhost:3000"
    
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "✗ ERROR: Failed to start services" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Troubleshooting:" -ForegroundColor Yellow
    Write-Host "1. Make sure Docker Desktop is running" -ForegroundColor Gray
    Write-Host "2. Check if ports 3000, 8080, and 5432 are available" -ForegroundColor Gray
    Write-Host "3. View logs: docker-compose logs" -ForegroundColor Gray
    Write-Host ""
}

Write-Host ""
Read-Host "Press Enter to exit"

