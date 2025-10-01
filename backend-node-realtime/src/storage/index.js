const config = require('../config');

let storage;

if (config.storageBackend === 'azure_blob') {
    storage = require('./azureBlob');
    console.log('🗂️  Using Azure Blob storage backend');
} else {
    // Default to Azure Blob if no backend specified
    storage = require('./azureBlob');
    console.log('🗂️  Using Azure Blob storage backend (default)');
}

module.exports = storage;
















