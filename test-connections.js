#!/usr/bin/env node
/**
 * Connection Test Script for Voice Agent
 * Tests Redis and Database connections
 */

const redis = require('redis');
const { Pool } = require('pg');

// Test configuration - Replace with your actual URLs
const REDIS_URL = process.env.REDIS_URL || 'redis://localhost:6379';
const DATABASE_URL = process.env.DATABASE_URL || 'postgresql://localhost:5432/test';

console.log('🔍 Testing Voice Agent Connections...\n');

// Test Redis Connection
async function testRedis() {
    console.log('1️⃣ Testing Redis Connection...');
    console.log(`   URL: ${REDIS_URL.replace(/\/\/.*@/, '//***@')}`); // Hide password
    
    try {
        const client = redis.createClient({ url: REDIS_URL });
        
        await client.connect();
        console.log('   ✅ Redis connected successfully');
        
        // Test basic operations
        await client.set('test-key', 'test-value');
        const value = await client.get('test-key');
        
        if (value === 'test-value') {
            console.log('   ✅ Redis read/write test passed');
        } else {
            console.log('   ❌ Redis read/write test failed');
        }
        
        await client.del('test-key');
        await client.disconnect();
        console.log('   ✅ Redis disconnected cleanly\n');
        return true;
        
    } catch (error) {
        console.log('   ❌ Redis connection failed:');
        console.log(`   Error: ${error.message}\n`);
        return false;
    }
}

// Test Database Connection
async function testDatabase() {
    console.log('2️⃣ Testing Database Connection...');
    console.log(`   URL: ${DATABASE_URL.replace(/\/\/.*@/, '//***@')}`); // Hide password
    
    try {
        const pool = new Pool({ connectionString: DATABASE_URL });
        
        // Test connection
        const client = await pool.connect();
        console.log('   ✅ Database connected successfully');
        
        // Test basic query
        const result = await client.query('SELECT NOW() as current_time');
        console.log(`   ✅ Database query test passed - Server time: ${result.rows[0].current_time}`);
        
        // Test if voice_agent tables exist (optional)
        try {
            const tableCheck = await client.query(`
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema = 'public' 
                AND table_name LIKE '%voice%' OR table_name LIKE '%agent%'
            `);
            
            if (tableCheck.rows.length > 0) {
                console.log(`   ✅ Found ${tableCheck.rows.length} voice/agent related tables`);
            } else {
                console.log('   ⚠️  No voice/agent tables found (this might be normal)');
            }
        } catch (tableError) {
            console.log('   ⚠️  Could not check for voice/agent tables (this might be normal)');
        }
        
        client.release();
        await pool.end();
        console.log('   ✅ Database disconnected cleanly\n');
        return true;
        
    } catch (error) {
        console.log('   ❌ Database connection failed:');
        console.log(`   Error: ${error.message}\n`);
        return false;
    }
}

// Test JWT Secret
function testJwtSecret() {
    console.log('3️⃣ Testing JWT Secret...');
    
    const jwtSecret = process.env.JWT_SECRET || 'test-secret';
    
    if (jwtSecret.length < 32) {
        console.log('   ⚠️  JWT Secret is shorter than 32 characters (recommended)');
    } else {
        console.log('   ✅ JWT Secret length is adequate');
    }
    
    if (jwtSecret === 'test-secret' || jwtSecret === 'change-me-in-prod') {
        console.log('   ❌ JWT Secret is using default value - CHANGE THIS!');
        return false;
    } else {
        console.log('   ✅ JWT Secret is not using default value');
    }
    
    console.log('   ✅ JWT Secret validation passed\n');
    return true;
}

// Main test function
async function runTests() {
    console.log('🚀 Starting Voice Agent Connection Tests\n');
    
    const redisTest = await testRedis();
    const dbTest = await testDatabase();
    const jwtTest = testJwtSecret();
    
    console.log('📊 Test Results Summary:');
    console.log(`   Redis: ${redisTest ? '✅ PASS' : '❌ FAIL'}`);
    console.log(`   Database: ${dbTest ? '✅ PASS' : '❌ FAIL'}`);
    console.log(`   JWT Secret: ${jwtTest ? '✅ PASS' : '❌ FAIL'}`);
    
    if (redisTest && dbTest && jwtTest) {
        console.log('\n🎉 All tests passed! Your connections are ready for production.');
        process.exit(0);
    } else {
        console.log('\n⚠️  Some tests failed. Please check your connection strings.');
        process.exit(1);
    }
}

// Run tests
runTests().catch(error => {
    console.error('💥 Test runner failed:', error);
    process.exit(1);
});

