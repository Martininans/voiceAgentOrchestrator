# 🔐 GitHub Secrets Setup Guide

## Required Secrets for Production Deployment

Based on your Azure resources and application configuration, you need to add these secrets to GitHub Actions:

### **Already Configured** ✅
- `AZURE_CREDENTIALS` - Azure service principal credentials
- `AZURE_CONTAINER_REGISTRY` - voicecochestrator
- `REGISTRY_LOGIN_SERVER` - voicecochestrator.azurecr.io
- `ACR_USERNAME` - Azure Container Registry username
- `ACR_PASSWORD` - Azure Container Registry password
- `CONTAINER_APP_ENVIRONMENT` - voice-agent-cae
- `RESOURCE_GROUP` - ai-voice-orchestrator-dev-rg
- `EXOTEL_SID` - Exotel account SID
- `EXOTEL_TOKEN` - Exotel authentication token
- `EXOTEL_VIRTUAL_NUMBER` - Exotel virtual number
- `VOICE_PROVIDER` - Voice provider configuration

### **Missing Secrets** ❌ - **ADD THESE NOW**

#### 1. **REDIS_URL** (Critical)
```
redis://your-redis-connection-string
```
- **Where to get**: Azure Portal → Your Redis Cache → Connection strings
- **Format**: `redis://username:password@hostname:port`

#### 2. **DATABASE_URL** (Critical)
```
postgresql://username:password@voiceorchestrator-db.postgres.database.azure.com:5432/database_name
```
- **Where to get**: Azure Portal → voiceorchestrator-db → Connection strings
- **Format**: `postgresql://username:password@hostname:port/database`

#### 3. **JWT_SECRET** (Security Critical)
```
your-super-secure-jwt-secret-key-here
```
- **Generate**: Use a strong random string (32+ characters)
- **Example**: `jwt-secret-$(openssl rand -hex 32)`

#### 4. **STORAGE_CONNECTION_STRING** (If using Azure Blob)
```
DefaultEndpointsProtocol=https;AccountName=voiceorchestratorstorage;AccountKey=your-key;EndpointSuffix=core.windows.net
```
- **Where to get**: Azure Portal → voiceorchestratorstorage → Access keys

#### 5. **OPENAI_API_KEY** (If using OpenAI)
```
sk-your-openai-api-key
```

#### 6. **SUPABASE_URL** (If using Supabase)
```
https://your-project.supabase.co
```

#### 7. **SUPABASE_ANON_KEY** (If using Supabase)
```
your-supabase-anon-key
```

## 🚀 **How to Add Secrets**

1. Go to your GitHub repository
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Add each secret with the exact name and value above
5. Click **Add secret**

## ⚠️ **Critical Notes**

- **Never commit secrets to code**
- **Use different secrets for staging vs production**
- **Rotate secrets regularly**
- **Test with staging first**

## 🔍 **Verify Your Setup**

After adding secrets, your GitHub Actions secrets should look like:
- ✅ AZURE_CREDENTIALS
- ✅ ACR_PASSWORD  
- ✅ ACR_USERNAME
- ✅ AZURE_CONTAINER_REGISTRY
- ✅ AZURE_CREDENTIALS
- ✅ CONTAINER_APP_ENVIRONMENT
- ✅ EXOTEL_SID
- ✅ EXOTEL_TOKEN
- ✅ EXOTEL_VIRTUAL_NUMBER
- ✅ REGISTRY_LOGIN_SERVER
- ✅ RESOURCE_GROUP
- ✅ VOICE_PROVIDER
- ✅ **REDIS_URL** (NEW)
- ✅ **DATABASE_URL** (NEW)
- ✅ **JWT_SECRET** (NEW)

## 🎯 **Next Steps**

1. Add the missing secrets above
2. Enable public ingress on your Container Apps
3. Update health check URLs in the workflow
4. Trigger production deployment

---

**Need help?** Check the Azure Portal for connection strings and keys!