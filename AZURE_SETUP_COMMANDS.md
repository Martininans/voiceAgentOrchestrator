# 🚀 Azure Container App Setup Commands

## Enable Public Ingress & Create Missing Apps

### **1. Enable Public Ingress on Existing voice-node App**

```bash
# Enable public ingress on your existing voice-node app
az containerapp update \
  --name voice-node \
  --resource-group ai-voice-orchestrator-dev-rg \
  --ingress external \
  --target-port 3000 \
  --min-replicas 1 \
  --max-replicas 3
```

### **2. Create voice-python App (if needed)**

```bash
# Create Python orchestrator app
az containerapp create \
  --name voice-python \
  --resource-group ai-voice-orchestrator-dev-rg \
  --environment voice-agent-cae \
  --image voicecochestrator.azurecr.io/voice-python:latest \
  --ingress external \
  --target-port 8000 \
  --min-replicas 1 \
  --max-replicas 3 \
  --env-vars NODE_ENV=production
```

### **3. Create Staging Apps (if needed)**

```bash
# Create staging Node app
az containerapp create \
  --name voice-node-staging \
  --resource-group ai-voice-orchestrator-dev-rg \
  --environment voice-agent-cae \
  --image voicecochestrator.azurecr.io/voice-node:latest \
  --ingress external \
  --target-port 3000 \
  --min-replicas 1 \
  --max-replicas 2 \
  --env-vars NODE_ENV=staging

# Create staging Python app
az containerapp create \
  --name voice-python-staging \
  --resource-group ai-voice-orchestrator-dev-rg \
  --environment voice-agent-cae \
  --image voicecochestrator.azurecr.io/voice-python:latest \
  --ingress external \
  --target-port 8000 \
  --min-replicas 1 \
  --max-replicas 2 \
  --env-vars NODE_ENV=staging
```

### **4. Get Your App URLs**

```bash
# Get production URLs
az containerapp show \
  --name voice-node \
  --resource-group ai-voice-orchestrator-dev-rg \
  --query "properties.configuration.ingress.fqdn" \
  --output tsv

az containerapp show \
  --name voice-python \
  --resource-group ai-voice-orchestrator-dev-rg \
  --query "properties.configuration.ingress.fqdn" \
  --output tsv
```

### **5. Set Environment Variables**

```bash
# Set production environment variables for voice-node
az containerapp update \
  --name voice-node \
  --resource-group ai-voice-orchestrator-dev-rg \
  --set-env-vars \
    NODE_ENV=production \
    DATABASE_URL="your-database-url" \
    REDIS_URL="your-redis-url" \
    JWT_SECRET="your-jwt-secret" \
    VOICE_PROVIDER="exotel"

# Set production environment variables for voice-python
az containerapp update \
  --name voice-python \
  --resource-group ai-voice-orchestrator-dev-rg \
  --set-env-vars \
    NODE_ENV=production \
    DATABASE_URL="your-database-url" \
    REDIS_URL="your-redis-url" \
    JWT_SECRET="your-jwt-secret"
```

## 🔍 **Verify Setup**

After running these commands:

1. **Check ingress is enabled**: Azure Portal → Container Apps → voice-node → Ingress should show "External"
2. **Get your URLs**: Run the "Get Your App URLs" commands above
3. **Test health endpoints**: 
   - `https://your-node-app-url.azurecontainerapps.io/health`
   - `https://your-python-app-url.azurecontainerapps.io/health`

## ⚠️ **Important Notes**

- **Replace placeholder values** with your actual connection strings
- **Run these commands in order**
- **Check Azure Portal** to verify changes
- **Test URLs** before updating the workflow

---

**Next**: Update the workflow with your real URLs and trigger deployment!

