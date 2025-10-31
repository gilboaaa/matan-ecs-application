const express = require('express');
const client = require('prom-client');

const app = express();
const register = new client.Registry();
client.collectDefaultMetrics({ register });

const httpRequestCounter = new client.Counter({
  name: 'http_requests_total',
  help: 'Total number of HTTP requests',
  labelNames: ['method', 'route', 'status'],
});
register.registerMetric(httpRequestCounter);

app.get('/', (req, res) => {
  res.send('Hello ECS 👋');
});

app.get('/health', (req, res) => res.status(200).send('ok'));

app.get('/slow', async (req, res) => {
  await new Promise(r => setTimeout(r, Math.random() * 1000));
  res.send('slow-ish');
});

app.use((req, res, next) => {
  res.on('finish', () =>
    httpRequestCounter.inc({ method: req.method, route: req.path, status: res.statusCode })
  );
  next();
});

app.get('/metrics', async (req, res) => {
  res.set('Content-Type', register.contentType);
  res.end(await register.metrics());
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`app listening on :${port}`));
