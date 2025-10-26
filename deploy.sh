#!/bin/bash
set -euo pipefail

# Simple Blue/Green toggle script
TROGGLE=${1:-status}

TEMPLATE="./nginx/nginx.template.conf"
DEFAULT="./nginx/default.conf"

function deploy_blue {
    echo "Deploying BLUE as active..."
    sed 's/# server green/server green/' $TEMPLATE | sed 's/server blue/# server blue/' > $DEFAULT
    docker compose up -d --build
    docker compose restart nginx
    echo "BLUE is now active."
}

function deploy_green {
    echo "Deploying GREEN as active..."
    sed 's/# server green/server green/' $TEMPLATE > $DEFAULT
    docker compose up -d --build
    docker compose restart nginx
    echo "GREEN is now active."
} 

function status {
    echo "Containers status:"
    docker ps
    echo ""
    echo "Current Nginx routing:"
    cat $DEFAULT
}

case "$TROGGLE" in
    blue)
        deploy_blue
        ;;
    green)
        deploy_green
        ;;
    status)
        status
        ;;
    *)
        echo "Usage: ./deploy.sh [blue|green|status]"
        exit 1
        ;;
esac