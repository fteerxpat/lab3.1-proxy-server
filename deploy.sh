#!/bin/bash
set -e

echo "==========================================="
echo "  Deploying Application"
echo "==========================================="

echo "Stopping existing containers..."
docker-compose down

echo ""
echo "Starting application..."
docker-compose up -d

echo ""
echo "Deployment successful!"
echo "Services accessible at:"
echo "  - Frontend/API: http://localhost"
docker-compose ps
