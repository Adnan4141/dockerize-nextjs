#!/bin/bash

# VPS Deployment Script for Next.js Application
# Usage: ./deploy.sh

set -e

echo "🚀 Starting deployment..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if .env.production exists
if [ ! -f .env.production ]; then
    echo -e "${YELLOW}⚠️  .env.production not found. Creating from .env.example...${NC}"
    if [ -f .env.example ]; then
        cp .env.example .env.production
        echo -e "${YELLOW}Please edit .env.production with your production values${NC}"
    else
        echo -e "${RED}❌ .env.example not found. Please create .env.production manually${NC}"
        exit 1
    fi
fi

# Stop existing containers
echo "🛑 Stopping existing containers..."
docker compose -f docker-compose.prod.yml down || true

# Remove old images (optional, uncomment if you want to clean up)
# echo "🧹 Cleaning up old images..."
# docker image prune -f

# Build and start containers
echo "🔨 Building and starting containers..."
docker compose -f docker-compose.prod.yml up -d --build

# Wait for health check
echo "⏳ Waiting for application to be healthy..."
sleep 10

# Check if container is running
if docker ps | grep -q nextjs-app; then
    echo -e "${GREEN}✅ Deployment successful!${NC}"
    echo -e "${GREEN}Application is running on port 80${NC}"
    echo ""
    echo "View logs with: docker compose -f docker-compose.prod.yml logs -f"
    echo "Stop application with: docker compose -f docker-compose.prod.yml down"
else
    echo -e "${RED}❌ Deployment failed. Check logs with: docker compose -f docker-compose.prod.yml logs${NC}"
    exit 1
fi
