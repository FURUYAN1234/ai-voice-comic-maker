import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import OpenAI from 'openai';
import { GoogleGenerativeAI } from '@google/generative-ai';
import * as pipeline from '../pipeline-cancellation.js';
import { chatOptions, completedText, lookupOpenAIPronunciations, terminalOpenAIError } from '../openai-chat-contract.js';
import { synthesizeGeminiTts } from '../server/gemini-tts.mjs';

const read = name => readFileSync(new URL('../' + name, import.meta.url), 'utf8').replace(/\r\n/g, '\n');
const server = read('server.js');
const AsyncFunction = Object.getPrototypeOf(async function () {}).constructor;
const unknown = '提供元での処理結果は不明です。再送前にジョブと保存履歴を確認してください。';
// Messages sent by local-api-check/session.mjs.
const stops = [
  [409, '通信が中断されました。' + unknown],
  [409, '応答を安全に表示できませんでした。' + unknown],
  [409, '応答が上限 1048576 B を超えました。' + unknown],
  [403, 'request-not-allowed'],
];
const key = { gemini: 'AIza-test', openai: 'sk-test' };

async function withProvider(replies, run) {
  const original = globalThis.fetch;
  let calls = 0;
  globalThis.fetch = async url => {
    const [status, message] = replies[Math.min(calls++, replies.length - 1)];
    if (status !== 200) return Response.json({ error: { message } }, { status });
    return Response.json(String(url).includes('openai')
      ? { choices: [{ finish_reason: 'stop', message: { content: message } }] }
      : { candidates: [{ finishReason: 'STOP', content: { parts: [{ text: message }] } }] });
  };
  try { return { ...await run().then(value => ({ value }), error => ({ error })), calls }; }
  finally { globalThis.fetch = original; }
}

function block(from, opening) {
  const start = server.indexOf(opening, server.indexOf(from));
  assert.ok(start > 0, opening);
  const indent = server.slice(server.lastIndexOf('\n', start) + 1, start);
  return server.slice(start, server.indexOf('\n' + indent + '}', start) + indent.length + 2);
}
const loops = {
  'openai connection': block("app.post('/api/apikey'", 'for (const modelName of modelsToTry) {'),
  'gemini connection': block('const modelsToTry = AI_MODELS.gemini.text', 'for (const modelName of modelsToTry) {'),
  'openai vision': block("app.post('/api/analyze/", 'for (const modelName of modelsToAttempt) {'),
  'gemini vision': block('// Gemini ロジック', 'for (const modelName of modelsToAttempt) {'),
  'openai correction': block('const correctionModels = fallbackModels', 'for (const modelName of correctionModels) {'),
  'gemini correction': block('const correctionModels = buildFallbackSequence', 'for (const modelName of correctionModels) {'),
};
function runLoop(body) {
  return new AsyncFunction('openai', 'genAI', 'pipeline', 'chatOptions', 'completedText', 'terminalOpenAIError', `
    const { callOpenAI, runCancellableAi, throwIfSessionCancelled } = pipeline;
    const modelsToTry = ['first', 'second'], modelsToAttempt = modelsToTry, correctionModels = modelsToTry;
    const session = {}, sessionId = 'test', prompt = 'x', correctionPrompt = 'x', dataUrl = 'data:,', mimeType = 'image/png', base64Image = '';
    const AI_TIMEOUTS = { keyCheck: 5000, vision: 5000, correction: 5000 }, selectedOpenAIModel = 'first';
    const modelStatus = { attempted: [], correctionAttempted: [] }, sessionLog = () => {}, console = { log() {} };
    let workingModel, lastError, responseText, runtimeModel, success, correctedText, correctionSuccess, lastCorrectionError;
    ${body}
    return workingModel || success || correctionSuccess;
  `)(new OpenAI({ apiKey: key.openai }), new GoogleGenerativeAI(key.gemini), pipeline, chatOptions, completedText, terminalOpenAIError);
}

for (const [name, body] of Object.entries(loops)) {
  test(`${name}: an API-check stop is sent once; ordinary errors still try the next model`, async () => {
    for (const reply of stops) {
      const { error, calls } = await withProvider([reply], () => runLoop(body));
      assert.equal(calls, 1, reply.join(' '));
      assert.equal(error?.code, 'API_CHECK_STOPPED');
      assert.doesNotMatch(error.message, /https?:|APIキーが無効/);
    }
    for (const reply of [[404, 'model not found'], [409, 'conflict'], [429, 'busy'], [503, 'unavailable']]) {
      const { value, calls } = await withProvider([reply, [200, '{}']], () => runLoop(body));
      assert.equal(calls, 2, reply.join(' '));
      assert.ok(value);
    }
  });
}

test('ordinary 403 replies are not reported as an API-check stop', () => {
  for (const error of [{ status: 403, message: 'PERMISSION_DENIED' }, { status: 403, message: 'model request-not-allowed here' },
    { status: 409, message: 'request-not-allowed' }, { status: 500, message: unknown }, null]) {
    assert.equal(pipeline.apiCheckStop(error), null);
  }
});

test('pronunciation keeps the dictionary text and does not resend after an API-check stop', async () => {
  const body = block('async function resolveUnknownEnglishWords', 'async function resolveUnknownEnglishWords');
  for (const engine of ['gemini', 'openai']) {
    const make = () => new Function('pipeline', 'sdk', 'lookupOpenAIPronunciations', 'runtimeApiKey', 'runtimeEngine', `
      const { API_CHECK_STOPPED, runCancellableAi, throwIfSessionCancelled } = pipeline;
      const sessions = new Map([['test', {}]]), aiPronunciationCache = new Map(), sessionLog = () => {}, process = { env: {} };
      const AI_MODELS = { gemini: { lite: ['first', 'second'] } }, AI_TIMEOUTS = { pronunciation: 5000 };
      ${body.replaceAll("await import('openai')", '{ default: sdk.OpenAI }').replaceAll("await import('@google/generative-ai')", 'sdk')}
      return resolveUnknownEnglishWords;
    `)(pipeline, { OpenAI, GoogleGenerativeAI }, lookupOpenAIPronunciations, key[engine], engine);
    for (const reply of stops) {
      const resolve = make();
      const { value, calls } = await withProvider([reply], async () => [await resolve('Orionです', 'test'), await resolve('Orionだ', 'test')]);
      assert.deepEqual(value, ['Orionです', 'Orionだ']);
      assert.equal(calls, 1, engine + ' ' + reply.join(' '));
    }
    const resolve = make();
    const { value } = await withProvider([[503, 'busy'], [200, '{"Orion":"オリオン"}']],
      async () => [await resolve('Orionです', 'test'), await resolve('Orionだ', 'test')]);
    assert.equal(value[1], 'オリオンだ');
  }
});

test('Gemini TTS explains an API-check stop and keeps the ordinary HTTP error', async () => {
  const speak = () => synthesizeGeminiTts({ key: key.gemini, text: 'x', signal: new AbortController().signal });
  for (const reply of stops) {
    const { error, calls } = await withProvider([reply], speak);
    assert.equal(calls, 1);
    assert.equal(error.code, 'API_CHECK_STOPPED');
  }
  for (const status of [403, 409, 500]) {
    const { error } = await withProvider([[status, 'ordinary']], speak);
    assert.match(error.message, new RegExp(`HTTP ${status}`));
  }
});

test('connection screen shows the stop reason instead of calling the key invalid', async () => {
  const app = read('src/App.jsx');
  const start = app.indexOf('  const handleSetApiKey = async () => {');
  const body = app.slice(start, app.indexOf('\n  };', start) + 5);
  const submit = async data => {
    let shown;
    await new AsyncFunction('localApiFetch', 'setError', `
      const geminiKey = 'AIza-test', apiChecking = false, abortControllerRef = { current: null }, openaiModel = '';
      const setApiChecking = () => {}, applyApiConnection = () => {};
      ${body}
      return handleSetApiKey();
    `)(async () => Response.json(data), value => { shown = value; });
    return shown;
  };
  assert.equal(await submit({ valid: false, code: 'API_CHECK_STOPPED', error: '停止理由' }), '停止理由');
  assert.equal(await submit({ valid: false, error: 'x' }), 'APIキーが無効です。正しいキーを入力してください。');
  assert.equal(await submit({ valid: true, engine: 'gemini' }), null);
});
