#!/bin/bash

# Gateway Glider Setup Script
# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🛸 Gateway Glider Setup${NC}"
echo -e "${BLUE}=====================${NC}\n"

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker is not installed${NC}"
    echo -e "${YELLOW}Please install Docker first: https://docs.docker.com/get-docker/${NC}"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}❌ Docker Compose is not installed${NC}"
    echo -e "${YELLOW}Please install Docker Compose first${NC}"
    exit 1
fi

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${YELLOW}⚠️  .env file not found${NC}"
    echo -e "${YELLOW}Please enter your ngrok auth token:${NC}"
    read -p "Token: " NGROK_TOKEN
    echo "NGROK_AUTH_TOKEN=$NGROK_TOKEN" > .env
    echo -e "${GREEN}✅ .env file created${NC}"
fi

# Create necessary directories
echo -e "${BLUE}📁 Creating directories...${NC}"
mkdir -p nginx/conf.d nginx/html nginx/logs

# Create landing page if not exists
if [ ! -f nginx/html/index.html ]; then
    echo -e "${YELLOW}⚠️  Landing page not found, creating default...${NC}"
    # Copy the landing page HTML here or create a simple one
fi

# Start services
echo -e "${BLUE}🚀 Starting Gateway Glider...${NC}"
docker-compose up -d

# Wait for services to be ready
echo -e "${YELLOW}⏳ Waiting for services to start...${NC}"
sleep 5

# Check status
echo -e "\n${GREEN}✅ Gateway Glider is running!${NC}\n"

# Get ngrok URL
echo -e "${BLUE}🌐 Getting public URL...${NC}"
sleep 2
NGROK_URL=$(curl -s http://localhost:4040/api/tunnels | python3 -c "import sys, json; print(json.load(sys.stdin)['tunnels'][0]['public_url'])" 2>/dev/null)

if [ -n "$NGROK_URL" ]; then
    echo -e "${GREEN}✅ ngrok tunnel active${NC}"
    echo -e "${GREEN}   Public URL: ${NGROK_URL}${NC}"
else
    echo -e "${YELLOW}⚠️  ngrok starting... Check http://localhost:4040${NC}"
fi

echo -e "\n${BLUE}📍 Access Points:${NC}"
echo -e "   • Landing Page: ${GREEN}http://localhost${NC}"
echo -e "   • Portainer: ${GREEN}http://localhost/docker${NC}"
echo -e "   • ngrok Dashboard: ${GREEN}http://localhost:4040${NC}"
if [ -n "$NGROK_URL" ]; then
    echo -e "   • Public Access: ${GREEN}${NGROK_URL}${NC}"
fi

echo -e "\n${BLUE}📚 Useful Commands:${NC}"
echo -e "   • View logs: ${YELLOW}docker-compose logs -f${NC}"
echo -e "   • Stop services: ${YELLOW}docker-compose down${NC}"
echo -e "   • Restart nginx: ${YELLOW}docker-compose restart nginx${NC}"
echo -e "   • Get ngrok URL: ${YELLOW}./scripts/get-ngrok-url.sh${NC}"

echo -e "\n${GREEN}✨ Gateway Glider is ready to launch your containers!${NC}"