import assert from 'node:assert/strict';
import { execFile } from 'node:child_process';
import { once } from 'node:events';
import { mkdtemp, rm } from 'node:fs/promises';
import { createServer } from 'node:http';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { promisify } from 'node:util';
import { fileURLToPath } from 'node:url';
import { test } from 'node:test';
import { installLocalLaunchStatus } from './reopen-local.mjs';

const run = promisify(execFile);
const launcher = fileURLToPath(new URL('./reopen-local.mjs', import.meta.url));

test('reopening uses the same loopback app and workspace and rejects other listeners', async t => {
  const otherWorkspace = await mkdtemp(join(tmpdir(), 'furu-reopen-test-'));
  t.after(() => rm(otherWorkspace, { recursive: true }));
  let status;
  installLocalLaunchStatus({
    config: { base: '/workspace/', root: process.cwd() },
    middlewares: { use: handler => { status = handler; } },
  }, 'application-under-test');
  const server = createServer((request, response) => {
    if (request.url === '/redirect/__furu_launcher_status') {
      response.writeHead(302, { Location: '/workspace/__furu_launcher_status' }).end();
      return;
    }
    status(request, response, () => response.writeHead(404).end());
  });
  server.listen(0, '127.0.0.1');
  await once(server, 'listening');
  t.after(() => server.close());
  const local = 'http://127.0.0.1:' + server.address().port;
  const probe = async (base, app, cwd = process.cwd()) =>
    (await run(process.execPath, [launcher, local + base, app], { cwd })).stdout.trim();

  assert.equal(await probe('/workspace/', 'application-under-test'), local + '/workspace/');
  assert.equal(await probe('/workspace/', 'another-app'), '');
  assert.equal(await probe('/workspace/', 'application-under-test', otherWorkspace), '');
  assert.equal(await probe('/redirect/', 'application-under-test'), '');
  assert.equal(await probe('/unrecognized/', 'application-under-test'), '');
});
