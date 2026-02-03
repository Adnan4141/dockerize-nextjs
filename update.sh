#!/bin/bash

# Update script for pulling latest code and redeploying
# Usage: ./update.sh

set -e

echo "🔄 Updating application..."

# Pull latest code (if using git)
if [ -d .git ]; then
    echo "📥 Pulling latest code..."
    git pull origin main || git pull origin master
fi

# Run deployment script
./deploy.sh
