# 🏢 Company Repository Setup Guide

## Professional Migration from Personal to Company Repository

This guide will help you migrate your Voice Agent Orchestrator from your personal GitHub repository to a professional company repository with enterprise-grade features.

### 📋 Prerequisites

- **Git** installed and configured
- **PowerShell** (Windows) or **Bash** (Linux/macOS)
- **Azure CLI** installed and logged in
- **Company GitHub account** with repository creation permissions
- **Azure subscription** with appropriate permissions

### 🚀 Quick Setup

#### Option 1: Automated Setup (Recommended)

1. **Run the setup script:**
   ```powershell
   .\scripts\setup-company-repository.ps1 -CompanyGitHubUrl "https://github.com/your-company/voice-agent-orchestrator.git" -CompanyName "Your Company Name"
   ```

2. **Follow the prompts** and the script will:
   - Clean up the repository
   - Create the company repository
   - Update all documentation
   - Push the code to the company repository

#### Option 2: Manual Setup

1. **Clean up the repository:**
   ```bash
   # Remove node_modules from tracking
   git rm -r --cached backend-node-realtime/node_modules
   git rm -r --cached backend-python-orchestrator/__pycache__
   
   # Add cleaned files
   git add .
   git commit -m "Clean up repository: remove node_modules and cache files"
   ```

2. **Create company repository on GitHub:**
   - Go to your company's GitHub organization
   - Click "New repository"
   - Name it `voice-agent-orchestrator`
   - Set it as private (recommended for enterprise)
   - Don't initialize with README (we have our own)

3. **Add company remote and push:**
   ```bash
   git remote add company https://github.com/your-company/voice-agent-orchestrator.git
   git push company main
   ```

4. **Update documentation:**
   - Edit `README.md` with your company information
   - Update GitHub Actions workflow URLs
   - Update all references to personal repository

### 🔧 Repository Configuration

#### GitHub Repository Settings

1. **General Settings:**
   - **Repository name**: `voice-agent-orchestrator`
   - **Description**: "Enterprise AI-Powered Voice Communication Platform"
   - **Visibility**: Private (recommended for enterprise)
   - **Features**: Enable Issues, Projects, Wiki, Discussions

2. **Branch Protection Rules:**
   ```yaml
   main branch:
     - Require pull request reviews (2 reviewers)
     - Require status checks (CI/CD pipeline)
     - Require up-to-date branches
     - Restrict pushes to main branch
     - Allow force pushes: false
     - Allow deletions: false
   
   develop branch:
     - Require pull request reviews (1 reviewer)
     - Require status checks (CI/CD pipeline)
     - Allow force pushes: false
   ```

3. **Environment Protection:**
   ```yaml
   production environment:
     - Required reviewers: 2
     - Wait timer: 0 minutes
     - Prevent self-review: true
   
   staging environment:
     - Required reviewers: 1
     - Wait timer: 0 minutes
   ```

#### Team Access and Permissions

1. **Create Teams:**
   - **Developers**: Write access to develop branch
   - **Senior Developers**: Write access to main branch
   - **DevOps**: Admin access for deployment
   - **Security**: Read access for security reviews

2. **Set up Code Owners:**
   ```yaml
   # .github/CODEOWNERS
   * @your-company/developers
   .github/ @your-company/devops
   docs/ @your-company/technical-writers
   scripts/ @your-company/devops
   ```

### 🔐 GitHub Secrets Configuration

#### Required Secrets

1. **Azure Credentials:**
   ```bash
   AZURE_CREDENTIALS: {
     "clientId": "your-service-principal-client-id",
     "clientSecret": "your-service-principal-secret",
     "subscriptionId": "your-azure-subscription-id",
     "tenantId": "your-azure-tenant-id"
   }
   ```

2. **Container Registry:**
   ```bash
   ACR_USERNAME: your-acr-username
   ACR_PASSWORD: your-acr-password
   ```

3. **Application Secrets:**
   ```bash
   OPENAI_API_KEY: your-openai-api-key
   JWT_SECRET: your-jwt-secret-key
   TWILIO_ACCOUNT_SID: your-twilio-sid
   TWILIO_AUTH_TOKEN: your-twilio-token
   ```

#### Setting Up Secrets

1. **Go to repository Settings > Secrets and variables > Actions**
2. **Click "New repository secret"**
3. **Add each secret with the exact name and value**

### 🏗️ Azure Service Principal Setup

#### Create Service Principal

1. **Run the service principal creation script:**
   ```powershell
   .\scripts\create-github-service-principal.ps1 -SubscriptionId "your-subscription-id" -ResourceGroupName "voice-agent-prod-rg"
   ```

2. **The script will output:**
   ```json
   {
     "clientId": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
     "clientSecret": "your-client-secret",
     "subscriptionId": "your-subscription-id",
     "tenantId": "your-tenant-id"
   }
   ```

3. **Add this JSON as `AZURE_CREDENTIALS` secret in GitHub**

#### Required Azure Permissions

The service principal needs these roles:
- **Contributor** on the resource group
- **AcrPush** on the container registry
- **Container App Contributor** on the container apps environment

### 🚀 CI/CD Pipeline Configuration

#### Workflow Files

The repository includes these GitHub Actions workflows:

1. **`.github/workflows/production-cicd.yml`** - Main CI/CD pipeline
2. **`.github/workflows/security-scan.yml`** - Security scanning
3. **`.github/workflows/dependency-update.yml`** - Automated dependency updates

#### Pipeline Features

- **Build & Test**: Runs on every push and PR
- **Security Scanning**: Trivy vulnerability scanning
- **Docker Build**: Multi-architecture builds
- **Azure Deployment**: Automated deployment to staging and production
- **Blue-Green Deployment**: Zero-downtime deployments
- **Rollback Capability**: Manual rollback triggers

#### Environment Configuration

1. **Staging Environment:**
   - Triggers on `develop` branch
   - Deploys to staging container apps
   - Runs integration tests

2. **Production Environment:**
   - Triggers on `main` branch
   - Requires manual approval
   - Deploys to production container apps
   - Runs health checks

### 📊 Monitoring and Observability

#### Application Insights Setup

1. **Create Application Insights resource:**
   ```bash
   az monitor app-insights component create \
     --resource-group voice-agent-prod-rg \
     --app voice-agent-insights \
     --location "East US" \
     --kind web
   ```

2. **Configure instrumentation:**
   - Add Application Insights SDK to both services
   - Configure custom metrics and telemetry
   - Set up distributed tracing

#### Log Analytics Setup

1. **Create Log Analytics workspace:**
   ```bash
   az monitor log-analytics workspace create \
     --resource-group voice-agent-prod-rg \
     --workspace-name voice-agent-logs \
     --location "East US"
   ```

2. **Configure log collection:**
   - Container logs from Container Apps
   - Application logs from both services
   - System logs from Azure resources

### 🔒 Security Configuration

#### Security Scanning

1. **Trivy Vulnerability Scanning:**
   - Scans container images for vulnerabilities
   - Scans code for security issues
   - Generates SARIF reports for GitHub Security tab

2. **Dependency Scanning:**
   - Scans npm and pip dependencies
   - Creates automated PRs for updates
   - Blocks deployment on critical vulnerabilities

#### Secret Management

1. **Azure Key Vault Integration:**
   - Store all secrets in Key Vault
   - Use managed identities for access
   - Rotate secrets regularly

2. **GitHub Secret Scanning:**
   - Scans code for exposed secrets
   - Alerts on potential security issues
   - Prevents accidental secret commits

### 📚 Documentation Structure

#### Professional Documentation

```
docs/
├── architecture/
│   ├── README.md              # System architecture overview
│   ├── microservices.md       # Microservices design
│   ├── data-flow.md          # Data flow diagrams
│   └── security.md           # Security architecture
├── api/
│   ├── README.md              # API overview
│   ├── nodejs-api.md         # Node.js API reference
│   ├── python-api.md         # Python API reference
│   └── webhooks.md           # Webhook documentation
├── deployment/
│   ├── README.md              # Deployment overview
│   ├── azure-setup.md        # Azure infrastructure setup
│   ├── container-deployment.md # Container deployment
│   └── monitoring.md         # Monitoring setup
└── development/
    ├── README.md              # Development overview
    ├── local-setup.md        # Local development setup
    ├── testing.md            # Testing guidelines
    └── contributing.md       # Contribution guidelines
```

#### Documentation Standards

- **Clear structure** with consistent formatting
- **Code examples** for all features
- **Diagrams** for complex concepts
- **Troubleshooting** sections
- **Regular updates** with code changes

### 🧪 Testing Strategy

#### Test Types

1. **Unit Tests:**
   - Node.js: Jest framework
   - Python: pytest framework
   - Minimum 80% code coverage

2. **Integration Tests:**
   - API endpoint testing
   - Database integration testing
   - External service mocking

3. **End-to-End Tests:**
   - Complete workflow testing
   - User journey validation
   - Performance testing

#### Test Automation

- **Automated testing** on every PR
- **Test result reporting** in GitHub
- **Coverage reporting** with badges
- **Performance regression** detection

### 💰 Cost Management

#### Cost Optimization

1. **Resource Sizing:**
   - Right-size container instances
   - Use appropriate database tiers
   - Optimize storage usage

2. **Monitoring:**
   - Set up cost alerts
   - Monitor resource usage
   - Regular cost reviews

3. **Automation:**
   - Auto-shutdown for dev environments
   - Scheduled scaling for production
   - Resource cleanup policies

### 🎯 Success Metrics

#### Key Performance Indicators

1. **Deployment Metrics:**
   - Deployment frequency
   - Lead time for changes
   - Mean time to recovery
   - Change failure rate

2. **Quality Metrics:**
   - Code coverage percentage
   - Security vulnerability count
   - Bug discovery rate
   - Customer satisfaction

3. **Operational Metrics:**
   - System uptime
   - Response time
   - Error rate
   - Resource utilization

### 🆘 Troubleshooting

#### Common Issues

1. **CI/CD Pipeline Failures:**
   - Check GitHub secrets configuration
   - Verify Azure service principal permissions
   - Review workflow logs for specific errors

2. **Deployment Issues:**
   - Verify container image builds
   - Check Azure resource availability
   - Review container app logs

3. **Security Scanning Failures:**
   - Update vulnerable dependencies
   - Fix security issues in code
   - Review Trivy scan results

#### Support Resources

- **GitHub Issues**: For bug reports and feature requests
- **GitHub Discussions**: For questions and community support
- **Documentation**: Comprehensive guides in docs/ folder
- **Company Support**: Internal support channels

### 🎉 Next Steps

1. **Complete the setup** using the automated script
2. **Configure GitHub repository** settings and permissions
3. **Set up Azure service principal** and GitHub secrets
4. **Test the CI/CD pipeline** with a small change
5. **Deploy to staging** and verify functionality
6. **Deploy to production** and monitor performance
7. **Set up monitoring** and alerting
8. **Train your team** on the new workflow

---

**🎊 Congratulations!** You now have a professional, enterprise-grade repository with full CI/CD, security scanning, and automated deployment capabilities. Your Voice Agent Orchestrator is ready for production use!