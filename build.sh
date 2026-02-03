#!/bin/bash
set -e

echo "==========================================="
echo "  Building Frontend and Docker Images"
echo "  Step 1: Building Frontend (Quasar)"
echo "==========================================="

cd frontend
npm install
npm run build
cd ..

echo ""
echo "==========================================="
echo "  Step 2: Building Backend Image"
echo "==========================================="

docker-compose build

echo ""
echo "==========================================="
echo "  Build Complete Successfully!"
echo "==========================================="
