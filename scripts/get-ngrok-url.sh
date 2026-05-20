#!/bin/bash

# Get ngrok public URL
NGROK_URL=$(curl -s http://localhost:4040/api/tunnels | python3 -c "import sys, json; print(json.load(sys.stdin)['tunnels'][0]['public_url'])" 2>/dev/null)

if [ -n "$NGROK_URL" ]; then
    echo "🌐 Public URL: $NGROK_URL"
else
    echo "❌ ngrok not running or not ready yet"
    echo "Check dashboard: http://localhost:4040"
fi