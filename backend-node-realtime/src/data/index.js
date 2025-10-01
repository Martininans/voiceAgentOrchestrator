const config = require('../config');

let backend;

if (config.dataBackend === 'azure_postgres') {
    backend = require('./pgAdapter');
    console.log('🗄️  Using Azure Postgres data backend');
} else {
    // Default to Azure Postgres if no backend specified
    backend = require('./pgAdapter');
    console.log('🗄️  Using Azure Postgres data backend (default)');
}

module.exports = backend;
















