#!/usr/bin/env node
/**
 * Voice Agent App Test Script
 * Tests your live application endpoints
 */

const https = require('https');
const http = require('http');

// Your app URL from Azure Portal
const APP_URL = 'https://voice-node.nicemushroom-dca5e876.centralindia.azurecontainerapps.io';

console.log('🧪 Testing Voice Agent Application...\n');
console.log(`📍 App URL: ${APP_URL}\n`);

// Test function
function testEndpoint(url, description) {
    return new Promise((resolve) => {
        console.log(`🔍 Testing: ${description}`);
        console.log(`   URL: ${url}`);
        
        const client = url.startsWith('https') ? https : http;
        
        const req = client.get(url, (res) => {
            let data = '';
            
            res.on('data', (chunk) => {
                data += chunk;
            });
            
            res.on('end', () => {
                console.log(`   Status: ${res.statusCode}`);
                console.log(`   Headers: ${JSON.stringify(res.headers, null, 2)}`);
                
                if (res.statusCode >= 200 && res.statusCode < 300) {
                    console.log(`   ✅ ${description} - SUCCESS`);
                    console.log(`   Response: ${data.substring(0, 200)}${data.length > 200 ? '...' : ''}`);
                } else {
                    console.log(`   ❌ ${description} - FAILED (Status: ${res.statusCode})`);
                }
                console.log('');
                resolve({ success: res.statusCode < 400, status: res.statusCode, data });
            });
        });
        
        req.on('error', (error) => {
            console.log(`   ❌ ${description} - ERROR: ${error.message}`);
            console.log('');
            resolve({ success: false, error: error.message });
        });
        
        req.setTimeout(10000, () => {
            console.log(`   ⏰ ${description} - TIMEOUT`);
            console.log('');
            req.destroy();
            resolve({ success: false, error: 'timeout' });
        });
    });
}

// Main test function
async function runTests() {
    console.log('🚀 Starting Voice Agent Tests...\n');
    
    const tests = [
        { url: `${APP_URL}/health`, description: 'Health Check' },
        { url: `${APP_URL}/`, description: 'Main Endpoint' },
        { url: `${APP_URL}/api/health`, description: 'API Health Check' },
        { url: `${APP_URL}/status`, description: 'Status Endpoint' },
        { url: `${APP_URL}/ping`, description: 'Ping Endpoint' }
    ];
    
    const results = [];
    
    for (const test of tests) {
        const result = await testEndpoint(test.url, test.description);
        results.push({ ...test, ...result });
    }
    
    // Summary
    console.log('📊 Test Results Summary:');
    console.log('='.repeat(50));
    
    results.forEach(result => {
        const status = result.success ? '✅ PASS' : '❌ FAIL';
        console.log(`${status} - ${result.description} (${result.status || 'ERROR'})`);
    });
    
    const successCount = results.filter(r => r.success).length;
    const totalCount = results.length;
    
    console.log('='.repeat(50));
    console.log(`📈 Success Rate: ${successCount}/${totalCount} (${Math.round(successCount/totalCount*100)}%)`);
    
    if (successCount > 0) {
        console.log('\n🎉 Your Voice Agent is responding!');
        console.log('🔗 App is accessible at:', APP_URL);
    } else {
        console.log('\n⚠️  No endpoints responded successfully.');
        console.log('🔧 Check your app configuration and logs.');
    }
    
    console.log('\n📋 Next Steps:');
    console.log('1. Check Azure Container App logs for errors');
    console.log('2. Verify environment variables are set');
    console.log('3. Test with your actual voice agent endpoints');
    console.log('4. Configure webhooks/callbacks if needed');
}

// Run tests
runTests().catch(error => {
    console.error('💥 Test runner failed:', error);
    process.exit(1);
});

