#!/usr/bin/env python3
"""
Connection Test Script for Voice Agent
Tests Redis and Database connections
"""

import os
import redis
import psycopg2
from psycopg2 import pool
import sys
from datetime import datetime

# Test configuration - Replace with your actual URLs
REDIS_URL = os.getenv('REDIS_URL', 'redis://localhost:6379')
DATABASE_URL = os.getenv('DATABASE_URL', 'postgresql://localhost:5432/test')

def hide_password_in_url(url):
    """Hide password in URL for display"""
    if '@' in url:
        return url.split('@')[0].split('//')[0] + '//***@' + url.split('@')[1]
    return url

def test_redis():
    """Test Redis connection"""
    print('1️⃣ Testing Redis Connection...')
    print(f'   URL: {hide_password_in_url(REDIS_URL)}')
    
    try:
        # Parse Redis URL
        client = redis.from_url(REDIS_URL)
        
        # Test connection
        client.ping()
        print('   ✅ Redis connected successfully')
        
        # Test basic operations
        client.set('test-key', 'test-value')
        value = client.get('test-key')
        
        if value and value.decode() == 'test-value':
            print('   ✅ Redis read/write test passed')
        else:
            print('   ❌ Redis read/write test failed')
        
        client.delete('test-key')
        client.close()
        print('   ✅ Redis disconnected cleanly\n')
        return True
        
    except Exception as error:
        print('   ❌ Redis connection failed:')
        print(f'   Error: {str(error)}\n')
        return False

def test_database():
    """Test Database connection"""
    print('2️⃣ Testing Database Connection...')
    print(f'   URL: {hide_password_in_url(DATABASE_URL)}')
    
    try:
        # Test connection
        conn = psycopg2.connect(DATABASE_URL)
        cursor = conn.cursor()
        
        print('   ✅ Database connected successfully')
        
        # Test basic query
        cursor.execute('SELECT NOW() as current_time')
        result = cursor.fetchone()
        print(f'   ✅ Database query test passed - Server time: {result[0]}')
        
        # Test if voice_agent tables exist (optional)
        try:
            cursor.execute("""
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema = 'public' 
                AND (table_name LIKE '%voice%' OR table_name LIKE '%agent%')
            """)
            
            tables = cursor.fetchall()
            if tables:
                print(f'   ✅ Found {len(tables)} voice/agent related tables')
            else:
                print('   ⚠️  No voice/agent tables found (this might be normal)')
        except Exception:
            print('   ⚠️  Could not check for voice/agent tables (this might be normal)')
        
        cursor.close()
        conn.close()
        print('   ✅ Database disconnected cleanly\n')
        return True
        
    except Exception as error:
        print('   ❌ Database connection failed:')
        print(f'   Error: {str(error)}\n')
        return False

def test_jwt_secret():
    """Test JWT Secret"""
    print('3️⃣ Testing JWT Secret...')
    
    jwt_secret = os.getenv('JWT_SECRET', 'test-secret')
    
    if len(jwt_secret) < 32:
        print('   ⚠️  JWT Secret is shorter than 32 characters (recommended)')
    else:
        print('   ✅ JWT Secret length is adequate')
    
    if jwt_secret in ['test-secret', 'change-me-in-prod']:
        print('   ❌ JWT Secret is using default value - CHANGE THIS!')
        return False
    else:
        print('   ✅ JWT Secret is not using default value')
    
    print('   ✅ JWT Secret validation passed\n')
    return True

def main():
    """Main test function"""
    print('🚀 Starting Voice Agent Connection Tests\n')
    
    redis_test = test_redis()
    db_test = test_database()
    jwt_test = test_jwt_secret()
    
    print('📊 Test Results Summary:')
    print(f'   Redis: {"✅ PASS" if redis_test else "❌ FAIL"}')
    print(f'   Database: {"✅ PASS" if db_test else "❌ FAIL"}')
    print(f'   JWT Secret: {"✅ PASS" if jwt_test else "❌ FAIL"}')
    
    if redis_test and db_test and jwt_test:
        print('\n🎉 All tests passed! Your connections are ready for production.')
        sys.exit(0)
    else:
        print('\n⚠️  Some tests failed. Please check your connection strings.')
        sys.exit(1)

if __name__ == '__main__':
    main()

