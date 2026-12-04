#!/bin/sh
echo "[Startup] Starting Zenvora Digital Bridge Microservice on port 4002..."
cd /app/bridge-service && BRIDGE_PORT=4002 node dist/server.js &

echo "[Startup] Starting Nginx on port 80..."
exec nginx -g "daemon off;"
