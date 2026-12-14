import { createHash } from 'node:crypto';
import { realpathSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const endpoint = '__furu_launcher_status';
function workspaceId(root) {
  const path = realpathSync.native(root);
  return createHash('sha256').update(process.platform === 'win32' ? path.toLowerCase() : path).digest('hex');
}

export function installLocalLaunchStatus(server, app) {
  const { base, root } = server.config;
  const body = JSON.stringify({ app, workspace: workspaceId(root) });
  server.middlewares.use((request, response, next) => {
    if (request.method !== 'GET' || request.url !== base + endpoint) return next();
    const host = request.headers.host?.split(':')[0];
    if (host !== 'localhost' && host !== '127.0.0.1') {
      response.writeHead(404).end();
      return;
    }
    response.writeHead(200, {
      'Content-Type': 'application/json',
      'Content-Length': Buffer.byteLength(body),
      'Cache-Control': 'no-store',
    });
    response.end(body);
  });
}

async function runningDevelopmentUrl(url, app) {
  try {
    const response = await fetch(new URL(endpoint, url), {
      redirect: 'error',
      signal: AbortSignal.timeout(900),
    });
    const length = Number(response.headers.get('content-length'));
    if (!response.ok || response.headers.get('content-type') !== 'application/json' || length <= 0 || length > 1024) return;
    const running = await response.json();
    if (running?.app === app && running.workspace === workspaceId(process.cwd())) return url.href;
  } catch {
    // The normal launcher handles a missing or occupied port.
  }
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const url = new URL(process.argv[2]);
  const app = process.argv[3];
  if (url.protocol !== 'http:' || !['localhost', '127.0.0.1'].includes(url.hostname) || !url.port
      || url.search || url.hash || url.username || url.password || !url.pathname.endsWith('/')) {
    throw new Error('Expected a loopback application URL.');
  }
  const running = await runningDevelopmentUrl(url, app);
  if (running) console.log(running);
}
