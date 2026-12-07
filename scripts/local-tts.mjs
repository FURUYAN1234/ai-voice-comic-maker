import { execFile, spawn } from 'node:child_process';
import { mkdir, open, readFile, stat } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { promisify } from 'node:util';

const origin = 'http://127.0.0.1:7789';
const version = '1.3.1';
const manifest = JSON.parse(await readFile(new URL('windows-tts-runtimes.json', import.meta.url), 'utf8'));
const sleep = ms => new Promise(resolve => setTimeout(resolve, ms));
const exists = async file => Boolean(await stat(file).catch(() => null));
const execute = promisify(execFile);
const runtimeDirectory = () => path.join(process.env.LOCALAPPDATA, 'FURU Apps', 'ai-voice-comic-maker');
const powershell = () => path.join(process.env.SystemRoot, 'System32', 'WindowsPowerShell', 'v1.0', 'powershell.exe');

async function healthy() {
  try {
    const response = await fetch(origin + '/v1/health', { signal: AbortSignal.timeout(1500) });
    return response.ok && (await response.json()).model === 'supertonic-3';
  } catch { return false; }
}

function run(command, args) {
  return new Promise((resolve, reject) => {
    const process = spawn(command, args, { stdio: 'inherit', windowsHide: true });
    process.once('error', reject);
    process.once('exit', code => code === 0 ? resolve() : reject(new Error(command + ' exited: ' + code)));
  });
}

function installRuntime(engine, root) {
  const setup = fileURLToPath(new URL('setup-windows-tts.ps1', import.meta.url));
  return run(powershell(), ['-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-File', setup,
    '-Engine', engine, '-DataDir', root]);
}

async function voicevoxReady() {
  try {
    const res = await fetch('http://127.0.0.1:50021/version', { signal: AbortSignal.timeout(1500) });
    return res.ok && typeof await res.json() === 'string';
  } catch { return false; }
}

async function findInstalledVoicevox() {
  const lookup = `
    [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
    Get-Command VOICEVOX.exe -CommandType Application -ErrorAction SilentlyContinue |
      ForEach-Object { Split-Path $_.Source -Parent }
    Get-ItemProperty 'HKCU:\\Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\*',
      'HKLM:\\Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\*',
      'HKLM:\\Software\\WOW6432Node\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\*' -ErrorAction SilentlyContinue |
      Where-Object { $_.DisplayName -like '*VOICEVOX*' -and $_.InstallLocation } |
      Select-Object -ExpandProperty InstallLocation`;
  const { stdout } = await execute(powershell(), ['-NoProfile', '-NonInteractive', '-Command', lookup],
    { windowsHide: true, timeout: 12_000 }).catch(() => ({ stdout: '' }));
  const locations = [path.join(process.env.LOCALAPPDATA, 'Programs', 'VOICEVOX'),
    path.join(process.env.LOCALAPPDATA, 'VOICEVOX'), 'C:\\VOICEVOX', 'D:\\VOICEVOX',
    ...[process.env.ProgramFiles, process.env['ProgramFiles(x86)']].filter(Boolean).map(dir => path.join(dir, 'VOICEVOX')),
    ...stdout.split(/\r?\n/).map(dir => dir.trim()).filter(path.isAbsolute)];
  for (const dir of locations) {
    const executable = path.join(dir, 'vv-engine', 'run.exe');
    if (await exists(executable)) return executable;
  }
}

async function startEngine(executable, args, { root, name, ready, env = process.env, timeout }) {
  if (await ready()) return;
  await mkdir(root, { recursive: true });
  const logFile = path.join(root, name + '.log');
  const log = await open(logFile, 'a');
  let fault;
  try {
    const child = spawn(executable, args, {
      cwd: path.dirname(executable), env, detached: true, windowsHide: true, stdio: ['ignore', log.fd, log.fd],
    });
    child.once('error', error => { fault = error.message; });
    child.once('exit', code => { fault = `process ended (${code})`; });
    child.unref();
  } finally {
    await log.close();
  }
  let deadline = Date.now() + timeout;
  while (Date.now() < deadline) {
    if (await ready()) return;
    // Another launcher may have started an engine while this process was binding.
    if (fault) deadline = Math.min(deadline, Date.now() + 5000);
    await sleep(1000);
  }
  throw new Error(`${name} did not start${fault ? ` (${fault})` : ''}. See ${logFile}.`);
}

export async function prepareVoicevox({ install = false } = {}) {
  if (await voicevoxReady()) return;
  if (process.platform !== 'win32' || !process.env.LOCALAPPDATA) {
    if (install) throw new Error('Start VOICEVOX on port 50021.');
    return;
  }
  const root = runtimeDirectory();
  const bundled = path.join(root, manifest.voicevox.directory, 'run.exe');
  let executable = await findInstalledVoicevox();
  if (!executable) {
    if (!await exists(bundled)) {
      if (!install) return;
      await installRuntime('voicevox', root);
    }
    executable = bundled;
  }
  await startEngine(executable, ['--host', '127.0.0.1', '--port', '50021'], {
    root, name: 'voicevox', ready: voicevoxReady, timeout: 120_000,
  });
}

async function runnablePython(python) {
  if (!await exists(python)) return false;
  return execute(python, ['-I', '-B', '-c', 'import onnxruntime, soundfile, supertonic.cli, uvicorn'],
    { windowsHide: true, timeout: 20_000 }).then(() => true, () => false);
}

export async function prepareSupertonic({ install = false } = {}) {
  if (await healthy()) return;
  if (process.platform !== 'win32' || !process.env.LOCALAPPDATA)
    throw new Error('Start the local Supertonic service on port 7789.');
  const root = runtimeDirectory();
  const legacy = path.join(root, 'supertonic-' + version, 'Scripts', 'python.exe');
  const managed = path.join(root, manifest.supertonic.directory, 'python.exe');
  const python = await runnablePython(legacy) ? legacy : managed;
  if (python === managed && !await runnablePython(python)) {
    if (!install) throw new Error('Run the Windows launcher once to prepare Supertonic.');
    await installRuntime('supertonic', root);
  }
  const shared = process.env.USERPROFILE && path.join(process.env.USERPROFILE, '.cache', 'supertonic3');
  const env = {
    ...process.env,
    SUPERTONIC_CACHE_DIR: process.env.SUPERTONIC_CACHE_DIR || (shared && await exists(shared) ? shared : path.join(root, 'supertonic-model')),
    HF_HOME: process.env.HF_HOME || path.join(root, 'supertonic-hub'),
    HF_HUB_DISABLE_IMPLICIT_TOKEN: '1',
  };
  await startEngine(python, ['-I', '-B', '-X', 'utf8', '-m', 'supertonic.cli', 'serve', '--host', '127.0.0.1', '--port', '7789'], {
    root, name: 'supertonic', ready: healthy, env, timeout: 600_000,
  });
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  try {
    const install = process.argv.includes('--install');
    const engines = process.argv.includes('--all')
      ? [['VOICEVOX', prepareVoicevox], ['Supertonic 3', prepareSupertonic]]
      : [['Supertonic 3', prepareSupertonic]];
    const results = await Promise.allSettled(engines.map(([, prepare]) => prepare({ install })));
    for (const [index, result] of results.entries()) {
      const [name] = engines[index];
      if (result.status === 'fulfilled') console.log(`${name} ready.`);
      else console.error(`${name}: ${result.reason.message}`);
    }
    if (results.every(result => result.status === 'rejected')) process.exitCode = 1;
  } catch (error) {
    console.error(error.message);
    process.exitCode = 1;
  }
}
