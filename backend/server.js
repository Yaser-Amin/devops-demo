import http from 'node:http';
import { pathToFileURL } from 'node:url';

export function route(url) {
  if (url === '/health') return { status: 200, body: { status: 'ok' } };
  if (url === '/version') return { status: 200, body: { version: process.env.APP_VERSION ?? 'dev' } };
  if (url === '/ready') return { status: 200, body: { ready: true } };
  return { status: 404, body: { error: 'not found' } };
}

export function createServer() {
  return http.createServer((req, res) => {
    const { status, body } = route(req.url);
    res.writeHead(status, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify(body));
  });
}

if (import.meta.url === pathToFileURL(process.argv[1]).href) {
  const port = process.env.PORT ?? 3000;
  createServer().listen(port, () => console.log(`listening on ${port}`));
}
