# AI Voice Orchestrator - Deployment Guide

This guide covers the complete Dockerization and CI/CD setup for the AI Voice Orchestrator project.

## 🏗️ Architecture Overview

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Node.js       │    │   Python        │    │   PostgreSQL    │
│   Voice Service │◄──►│   AI Orchestrator│◄──►│   Database      │
│   (Port 3000)   │    │   (Port 8000)   │    │   (Port 5432)   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Redis Cache   │    │   Azure ACR     │    │   Azure         │
│   (Port 6379)   │    │   (Images)      │    │   Container Apps│
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 🐳 Docker Setup

### Prerequisites
- Docker Desktop
- Docker Compose
- Azure CLI (for deployment)

### Local Development

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd voiceAgentOrchestrator
   ```

2. **Create environment file**
   ```bash
   cp .env.example .env
   # Edit .env with your actual values
   ```

3. **Start services locally**
   ```bash
   docker-compose up -d
   ```

4. **Verify services**
   ```bash
   # Check Node.js service
   curl http://localhost:3000/health
   
   # Check Python service
   curl http://localhost:8000/health
   
   # Check database
   docker-compose exec db psql -U postgres -d voiceagent -c "SELECT 1;"
   ```

### Docker Commands

```bash
# Build all services
docker-compose build

# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild specific service
docker-compose up -d --build node-service
```

## ☁️ Azure Deployment

### Prerequisites
- Azure subscription
- Azure CLI installed and configured
- GitHub repository with secrets configured

### 1. Azure Infrastructure Setup

Run the setup script to create Azure resources:

```bash
# Set environment variables
export AZURE_RESOURCE_GROUP="voice-agent-rg"
export AZURE_LOCATION="East US"
export ACR_NAME="voiceagentacr"

# Run setup script
./scripts/setup-azure.sh
```

### 2. GitHub Secrets Configuration

Configure the following secrets in your GitHub repository:

#### Azure Secrets
- `AZURE_CREDENTIALS` - Service principal credentials (JSON)
- `AZURE_RESOURCE_GROUP` - Resource group name
- `CONTAINER_APP_ENV` - Container Apps environment name

#### ACR Secrets
- `ACR_NAME` - Azure Container Registry name
- `ACR_LOGIN_SERVER` - ACR login server URL
- `ACR_USERNAME` - ACR username
- `ACR_PASSWORD` - ACR password

#### Application Secrets
- `DATABASE_URL` - PostgreSQL connection string
- `REDIS_URL` - Redis connection string
- `JWT_SECRET` - JWT signing secret
- `OPENAI_API_KEY` - OpenAI API key
- `TWILIO_ACCOUNT_SID` - Twilio account SID
- `TWILIO_AUTH_TOKEN` - Twilio auth token
- `TWILIO_PHONE_NUMBER` - Twilio phone number

### 3. Manual Deployment

If you prefer manual deployment:

```bash
# Login to Azure
az login

# Login to ACR
az acr login --name voiceagentacr

# Build and push images
docker build -f node/Dockerfile -t voiceagentacr.azurecr.io/voice-node:latest ./backend-node-realtime
docker push voiceagentacr.azurecr.io/voice-node:latest

docker build -f python/Dockerfile -t voiceagentacr.azurecr.io/voice-python:latest ./backend-python-orchestrator
docker push voiceagentacr.azurecr.io/voice-python:latest

# Deploy to Container Apps
./scripts/deploy.sh
```

## 🔄 CI/CD Pipeline

The GitHub Actions workflow automatically:

1. **Tests** - Runs unit tests for both Node.js and Python services
2. **Builds** - Creates Docker images for both services
3. **Pushes** - Uploads images to Azure Container Registry
4. **Deploys** - Updates Azure Container Apps with new images

### Workflow Triggers
- Push to `main` branch → Full deployment
- Push to `develop` branch → Full deployment
- Pull requests → Test only

### Monitoring Deployment

Check deployment status:
```bash
# View Container App logs
az containerapp logs show --name voice-node --resource-group voice-agent-rg --follow

az containerapp logs show --name voice-python --resource-group voice-agent-rg --follow

# Check Container App status
az containerapp show --name voice-node --resource-group voice-agent-rg --query properties.provisioningState
```

## 🛠️ Development Workflow

### Local Development
1. Make changes to code
2. Test locally with `docker-compose up`
3. Run tests: `npm test` and `pytest`
4. Commit and push to `develop` branch

### Production Deployment
1. Merge `develop` to `main`
2. GitHub Actions automatically deploys
3. Monitor deployment in Azure portal
4. Verify services are running

## 📊 Monitoring and Logs

### Application Logs
```bash
# Node.js service logs
docker-compose logs -f node-service

# Python service logs
docker-compose logs -f python-service

# Database logs
docker-compose logs -f db
```

### Azure Monitoring
- **Azure Monitor** - Application insights and metrics
- **Container Apps Logs** - Real-time application logs
- **ACR Logs** - Image build and push logs

## 🔧 Troubleshooting

### Common Issues

1. **Database Connection Issues**
   ```bash
   # Check if database is running
   docker-compose ps db
   
   # Check database logs
   docker-compose logs db
   ```

2. **Service Communication Issues**
   ```bash
   # Check if services can communicate
   docker-compose exec node-service ping python-service
   ```

3. **Azure Deployment Issues**
   ```bash
   # Check Container App status
   az containerapp show --name voice-node --resource-group voice-agent-rg
   
   # Check recent deployments
   az containerapp revision list --name voice-node --resource-group voice-agent-rg
   ```

### Health Checks

All services include health checks:
- **Node.js**: `GET /health`
- **Python**: `GET /health`
- **Database**: PostgreSQL connection test
- **Redis**: Redis ping test

## 📝 Environment Variables

### Required Variables
- `DATABASE_URL` - PostgreSQL connection string
- `REDIS_URL` - Redis connection string
- `JWT_SECRET` - JWT signing secret
- `OPENAI_API_KEY` - OpenAI API key

### Optional Variables
- `LOG_LEVEL` - Logging level (default: info)
- `NODE_ENV` - Node environment (default: production)
- `PORT` - Service port (default: 3000/8000)

## 🚀 Performance Optimization

### Container Resources
- **Node.js**: 0.5 CPU, 1Gi memory
- **Python**: 1.0 CPU, 2Gi memory
- **Database**: 1.0 CPU, 2Gi memory
- **Redis**: 0.25 CPU, 512Mi memory

### Scaling
- **Node.js**: 1-10 replicas (auto-scaling)
- **Python**: 1-5 replicas (auto-scaling)
- **Database**: Single instance (consider Azure Database for PostgreSQL for production)

## 🔒 Security

### Best Practices
- Use Azure Key Vault for secrets
- Enable HTTPS for all services
- Use managed identities where possible
- Regular security updates
- Network security groups
- Private endpoints for database

### Secrets Management
- Never commit `.env` files
- Use Azure Key Vault for production secrets
- Rotate secrets regularly
- Use least privilege access

## 📞 Support

For issues or questions:
1. Check the troubleshooting section
2. Review Azure Container Apps logs
3. Check GitHub Actions workflow logs
4. Create an issue in the repository