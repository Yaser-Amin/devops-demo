import test from 'node:test';
import assert from 'node:assert/strict';
import { route } from './server.js';

test('health endpoint reports ok', () => {
  assert.deepEqual(route('/health'), { status: 200, body: { status: 'ok' } });
});

test('unknown path returns 404', () => {
  assert.equal(route('/nope').status, 404);
});

test('ready endpoint reports ready', () => {
  assert.deepEqual(route('/ready'), { status: 200, body: { ready: true } });
});
