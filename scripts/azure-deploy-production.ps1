# Production Azure Deployment Script
# Voice Agent Orchestrator - Enterprise Setup

param(
    [Parameter(Mandatory=$true)]
    [string]$SubscriptionId,
    
    [Parameter(Mandatory=$true)]
    [string]$ResourceGroupName = "voice-agent-prod-rg",
    
    [Parameter(Mandatory=$true)]
    [string]$Location = "East US",
    
    [Parameter(Mandatory=$true)]
    [string]$Environment = "prod"
)

# Configuration Variables
$ACR_NAME = "voiceagentacr$(Get-Random -Maximum 9999)"
$CAE_NAME = "voice-agent-cae"
$PG_SERVER_NAME = "voice-agent-pg-$(Get-Random -Maximum 9999)"
$STORAGE_NAME = "voiceagentstg$(Get-Random -Maximum 9999)"
$REDIS_NAME = "voice-agent-redis-$(Get-Random -Maximum 9999)"
$KEYVAULT_NAME = "voice-agent-kv-$(Get-Random -Maximum 9999)"
$APPGW_NAME = "voice-agent-appgw"
$VNET_NAME = "voice-agent-vnet"
$SUBNET_NAME = "voice-agent-subnet"
$APPGW_SUBNET_NAME = "appgw-subnet"

Write-Host "🚀 Starting Production Azure Deployment..." -ForegroundColor Green
Write-Host "📋 Configuration:" -ForegroundColor Yellow
Write-Host "   Subscription: $SubscriptionId"
Write-Host "   Resource Group: $ResourceGroupName"
Write-Host "   Location: $Location"
Write-Host "   Environment: $Environment"
Write-Host ""

# Set subscription
az account set --subscription $SubscriptionId

# Create Resource Group
Write-Host "📦 Creating Resource Group..." -ForegroundColor Blue
az group create --name $ResourceGroupName --location $Location --tags Environment=$Environment Project="VoiceAgent"

# Create Virtual Network
Write-Host "🌐 Creating Virtual Network..." -ForegroundColor Blue
az network vnet create `
    --resource-group $ResourceGroupName `
    --name $VNET_NAME `
    --address-prefix 10.0.0.0/16 `
    --subnet-name $SUBNET_NAME `
    --subnet-prefix 10.0.1.0/24

# Create Application Gateway Subnet
Write-Host "🌐 Creating Application Gateway Subnet..." -ForegroundColor Blue
az network vnet subnet create `
    --resource-group $ResourceGroupName `
    --vnet-name $VNET_NAME `
    --name $APPGW_SUBNET_NAME `
    --address-prefix 10.0.2.0/24

# Create Azure Database for PostgreSQL (Flexible Server)
Write-Host "🗄️ Creating PostgreSQL Flexible Server..." -ForegroundColor Blue
az postgres flexible-server create `
    --resource-group $ResourceGroupName `
    --name $PG_SERVER_NAME `
    --location $Location `
    --admin-user voiceadmin `
    --admin-password $(az account show --query id -o tsv | ForEach-Object { [System.Web.Security.Membership]::GeneratePassword(16, 4) }) `
    --sku-name Standard_D4s_v3 `
    --tier GeneralPurpose `
    --public-access 0.0.0.0-255.255.255.255 `
    --storage-size 128 `
    --version 15 `
    --high-availability ZoneRedundant `
    --zone 1 2 3

# Create database
az postgres flexible-server db create `
    --resource-group $ResourceGroupName `
    --server-name $PG_SERVER_NAME `
    --database-name voiceagent

# Create Azure Storage Account (Premium)
Write-Host "🗂️ Creating Premium Storage Account..." -ForegroundColor Blue
az storage account create `
    --resource-group $ResourceGroupName `
    --name $STORAGE_NAME `
    --location $Location `
    --sku Premium_LRS `
    --kind BlockBlobStorage `
    --access-tier Hot `
    --https-only true `
    --min-tls-version TLS1_2

# Create blob container
az storage container create `
    --account-name $STORAGE_NAME `
    --name voice-agent-files `
    --public-access off

# Create Azure Cache for Redis (Premium)
Write-Host "⚡ Creating Redis Cache (Premium)..." -ForegroundColor Blue
az redis create `
    --resource-group $ResourceGroupName `
    --name $REDIS_NAME `
    --location $Location `
    --sku Premium `
    --vm-size P1 `
    --enable-non-ssl-port false `
    --minimum-tls-version 1.2

# Create Azure Key Vault
Write-Host "🔒 Creating Key Vault..." -ForegroundColor Blue
az keyvault create `
    --resource-group $ResourceGroupName `
    --name $KEYVAULT_NAME `
    --location $Location `
    --sku standard `
    --enable-soft-delete true `
    --enable-purge-protection true `
    --retention-days 90

# Create Azure Container Registry (Premium)
Write-Host "📦 Creating Container Registry (Premium)..." -ForegroundColor Blue
az acr create `
    --resource-group $ResourceGroupName `
    --name $ACR_NAME `
    --sku Premium `
    --location $Location `
    --admin-enabled true

# Create Container Apps Environment
Write-Host "🐳 Creating Container Apps Environment..." -ForegroundColor Blue
az containerapp env create `
    --resource-group $ResourceGroupName `
    --name $CAE_NAME `
    --location $Location `
    --infrastructure-subnet-resource-id "/subscriptions/$SubscriptionId/resourceGroups/$ResourceGroupName/providers/Microsoft.Network/virtualNetworks/$VNET_NAME/subnets/$SUBNET_NAME" `
    --internal-only false

# Create Application Gateway
Write-Host "🌐 Creating Application Gateway..." -ForegroundColor Blue
az network public-ip create `
    --resource-group $ResourceGroupName `
    --name "${APPGW_NAME}-pip" `
    --allocation-method Static `
    --sku Standard

az network application-gateway create `
    --resource-group $ResourceGroupName `
    --name $APPGW_NAME `
    --location $Location `
    --vnet-name $VNET_NAME `
    --subnet $APPGW_SUBNET_NAME `
    --public-ip-address "${APPGW_NAME}-pip" `
    --sku Standard_v2 `
    --capacity 2 `
    --http-settings-cookie-based-affinity Disabled `
    --http-settings-port 80 `
    --http-settings-protocol Http `
    --frontend-port 80 `
    --routing-rule-type Basic

# Store secrets in Key Vault
Write-Host "🔐 Storing secrets in Key Vault..." -ForegroundColor Blue

# Get connection strings
$PG_CONNECTION_STRING = az postgres flexible-server show-connection-string --server-name $PG_SERVER_NAME --admin-user voiceadmin --admin-password $(az postgres flexible-server show --name $PG_SERVER_NAME --resource-group $ResourceGroupName --query administratorLoginPassword -o tsv) --database-name voiceagent --query connectionStrings.psql -o tsv
$STORAGE_CONNECTION_STRING = az storage account show-connection-string --resource-group $ResourceGroupName --name $STORAGE_NAME --query connectionString -o tsv
$REDIS_CONNECTION_STRING = az redis list-keys --resource-group $ResourceGroupName --name $REDIS_NAME --query primaryKey -o tsv

# Store in Key Vault
az keyvault secret set --vault-name $KEYVAULT_NAME --name "postgres-connection-string" --value $PG_CONNECTION_STRING
az keyvault secret set --vault-name $KEYVAULT_NAME --name "storage-connection-string" --value $STORAGE_CONNECTION_STRING
az keyvault secret set --vault-name $KEYVAULT_NAME --name "redis-connection-string" --value $REDIS_CONNECTION_STRING
az keyvault secret set --vault-name $KEYVAULT_NAME --name "jwt-secret" --value $(az account show --query id -o tsv | ForEach-Object { [System.Web.Security.Membership]::GeneratePassword(32, 8) })

Write-Host ""
Write-Host "✅ Production Azure Infrastructure Created!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Resource Summary:" -ForegroundColor Yellow
Write-Host "   Resource Group: $ResourceGroupName"
Write-Host "   PostgreSQL Server: $PG_SERVER_NAME"
Write-Host "   Storage Account: $STORAGE_NAME"
Write-Host "   Redis Cache: $REDIS_NAME"
Write-Host "   Key Vault: $KEYVAULT_NAME"
Write-Host "   Container Registry: $ACR_NAME"
Write-Host "   Container Apps Environment: $CAE_NAME"
Write-Host "   Application Gateway: $APPGW_NAME"
Write-Host ""
Write-Host "🔧 Next Steps:" -ForegroundColor Cyan
Write-Host "   1. Configure Microsoft Entra External ID tenant"
Write-Host "   2. Build and push Docker images to ACR"
Write-Host "   3. Deploy Container Apps with secrets from Key Vault"
Write-Host "   4. Configure Application Gateway routing"
Write-Host "   5. Set up monitoring and alerts"
Write-Host ""
Write-Host "📝 Save these values for container deployment:" -ForegroundColor Magenta
Write-Host "   ACR_NAME=$ACR_NAME"
Write-Host "   CAE_NAME=$CAE_NAME"
Write-Host "   KEYVAULT_NAME=$KEYVAULT_NAME"
Write-Host "   PG_SERVER_NAME=$PG_SERVER_NAME"
Write-Host "   STORAGE_NAME=$STORAGE_NAME"
Write-Host "   REDIS_NAME=$REDIS_NAME"
