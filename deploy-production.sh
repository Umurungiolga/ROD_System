#!/bin/bash

# ROD'S Car Company - Production Deployment Script
# This script deploys the application to production with all necessary checks

set -e

echo "🚀 Starting Production Deployment for ROD'S Car Company..."
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker is not installed${NC}"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}❌ Docker Compose is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Prerequisites check passed${NC}"
echo ""

# Check for environment file
if [ ! -f ".env.production" ]; then
    echo -e "${YELLOW}⚠️  .env.production not found. Creating from template...${NC}"
    if [ -f "env.example" ]; then
        cp env.example .env.production
        echo -e "${YELLOW}⚠️  Please update .env.production with production values before continuing${NC}"
        exit 1
    else
        echo -e "${RED}❌ env.example not found${NC}"
        exit 1
    fi
fi

# Load environment variables
export $(cat .env.production | grep -v '^#' | xargs)

# Validate required environment variables
echo "🔍 Validating environment variables..."
REQUIRED_VARS=("POSTGRES_PASSWORD" "JWT_SECRET" "PRODUCTION_DOMAIN")
MISSING_VARS=()

for var in "${REQUIRED_VARS[@]}"; do
    if [ -z "${!var}" ] || [[ "${!var}" == *"CHANGE_ME"* ]]; then
        MISSING_VARS+=("$var")
    fi
done

if [ ${#MISSING_VARS[@]} -ne 0 ]; then
    echo -e "${RED}❌ Missing or invalid environment variables:${NC}"
    printf '%s\n' "${MISSING_VARS[@]}"
    exit 1
fi

echo -e "${GREEN}✅ Environment variables validated${NC}"
echo ""

# Backup existing database if it exists
if docker-compose ps postgres | grep -q "Up"; then
    echo "💾 Creating database backup..."
    BACKUP_FILE="backup_$(date +%Y%m%d_%H%M%S).sql"
    docker-compose exec -T postgres pg_dump -U postgres rodsdb > "backups/$BACKUP_FILE" 2>/dev/null || mkdir -p backups && docker-compose exec -T postgres pg_dump -U postgres rodsdb > "backups/$BACKUP_FILE"
    echo -e "${GREEN}✅ Backup created: backups/$BACKUP_FILE${NC}"
    echo ""
fi

# Build and start services
echo "🏗️  Building and starting services..."
docker-compose -f docker-compose.prod.yml up -d --build

echo ""
echo "⏳ Waiting for services to be healthy..."
sleep 10

# Health checks
echo "🏥 Running health checks..."
MAX_RETRIES=30
RETRY_COUNT=0

while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    if curl -f http://localhost:8080/api/health > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Backend is healthy${NC}"
        break
    fi
    
    RETRY_COUNT=$((RETRY_COUNT + 1))
    echo "⏳ Waiting for backend... ($RETRY_COUNT/$MAX_RETRIES)"
    sleep 2
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
    echo -e "${RED}❌ Backend health check failed${NC}"
    echo "📋 Checking logs..."
    docker-compose logs backend --tail=50
    exit 1
fi

# Run database migrations (if using Flyway)
if [ -d "backend/src/main/resources/db/migration" ]; then
    echo "🔄 Running database migrations..."
    docker-compose exec -T backend ./mvnw flyway:migrate || echo "⚠️  Flyway not configured, skipping migrations"
fi

echo ""
echo -e "${GREEN}✅ Deployment completed successfully!${NC}"
echo ""
echo "📊 Service URLs:"
echo "   - Frontend: ${FRONTEND_URL:-http://localhost:3000}"
echo "   - Backend API: ${BACKEND_URL:-http://localhost:8080}/api"
echo "   - Database: localhost:5432"
echo ""
echo "📝 Useful commands:"
echo "   - View logs: docker-compose -f docker-compose.prod.yml logs -f"
echo "   - Stop services: docker-compose -f docker-compose.prod.yml down"
echo "   - Restart services: docker-compose -f docker-compose.prod.yml restart"
echo ""

