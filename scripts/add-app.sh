#!/bin/bash

# Helper script to add new applications
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}📦 Gateway Glider - Add Application${NC}"
echo -e "${YELLOW}================================${NC}\n"

read -p "Application name (e.g., myapp): " APP_NAME
read -p "Container name: " CONTAINER_NAME
read -p "Container port: " CONTAINER_PORT
read -p "Path (e.g., /myapp): " APP_PATH

echo -e "\n${YELLOW}Adding configuration...${NC}"

# Add to nginx config
cat >> nginx/conf.d/default.conf << EOF

# ${APP_NAME} configuration
location ${APP_PATH} {
    proxy_pass http://${CONTAINER_NAME}:${CONTAINER_PORT};
    proxy_set_header Host \$host;
    proxy_set_header X-Real-IP \$remote_addr;
    proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto \$scheme;
    rewrite ^${APP_PATH}/?(.*)$ /\$1 break;
}
EOF

echo -e "${GREEN}✅ Configuration added to nginx/conf.d/default.conf${NC}"

# Restart nginx
echo -e "${YELLOW}🔄 Restarting nginx...${NC}"
docker-compose restart nginx

echo -e "${GREEN}✅ Done! Access your app at:${NC}"
echo -e "   Local: ${GREEN}http://localhost${APP_PATH}${NC}"
echo -e "   Public: Via your ngrok URL${APP_PATH}"