# ROD'S Car Company - Production Deployment Script for Windows
# This script deploys the application to production with all necessary checks

$ErrorActionPreference = "Stop"

Write-Host "🚀 Starting Production Deployment for ROD'S Car Company..." -ForegroundColor Cyan
Write-Host ""

# Check prerequisites
Write-Host "📋 Checking prerequisites..." -ForegroundColor Yellow

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker is not installed" -ForegroundColor Red
    exit 1
}

if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker Compose is not installed" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Prerequisites check passed" -ForegroundColor Green
Write-Host ""

# Check for environment file
if (-not (Test-Path ".env.production")) {
    Write-Host "⚠️  .env.production not found. Creating from template..." -ForegroundColor Yellow
    if (Test-Path "env.example") {
        Copy-Item "env.example" ".env.production"
        Write-Host "⚠️  Please update .env.production with production values before continuing" -ForegroundColor Yellow
        exit 1
    } else {
        Write-Host "❌ env.example not found" -ForegroundColor Red
        exit 1
    }
}

# Load environment variables from .env.production
$envVars = Get-Content ".env.production" | Where-Object { $_ -notmatch '^\s*#' -and $_ -match '=' }
foreach ($line in $envVars) {
    $parts = $line -split '=', 2
    if ($parts.Length -eq 2) {
        $key = $parts[0].Trim()
        $value = $parts[1].Trim()
        [Environment]::SetEnvironmentVariable($key, $value, "Process")
    }
}

# Validate required environment variables
Write-Host "🔍 Validating environment variables..." -ForegroundColor Yellow
$requiredVars = @("POSTGRES_PASSWORD", "JWT_SECRET", "PRODUCTION_DOMAIN")
$missingVars = @()

foreach ($var in $requiredVars) {
    $value = [Environment]::GetEnvironmentVariable($var, "Process")
    if ([string]::IsNullOrEmpty($value) -or $value -match "CHANGE_ME") {
        $missingVars += $var
    }
}

if ($missingVars.Count -gt 0) {
    Write-Host "❌ Missing or invalid environment variables:" -ForegroundColor Red
    $missingVars | ForEach-Object { Write-Host "   - $_" -ForegroundColor Red }
    exit 1
}

Write-Host "✅ Environment variables validated" -ForegroundColor Green
Write-Host ""

# Backup existing database if it exists
$postgresRunning = docker-compose ps postgres 2>&1 | Select-String "Up"
if ($postgresRunning) {
    Write-Host "💾 Creating database backup..." -ForegroundColor Yellow
    $backupFile = "backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').sql"
    if (-not (Test-Path "backups")) {
        New-Item -ItemType Directory -Path "backups" | Out-Null
    }
    docker-compose exec -T postgres pg_dump -U postgres rodsdb > "backups\$backupFile"
    Write-Host "✅ Backup created: backups\$backupFile" -ForegroundColor Green
    Write-Host ""
}

# Build and start services
Write-Host "🏗️  Building and starting services..." -ForegroundColor Yellow
docker-compose -f docker-compose.prod.yml up -d --build

Write-Host ""
Write-Host "⏳ Waiting for services to be healthy..." -ForegroundColor Gray
Start-Sleep -Seconds 10

# Health checks
Write-Host "🏥 Running health checks..." -ForegroundColor Yellow
$maxRetries = 30
$retryCount = 0
$healthy = $false

while ($retryCount -lt $maxRetries) {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -Method Get -TimeoutSec 2 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host "✅ Backend is healthy" -ForegroundColor Green
            $healthy = $true
            break
        }
    } catch {
        # Continue retrying
    }
    
    $retryCount++
    Write-Host "⏳ Waiting for backend... ($retryCount/$maxRetries)" -ForegroundColor Gray
    Start-Sleep -Seconds 2
}

if (-not $healthy) {
    Write-Host "❌ Backend health check failed" -ForegroundColor Red
    Write-Host "📋 Checking logs..." -ForegroundColor Yellow
    docker-compose logs backend --tail=50
    exit 1
}

Write-Host ""
Write-Host "✅ Deployment completed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📊 Service URLs:" -ForegroundColor Cyan
Write-Host "   - Frontend: $env:FRONTEND_URL (or http://localhost:3000)"
Write-Host "   - Backend API: $env:BACKEND_URL (or http://localhost:8080)/api"
Write-Host "   - Database: localhost:5432"
Write-Host ""
Write-Host "📝 Useful commands:" -ForegroundColor Cyan
Write-Host "   - View logs: docker-compose -f docker-compose.prod.yml logs -f"
Write-Host "   - Stop services: docker-compose -f docker-compose.prod.yml down"
Write-Host "   - Restart services: docker-compose -f docker-compose.prod.yml restart"
Write-Host ""

