# 🔍 **How to Get Azure Secrets from Portal**

## **1. REDIS_URL** 🔴

### **If you have Azure Redis Cache:**
1. **Azure Portal** → Search "Redis" → Select your Redis cache
2. **Left menu** → **Access keys**
3. **Copy** the **Primary connection string**
4. **Format**: `redis://username:password@hostname:port`

### **If you DON'T have Redis Cache:**
```bash
# Create Redis Cache
az redis create \
  --name voice-redis-cache \
  --resource-group ai-voice-orchestrator-dev-rg \
  --location "Central India" \
  --sku Basic \
  --vm-size c0
```

---

## **2. DATABASE_URL** 🗄️

### **From your PostgreSQL database:**
1. **Azure Portal** → Search "voiceorchestrator-db"
2. **Left menu** → **Connection strings**
3. **Copy** the **PostgreSQL** connection string
4. **Format**: `postgresql://username:password@hostname:5432/database_name`

### **Alternative - Get from Overview:**
1. **Azure Portal** → **voiceorchestrator-db** → **Overview**
2. **Copy** the **Server name**: `voiceorchestrator-db.postgres.database.azure.com`
3. **Construct URL**: `postgresql://username:password@voiceorchestrator-db.postgres.database.azure.com:5432/postgres`

---

## **3. JWT_SECRET** 🔐

### **Generate a secure secret:**
```bash
# Option 1: Generate random string
openssl rand -hex 32

# Option 2: Use online generator
# Go to: https://generate-secret.vercel.app/32

# Option 3: Use this example (replace with your own)
jwt-secret-voice-agent-2024-super-secure-key-change-me
```

### **Requirements:**
- **Minimum 32 characters**
- **Mix of letters, numbers, symbols**
- **Never share or commit to code**

---

## **4. STORAGE_CONNECTION_STRING** 💾

### **From your Storage Account:**
1. **Azure Portal** → Search "voiceorchestratorstorage"
2. **Left menu** → **Access keys**
3. **Copy** the **Connection string** (key1)
4. **Format**: `DefaultEndpointsProtocol=https;AccountName=voiceorchestratorstorage;AccountKey=your-key;EndpointSuffix=core.windows.net`

---

## **5. Quick Azure CLI Commands** ⚡

```bash
# Get Redis connection string
az redis list-keys \
  --name your-redis-name \
  --resource-group ai-voice-orchestrator-dev-rg

# Get Database connection string
az postgres flexible-server show-connection-string \
  --server-name voiceorchestrator-db \
  --admin-user your-username \
  --database-name postgres

# Get Storage connection string
az storage account show-connection-string \
  --name voiceorchestratorstorage \
  --resource-group ai-voice-orchestrator-dev-rg
```

---

## **🎯 Example Values (Replace with YOUR actual values)**

```
REDIS_URL=redis://default:your-password@voice-redis-cache.redis.cache.windows.net:6380
DATABASE_URL=postgresql://username:password@voiceorchestrator-db.postgres.database.azure.com:5432/postgres
JWT_SECRET=jwt-secret-voice-agent-2024-super-secure-key-change-me-now
STORAGE_CONNECTION_STRING=DefaultEndpointsProtocol=https;AccountName=voiceorchestratorstorage;AccountKey=your-key;EndpointSuffix=core.windows.net
```

---

## **⚠️ Important Notes**

- **Never commit these to code**
- **Use different values for staging vs production**
- **Rotate secrets regularly**
- **Test with staging first**

---

**Next**: Add these to GitHub Secrets and trigger your deployment! 🚀

