#!/bin/bash

# ROD'S Car Company - Deployment Script
# This script helps you deploy the application using Docker Compose

set -e

echo "🚀 Deploying ROD'S Car Company..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Ask for environment
echo "Select deployment environment:"
echo "1) Local Development (with hot reload)"
echo "2) Production"
read -p "Enter choice [1-2]: " choice

case $choice in
    1)
        echo "📦 Building and starting development containers..."
        docker-compose up -d --build
        ;;
    2)
        echo "📦 Building and starting production containers..."
        read -p "Enter PostgreSQL password (default: empty): " db_password
        export POSTGRES_PASSWORD=${db_password:-}
        docker-compose -f docker-compose.prod.yml up -d --build
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "✅ Deployment complete!"
echo ""
echo "📊 Service URLs:"
echo "   - Frontend: http://localhost:3000"
echo "   - Backend API: http://localhost:8080/api"
echo "   - Database: localhost:5432"
echo ""
echo "📝 Useful commands:"
echo "   - View logs: docker-compose logs -f"
echo "   - Stop services: docker-compose down"
echo "   - Restart services: docker-compose restart"
echo ""

