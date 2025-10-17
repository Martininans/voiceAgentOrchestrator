# 🧪 **Connection Testing Guide**

## **Yes! I can test your Redis and Database URLs**

I've created test scripts that will verify if your connection strings work correctly. Here's how to use them:

## **Method 1: Node.js Test Script** ⚡

### **Setup:**
```bash
# Install dependencies
npm install redis pg

# Set your environment variables
export REDIS_URL="your-redis-url-here"
export DATABASE_URL="your-database-url-here"
export JWT_SECRET="your-jwt-secret-here"

# Run the test
node test-connections.js
```

### **Method 2: Python Test Script** 🐍

### **Setup:**
```bash
# Install dependencies
pip install redis psycopg2-binary

# Set your environment variables
export REDIS_URL="your-redis-url-here"
export DATABASE_URL="your-database-url-here"
export JWT_SECRET="your-jwt-secret-here"

# Run the test
python test-connections.py
```

## **Method 3: Quick Manual Test** 🔧

### **Test Redis:**
```bash
# Test Redis connection
redis-cli -u "your-redis-url" ping
# Should return: PONG
```

### **Test Database:**
```bash
# Test PostgreSQL connection
psql "your-database-url" -c "SELECT NOW();"
# Should return current timestamp
```

## **What the Tests Check:** ✅

1. **Redis Connection:**
   - ✅ Can connect to Redis server
   - ✅ Can write data
   - ✅ Can read data back
   - ✅ Can disconnect cleanly

2. **Database Connection:**
   - ✅ Can connect to PostgreSQL
   - ✅ Can execute queries
   - ✅ Can check for voice/agent tables
   - ✅ Can disconnect cleanly

3. **JWT Secret:**
   - ✅ Is not using default values
   - ✅ Is long enough (32+ characters)

## **Example Output:** 📊

```
🚀 Starting Voice Agent Connection Tests

1️⃣ Testing Redis Connection...
   URL: redis://***@voice-redis-cache.redis.cache.windows.net:6380
   ✅ Redis connected successfully
   ✅ Redis read/write test passed
   ✅ Redis disconnected cleanly

2️⃣ Testing Database Connection...
   URL: postgresql://***@voiceorchestrator-db.postgres.database.azure.com:5432/postgres
   ✅ Database connected successfully
   ✅ Database query test passed - Server time: 2024-01-15 10:30:45
   ✅ Found 3 voice/agent related tables
   ✅ Database disconnected cleanly

3️⃣ Testing JWT Secret...
   ✅ JWT Secret length is adequate
   ✅ JWT Secret is not using default value
   ✅ JWT Secret validation passed

📊 Test Results Summary:
   Redis: ✅ PASS
   Database: ✅ PASS
   JWT Secret: ✅ PASS

🎉 All tests passed! Your connections are ready for production.
```

## **Common Issues & Fixes:** 🔧

### **Redis Issues:**
- **"Connection refused"** → Check if Redis service is running
- **"Authentication failed"** → Check username/password in URL
- **"SSL/TLS error"** → Add `?ssl=true` to Redis URL

### **Database Issues:**
- **"Connection refused"** → Check if PostgreSQL is running
- **"Authentication failed"** → Check username/password
- **"Database does not exist"** → Check database name in URL

## **Ready to Test?** 🚀

**Just provide me your URLs and I'll help you test them!**

Example format:
```
REDIS_URL=redis://username:password@hostname:port
DATABASE_URL=postgresql://username:password@hostname:port/database
JWT_SECRET=your-secure-secret-key
```

**Or run the test scripts yourself with your actual URLs!**

