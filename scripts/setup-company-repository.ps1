# Company Repository Setup Script
# Migrate from personal to professional company repository

param(
    [Parameter(Mandatory=$true)]
    [string]$CompanyGitHubUrl,
    
    [Parameter(Mandatory=$false)]
    [string]$CompanyName = "Your Company",
    
    [Parameter(Mandatory=$false)]
    [string]$ProjectName = "voice-agent-orchestrator"
)

Write-Host "🏢 Setting up Professional Company Repository..." -ForegroundColor Green
Write-Host "📋 Configuration:" -ForegroundColor Yellow
Write-Host "   Company GitHub URL: $CompanyGitHubUrl"
Write-Host "   Company Name: $CompanyName"
Write-Host "   Project Name: $ProjectName"
Write-Host ""

# Step 1: Clean up repository
Write-Host "🧹 Step 1: Cleaning up repository..." -ForegroundColor Blue

# Remove node_modules from tracking
Write-Host "   Removing node_modules from git tracking..." -ForegroundColor Cyan
git rm -r --cached backend-node-realtime/node_modules 2>$null
git rm -r --cached backend-python-orchestrator/__pycache__ 2>$null

# Add all changes
Write-Host "   Adding cleaned files..." -ForegroundColor Cyan
git add .

# Commit cleanup
Write-Host "   Committing cleanup..." -ForegroundColor Cyan
git commit -m "Clean up repository: remove node_modules and cache files" 2>$null

# Step 2: Create company repository
Write-Host "🏗️ Step 2: Setting up company repository..." -ForegroundColor Blue

# Add company remote
Write-Host "   Adding company remote..." -ForegroundColor Cyan
git remote add company $CompanyGitHubUrl

# Push to company repository
Write-Host "   Pushing to company repository..." -ForegroundColor Cyan
git push company main

# Step 3: Update documentation
Write-Host "📝 Step 3: Updating documentation..." -ForegroundColor Blue

# Update README.md with company information
$README_CONTENT = @"
# Voice Agent Orchestrator
## Enterprise AI-Powered Voice Communication Platform

[![CI/CD Pipeline](https://github.com/$CompanyName/$ProjectName/workflows/Production%20CI/CD%20Pipeline/badge.svg)](https://github.com/$CompanyName/$ProjectName/actions)
[![Security Scan](https://github.com/$CompanyName/$ProjectName/workflows/Security%20Scan/badge.svg)](https://github.com/$CompanyName/$ProjectName/security)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

### 🎯 Overview

The Voice Agent Orchestrator is a **production-grade, enterprise-ready platform** developed by **$CompanyName** that enables AI-powered voice communication across multiple channels and providers. Built with **Node.js** and **Python**, it provides real-time voice processing, intelligent conversation management, and seamless integration with leading voice providers.

### ✨ Key Features

- **🔊 Multi-Provider Voice Support**: Twilio, Vonage, AWS Connect, Exotel, and more
- **🤖 AI-Powered Conversations**: LangChain integration with OpenAI/Azure OpenAI
- **⚡ Real-Time Processing**: WebSocket-based audio streaming and processing
- **🏗️ Microservices Architecture**: Scalable Node.js + Python backend
- **☁️ Cloud-Native**: Full Azure integration with Container Apps
- **🔒 Enterprise Security**: Microsoft Entra External ID authentication
- **📊 Production Monitoring**: Application Insights and comprehensive logging
- **🚀 CI/CD Pipeline**: Automated testing, security scanning, and deployment

### 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    Voice Agent Orchestrator                     │
│                        by $CompanyName                         │
├─────────────────────────────────────────────────────────────────┤
│ 🌐 Application Gateway (WAF, SSL, Load Balancing)             │
│ 🔒 Microsoft Entra External ID (Customer Authentication)      │
├─────────────────────────────────────────────────────────────────┤
│ 🐳 Azure Container Apps Environment                           │
│   ├── voice-node (Node.js Realtime Service)                   │
│   └── voice-python (Python AI Orchestrator)                  │
├─────────────────────────────────────────────────────────────────┤
│ 🗄️ Azure Database PostgreSQL (Flexible Server, HA)           │
│ 🗂️ Azure Storage Account (Premium Performance)               │
│ ⚡ Azure Cache for Redis (Premium, Clustering)                 │
│ 🔐 Azure Key Vault (Secrets Management)                        │
│ 📊 Azure Monitor (Application Insights, Log Analytics)        │
└─────────────────────────────────────────────────────────────────┘
```

### 🚀 Quick Start

#### Prerequisites
- **Node.js 18+** and **Python 3.11+**
- **Docker** and **Docker Compose**
- **Azure CLI** (for deployment)
- **Git** (for version control)

#### Local Development Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/$CompanyName/$ProjectName.git
   cd $ProjectName
   ```

2. **Set up environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

3. **Start services with Docker Compose**
   ```bash
   docker-compose up --build
   ```

4. **Access the services**
   - **Node.js API**: http://localhost:3000
   - **Python API**: http://localhost:8000
   - **API Documentation**: http://localhost:8000/docs

#### Production Deployment

1. **Deploy Azure Infrastructure**
   ```powershell
   .\scripts\azure-deploy-production.ps1 -SubscriptionId "your-subscription-id"
   ```

2. **Deploy Containers**
   ```powershell
   .\scripts\azure-deploy-containers.ps1 -ResourceGroupName "voice-agent-prod-rg"
   ```

3. **Configure CI/CD Pipeline**
   ```powershell
   .\scripts\create-github-service-principal.ps1 -SubscriptionId "your-subscription-id"
   ```

### 📚 Documentation

- **[System Architecture](docs/architecture/README.md)** - Detailed system design and components
- **[API Reference](docs/api/README.md)** - Complete API documentation
- **[Deployment Guide](docs/deployment/README.md)** - Production deployment instructions
- **[Development Guide](docs/development/README.md)** - Local development setup
- **[Security Policy](SECURITY.md)** - Security guidelines and reporting
- **[Contributing Guide](CONTRIBUTING.md)** - How to contribute to the project

### 🔧 Configuration

#### Environment Variables

**Core Configuration:**
```bash
NODE_ENV=production
PORT=3000
HOST=0.0.0.0
```

**Voice Provider (Choose one):**
```bash
VOICE_PROVIDER=twilio  # twilio, vonage, aws-connect, exotel
TWILIO_ACCOUNT_SID=your_twilio_sid
TWILIO_AUTH_TOKEN=your_twilio_token
TWILIO_PHONE_NUMBER=+1234567890
```

**AI Configuration:**
```bash
OPENAI_API_KEY=your_openai_key
# OR Azure OpenAI
AZURE_OPENAI_API_KEY=your_azure_openai_key
AZURE_OPENAI_ENDPOINT=https://your-resource.openai.azure.com
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-4o-mini
```

**Azure Services:**
```bash
AZURE_PG_CONNECTION_STRING=postgresql://user:pass@server.postgres.database.azure.com:5432/db
AZURE_BLOB_CONNECTION_STRING=DefaultEndpointsProtocol=https;AccountName=...
REDIS_URL=redis://server.redis.cache.windows.net:6380
```

**Authentication:**
```bash
ENTRA_TENANT_ID=your-tenant-guid
ENTRA_APP_CLIENT_ID=your-app-client-id
ENTRA_APP_CLIENT_SECRET=your-app-client-secret
ENTRA_USER_FLOW=signupsignin1
JWT_SECRET=your-jwt-secret-key
```

### 🧪 Testing

#### Run Tests
```bash
# Node.js tests
cd backend-node-realtime
npm test

# Python tests
cd backend-python-orchestrator
pytest tests/
```

#### Integration Tests
```bash
# Test API endpoints
curl http://localhost:3000/health
curl http://localhost:8000/health

# Test WebSocket connection
# Use WebSocket client to connect to ws://localhost:3000/ws
```

### 📊 Monitoring

#### Application Insights
- **Performance monitoring** for both services
- **Custom metrics** and telemetry
- **Distributed tracing** across services
- **Real-time dashboards**

#### Log Analytics
- **Centralized logging** from all services
- **Custom queries** and analytics
- **Alert rules** for critical issues
- **Retention policies** for compliance

### 🔒 Security

#### Built-in Security Features
- **Microsoft Entra External ID** authentication
- **Azure Key Vault** for secrets management
- **Web Application Firewall** protection
- **SSL/TLS** termination
- **Network isolation** and private endpoints
- **Vulnerability scanning** with Trivy
- **Secret scanning** and dependency checks

#### Security Best Practices
- **Service principal** with minimal permissions
- **Environment protection** rules for deployments
- **Code review** requirements
- **Security scanning** on every PR

### 🚀 CI/CD Pipeline

#### Automated Workflows
- **Build & Test** on every push
- **Security scanning** with vulnerability reports
- **Dependency updates** with automated PRs
- **Code quality** checks and formatting
- **Blue-green deployments** for zero downtime
- **Automatic rollback** capability

#### Branch Strategy
- **main** - Production releases
- **develop** - Integration branch
- **feature/** - New features
- **hotfix/** - Critical fixes

### 💰 Cost Optimization

#### Estimated Monthly Costs (East US)
- **PostgreSQL Flexible Server**: ~$200/month
- **Redis Cache Premium**: ~$150/month
- **Storage Account Premium**: ~$50/month
- **Container Registry Premium**: ~$20/month
- **Container Apps**: ~$100/month (usage-based)
- **Application Gateway**: ~$200/month
- **Key Vault**: ~$5/month
- **Application Insights**: ~$50/month

**Total**: ~$775/month (varies based on usage)

### 🤝 Contributing

We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for details.

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

### 🆘 Support

- **Documentation**: [docs/](docs/)
- **Issues**: [GitHub Issues](https://github.com/$CompanyName/$ProjectName/issues)
- **Security**: [SECURITY.md](SECURITY.md)
- **Discussions**: [GitHub Discussions](https://github.com/$CompanyName/$ProjectName/discussions)

### 🏆 Acknowledgments

- **LangChain** for AI orchestration
- **Fastify** for high-performance Node.js framework
- **Azure** for cloud infrastructure
- **OpenAI** for AI capabilities
- **Twilio** for voice communication
- **$CompanyName** for enterprise support and development

---

**🎉 Ready to revolutionize voice communication with AI?** Get started with our [Quick Start Guide](docs/development/README.md) or deploy to production with our [Deployment Guide](docs/deployment/README.md).

**Developed with ❤️ by $CompanyName**
"@

# Write updated README
$README_CONTENT | Out-File -FilePath "README.md" -Encoding UTF8

# Update GitHub Actions workflow with company information
$WORKFLOW_CONTENT = Get-Content ".github/workflows/production-cicd.yml" -Raw
$WORKFLOW_CONTENT = $WORKFLOW_CONTENT -replace "your-company", $CompanyName
$WORKFLOW_CONTENT | Out-File -FilePath ".github/workflows/production-cicd.yml" -Encoding UTF8

Write-Host "   Updated README.md with company information" -ForegroundColor Cyan
Write-Host "   Updated CI/CD workflow with company details" -ForegroundColor Cyan

# Step 4: Final commit and push
Write-Host "📤 Step 4: Final commit and push..." -ForegroundColor Blue

git add .
git commit -m "Update documentation for company repository

- Update README.md with $CompanyName branding
- Update CI/CD workflow with company information
- Add company-specific URLs and references
- Professionalize repository for enterprise use"

git push company main

Write-Host ""
Write-Host "✅ Company Repository Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Next Steps:" -ForegroundColor Yellow
Write-Host "   1. Set up GitHub repository settings:"
Write-Host "      - Enable branch protection rules"
Write-Host "      - Configure environment protection"
Write-Host "      - Set up team access and permissions"
Write-Host ""
Write-Host "   2. Configure GitHub secrets:"
Write-Host "      - AZURE_CREDENTIALS (service principal)"
Write-Host "      - ACR_USERNAME (container registry)"
Write-Host "      - ACR_PASSWORD (container registry)"
Write-Host ""
Write-Host "   3. Set up Azure service principal:"
Write-Host "      .\scripts\create-github-service-principal.ps1 -SubscriptionId 'your-subscription-id'"
Write-Host ""
Write-Host "   4. Test the CI/CD pipeline:"
Write-Host "      - Make a small change and push to develop branch"
Write-Host "      - Verify staging deployment works"
Write-Host "      - Merge to main for production deployment"
Write-Host ""
Write-Host "🔗 Company Repository: $CompanyGitHubUrl" -ForegroundColor Cyan
Write-Host "📊 GitHub Actions: $CompanyGitHubUrl/actions" -ForegroundColor Cyan
Write-Host "🔒 Security: $CompanyGitHubUrl/security" -ForegroundColor Cyan
Write-Host ""
Write-Host "🎉 Your professional company repository is ready!" -ForegroundColor Green
