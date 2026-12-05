import test from 'node:test';
import assert from 'node:assert/strict';
import { versionLabel } from './label.js';

test('dev build label', () => {
  assert.equal(versionLabel('dev'), 'Development build');
  assert.equal(versionLabel(undefined), 'Development build');
});

test('release label', () => {
  assert.equal(versionLabel('v1.0.0'), 'Release v1.0.0');
});
