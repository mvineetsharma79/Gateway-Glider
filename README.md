# 🛸 Gateway Glider

[![Docker](https://img.shields.io/badge/docker-ready-blue)](https://docker.com)
[![ngrok](https://img.shields.io/badge/ngrok-tunnel-green)](https://ngrok.com)
[![Portainer](https://img.shields.io/badge/portainer-ready-orange)](https://portainer.io)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

**Your seamless container gateway - local, network, and public access unified**

## ✨ Features

- 🚪 **Single Entry Point** - One Nginx gateway for all your containers
- 🌐 **Public Access** - Automatic ngrok tunnel to expose services
- 🐳 **Container Management** - Portainer UI for Docker management
- 🔄 **Auto-routing** - Smart reverse proxy for any container
- 🔒 **Security Ready** - Built-in security headers
- 📱 **Responsive Dashboard** - Clean landing page for all services

## 🚀 Quick Start

### Prerequisites

- Docker
- Docker Compose
- ngrok account (free tier works) - [Get token](https://dashboard.ngrok.com/auth)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/gateway-glider.git
cd gateway-glider

# Run setup script
chmod +x scripts/*.sh
./scripts/setup.sh