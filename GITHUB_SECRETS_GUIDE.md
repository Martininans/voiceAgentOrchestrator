# 🔐 GitHub Secrets Configuration Guide
## Complete Setup for AI Voice Agent BackEnd

This guide provides a comprehensive list of all GitHub Secrets and environment variables required for your Voice Agent Orchestrator CI/CD pipeline and Azure deployment.

---

## 📋 **Quick Setup Checklist**

### **Step 1: Access GitHub Secrets**
1. Go to your repository: `https://github.com/samparkh/AI-Voice-Agent-BackEnd`
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret** for each secret below

### **Step 2: Configure Secrets by Category**

---

## 🏗️ **Azure Infrastructure Secrets**

### **AZURE_CREDENTIALS** ⭐ **REQUIRED**
```json
{
  "clientId": "your-service-principal-client-id",
  "clientSecret": "your-service-principal-secret",
  "subscriptionId": "your-azure-subscription-id",
  "tenantId": "your-azure-tenant-id"
}
```
**Purpose**: Authenticates GitHub Actions with Azure for deployment
**How to get**: Run `az ad sp create-for-rbac --name "github-actions" --role contributor --scopes /subscriptions/{subscription-id}`

### **AZURE_CONTAINER_REGISTRY** ⭐ **REQUIRED**
```
voiceagentacr.azurecr.io
```
**Purpose**: Your Azure Container Registry URL
**How to get**: From Azure Portal → Container Registries → Your ACR → Login server

### **ACR_USERNAME** ⭐ **REQUIRED**
```
voiceagentacr
```
**Purpose**: Azure Container Registry username
**How to get**: Usually same as registry name

### **ACR_PASSWORD** ⭐ **REQUIRED**
```
your-acr-admin-password
```
**Purpose**: Azure Container Registry password
**How to get**: Azure Portal → Container Registries → Your ACR → Access keys → Admin password

---

## 🎤 **Voice Provider Secrets**

### **TWILIO_ACCOUNT_SID** ⭐ **REQUIRED**
```
ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```
**Purpose**: Twilio Account SID for voice calls
**How to get**: Twilio Console → Account Info

### **TWILIO_AUTH_TOKEN** ⭐ **REQUIRED**
```
your-twilio-auth-token
```
**Purpose**: Twilio authentication token
**How to get**: Twilio Console → Account Info

### **TWILIO_PHONE_NUMBER** ⭐ **REQUIRED**
```
+1234567890
```
**Purpose**: Your Twilio phone number
**How to get**: Twilio Console → Phone Numbers → Manage → Active numbers

### **VONAGE_API_KEY** (Optional)
```
your-vonage-api-key
```
**Purpose**: Vonage API key for alternative voice provider
**How to get**: Vonage Developer Portal

### **VONAGE_API_SECRET** (Optional)
```
your-vonage-api-secret
```
**Purpose**: Vonage API secret
**How to get**: Vonage Developer Portal

### **EXOTEL_SID** (Optional)
```
your-exotel-sid
```
**Purpose**: Exotel SID for Indian voice services
**How to get**: Exotel Dashboard

### **EXOTEL_TOKEN** (Optional)
```
your-exotel-token
```
**Purpose**: Exotel authentication token
**How to get**: Exotel Dashboard

---

## 🤖 **AI Configuration Secrets**

### **OPENAI_API_KEY** ⭐ **REQUIRED**
```
sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```
**Purpose**: OpenAI API key for AI processing
**How to get**: OpenAI Platform → API Keys

### **AZURE_OPENAI_API_KEY** (Optional)
```
your-azure-openai-key
```
**Purpose**: Azure OpenAI service key
**How to get**: Azure Portal → Azure OpenAI → Keys and Endpoint

### **AZURE_OPENAI_ENDPOINT** (Optional)
```
https://your-resource.openai.azure.com
```
**Purpose**: Azure OpenAI endpoint URL
**How to get**: Azure Portal → Azure OpenAI → Keys and Endpoint

### **AZURE_OPENAI_DEPLOYMENT_NAME** (Optional)
```
gpt-4o-mini
```
**Purpose**: Azure OpenAI deployment name
**How to get**: Azure Portal → Azure OpenAI → Deployments

---

## 🗄️ **Database & Storage Secrets**

### **AZURE_PG_CONNECTION_STRING** ⭐ **REQUIRED**
```
postgresql://username:password@server.postgres.database.azure.com:5432/database?sslmode=require
```
**Purpose**: Azure PostgreSQL connection string
**How to get**: Azure Portal → PostgreSQL → Connection strings

### **AZURE_BLOB_CONNECTION_STRING** ⭐ **REQUIRED**
```
DefaultEndpointsProtocol=https;AccountName=yourstorageaccount;AccountKey=yourkey;EndpointSuffix=core.windows.net
```
**Purpose**: Azure Blob Storage connection string
**How to get**: Azure Portal → Storage Account → Access keys

### **AZURE_BLOB_CONTAINER_NAME** ⭐ **REQUIRED**
```
voice-agent-files
```
**Purpose**: Azure Blob container name
**How to get**: Azure Portal → Storage Account → Containers

### **REDIS_URL** ⭐ **REQUIRED**
```
redis://username:password@your-redis.redis.cache.windows.net:6380
```
**Purpose**: Azure Redis Cache connection string
**How to get**: Azure Portal → Redis Cache → Connection strings

---

## 🔐 **Authentication Secrets**

### **JWT_SECRET** ⭐ **REQUIRED**
```
your-super-secure-jwt-secret-key-minimum-32-characters
```
**Purpose**: JWT token signing secret
**How to generate**: Use a secure random string generator (32+ characters)

### **ENTRA_TENANT_ID** ⭐ **REQUIRED**
```
your-entra-tenant-id
```
**Purpose**: Microsoft Entra External ID tenant ID
**How to get**: Azure Portal → Microsoft Entra ID → Overview

### **ENTRA_APP_CLIENT_ID** ⭐ **REQUIRED**
```
your-entra-app-client-id
```
**Purpose**: Microsoft Entra External ID application client ID
**How to get**: Azure Portal → Microsoft Entra ID → App registrations

### **ENTRA_APP_CLIENT_SECRET** ⭐ **REQUIRED**
```
your-entra-app-client-secret
```
**Purpose**: Microsoft Entra External ID application secret
**How to get**: Azure Portal → Microsoft Entra ID → App registrations → Certificates & secrets

### **ENTRA_ISSUER** ⭐ **REQUIRED**
```
https://your-tenant.ciamlogin.com/your-tenant-id/v2.0
```
**Purpose**: Microsoft Entra External ID issuer URL
**How to get**: Azure Portal → Microsoft Entra External ID → Overview

### **ENTRA_USER_FLOW** ⭐ **REQUIRED**
```
B2C_1_signupsignin
```
**Purpose**: Microsoft Entra External ID user flow name
**How to get**: Azure Portal → Microsoft Entra External ID → User flows

---

## 🌐 **Environment-Specific Secrets**

### **NODE_ENV** ⭐ **REQUIRED**
```
production
```
**Purpose**: Node.js environment setting
**Values**: `development`, `staging`, `production`

### **PORT** (Optional)
```
3000
```
**Purpose**: Node.js application port
**Default**: `3000`

### **HOST** (Optional)
```
0.0.0.0
```
**Purpose**: Node.js application host
**Default**: `0.0.0.0`

---

## 🔧 **Application Configuration Secrets**

### **CORS_ORIGIN** (Optional)
```
https://your-domain.com
```
**Purpose**: CORS allowed origins
**Production**: Your actual domain
**Development**: `*`

### **LOG_LEVEL** (Optional)
```
info
```
**Purpose**: Application logging level
**Values**: `debug`, `info`, `warn`, `error`

### **SECTOR** (Optional)
```
generic
```
**Purpose**: Application sector/industry
**Values**: `generic`, `healthcare`, `finance`, `education`

---

## 📊 **Monitoring & Analytics Secrets**

### **APPLICATIONINSIGHTS_CONNECTION_STRING** (Optional)
```
InstrumentationKey=your-key;IngestionEndpoint=https://your-region.in.applicationinsights.azure.com/
```
**Purpose**: Azure Application Insights connection
**How to get**: Azure Portal → Application Insights → Connection String

---

## 🚀 **Deployment Configuration**

### **RESOURCE_GROUP** (Optional)
```
voice-agent-prod-rg
```
**Purpose**: Azure resource group name
**Default**: `voice-agent-prod-rg`

### **CONTAINER_APP_ENVIRONMENT** (Optional)
```
voice-agent-cae
```
**Purpose**: Azure Container Apps Environment name
**Default**: `voice-agent-cae`

---

## ⚡ **Quick Setup Commands**

### **Generate JWT Secret**
```bash
# Generate a secure JWT secret
openssl rand -base64 32
```

### **Create Azure Service Principal**
```bash
# Create service principal for GitHub Actions
az ad sp create-for-rbac --name "github-actions-voice-agent" --role contributor --scopes /subscriptions/{your-subscription-id}
```

### **Get Azure Container Registry Credentials**
```bash
# Get ACR credentials
az acr credential show --name voiceagentacr
```

---

## 🔍 **Validation Commands**

### **Test GitHub Secrets**
```bash
# Test if secrets are accessible in GitHub Actions
echo "Testing secrets access..."
echo "AZURE_CREDENTIALS: ${{ secrets.AZURE_CREDENTIALS != '' }}"
echo "OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY != '' }}"
echo "TWILIO_ACCOUNT_SID: ${{ secrets.TWILIO_ACCOUNT_SID != '' }}"
```

### **Validate Azure Connection**
```bash
# Test Azure login
az login --service-principal --username ${{ secrets.AZURE_CREDENTIALS.clientId }} --password ${{ secrets.AZURE_CREDENTIALS.clientSecret }} --tenant ${{ secrets.AZURE_CREDENTIALS.tenantId }}
```

---

## 📝 **Environment Variables for Container Apps**

These will be automatically injected into your Azure Container Apps:

```yaml
# Node.js Service Environment Variables
NODE_ENV: production
PORT: 3000
HOST: 0.0.0.0
VOICE_PROVIDER: twilio
TWILIO_ACCOUNT_SID: ${{ secrets.TWILIO_ACCOUNT_SID }}
TWILIO_AUTH_TOKEN: ${{ secrets.TWILIO_AUTH_TOKEN }}
TWILIO_PHONE_NUMBER: ${{ secrets.TWILIO_PHONE_NUMBER }}
OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}
JWT_SECRET: ${{ secrets.JWT_SECRET }}
AZURE_PG_CONNECTION_STRING: ${{ secrets.AZURE_PG_CONNECTION_STRING }}
AZURE_BLOB_CONNECTION_STRING: ${{ secrets.AZURE_BLOB_CONNECTION_STRING }}
REDIS_URL: ${{ secrets.REDIS_URL }}

# Python Service Environment Variables
OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}
AZURE_OPENAI_API_KEY: ${{ secrets.AZURE_OPENAI_API_KEY }}
AZURE_OPENAI_ENDPOINT: ${{ secrets.AZURE_OPENAI_ENDPOINT }}
AZURE_OPENAI_DEPLOYMENT_NAME: ${{ secrets.AZURE_OPENAI_DEPLOYMENT_NAME }}
ENTRA_TENANT_ID: ${{ secrets.ENTRA_TENANT_ID }}
ENTRA_APP_CLIENT_ID: ${{ secrets.ENTRA_APP_CLIENT_ID }}
ENTRA_APP_CLIENT_SECRET: ${{ secrets.ENTRA_APP_CLIENT_SECRET }}
ENTRA_ISSUER: ${{ secrets.ENTRA_ISSUER }}
ENTRA_USER_FLOW: ${{ secrets.ENTRA_USER_FLOW }}
```

---

## 🛡️ **Security Best Practices**

### **Secret Management**
- ✅ Use GitHub Secrets for all sensitive data
- ✅ Never commit secrets to code
- ✅ Rotate secrets regularly
- ✅ Use least privilege principle
- ✅ Monitor secret usage

### **Access Control**
- ✅ Limit GitHub Actions permissions
- ✅ Use environment-specific secrets
- ✅ Enable branch protection rules
- ✅ Require pull request reviews

### **Monitoring**
- ✅ Enable audit logs
- ✅ Monitor failed deployments
- ✅ Set up alerts for secret usage
- ✅ Regular security scans

---

## 🆘 **Troubleshooting**

### **Common Issues**

**1. Azure Login Failed**
```
Error: The service principal does not have access to the subscription
```
**Solution**: Ensure service principal has `Contributor` role on subscription

**2. Container Registry Access Denied**
```
Error: unauthorized: authentication required
```
**Solution**: Check `ACR_USERNAME` and `ACR_PASSWORD` secrets

**3. Missing Environment Variables**
```
Error: Required environment variable not set
```
**Solution**: Verify all required secrets are configured

**4. Twilio Webhook Failed**
```
Error: Twilio webhook returned 404
```
**Solution**: Ensure `TWILIO_WEBHOOK_URL` points to your deployed service

---

## 📞 **Support**

- **Documentation**: [docs/](docs/)
- **Issues**: [GitHub Issues](https://github.com/samparkh/AI-Voice-Agent-BackEnd/issues)
- **Security**: [SECURITY.md](SECURITY.md)

---

## ✅ **Final Checklist**

Before deploying, ensure you have configured:

- [ ] **AZURE_CREDENTIALS** (Service Principal)
- [ ] **AZURE_CONTAINER_REGISTRY** (ACR URL)
- [ ] **ACR_USERNAME** and **ACR_PASSWORD**
- [ ] **TWILIO_ACCOUNT_SID**, **TWILIO_AUTH_TOKEN**, **TWILIO_PHONE_NUMBER**
- [ ] **OPENAI_API_KEY**
- [ ] **JWT_SECRET** (32+ characters)
- [ ] **AZURE_PG_CONNECTION_STRING**
- [ ] **AZURE_BLOB_CONNECTION_STRING**
- [ ] **REDIS_URL**
- [ ] **ENTRA_TENANT_ID**, **ENTRA_APP_CLIENT_ID**, **ENTRA_APP_CLIENT_SECRET**
- [ ] **ENTRA_ISSUER**, **ENTRA_USER_FLOW**

**Total Required Secrets**: 15
**Optional Secrets**: 8

---

*This guide covers all secrets needed for your Voice Agent Orchestrator. Follow the steps above to configure your GitHub repository for seamless CI/CD deployment to Azure.*
