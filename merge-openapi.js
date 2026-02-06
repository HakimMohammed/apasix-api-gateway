// merge-openapi.js
import express from 'express';
import fetch from 'node-fetch';

const app = express();
const port = 3000;

const GATEWAY_URL = "http://apisix:9080"
const LIBRARY_DOCS = GATEWAY_URL + "/api/library/docs"
const DEALERSHIP_DOCS = GATEWAY_URL + "/api/dealership/docs"


// Services to merge
const services = [
    { name: 'Library', url: LIBRARY_DOCS },
    { name: 'Dealership', url: DEALERSHIP_DOCS }
];

app.get('/openapi-global.json', async (req, res) => {
    let globalSpec = {
        openapi: '3.0.0',
        info: {
            title: 'Global API',
            version: '1.0.0'
        },
        paths: {},
        components: {}
    };

    for (const service of services) {
        const r = await fetch(service.url);
        const spec = await r.json();

        // Merge paths
        globalSpec.paths = { ...globalSpec.paths, ...spec.paths };

        // Merge components
        globalSpec.components = {
            ...globalSpec.components,
            ...(spec.components || {})
        };

        // Optionally rewrite servers
        globalSpec.servers = [{ url: GATEWAY_URL }]; // point to API Gateway
    }

    res.json(globalSpec);
});

app.listen(port, () => console.log(`OpenAPI merge service running on port ${port}`));
