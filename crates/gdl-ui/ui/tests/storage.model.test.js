import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  bytesToDataUrl, codeMatches, newConfirmCode, totalBytes, usageSegments,
} from '../screens/storage/model.js';

const GB = 1024 ** 3;
const parts = (overview) => usageSegments(overview).map((s) => [s.key, s.bytes, s.percent]);
const percents = (overview) => usageSegments(overview).map((s) => s.percent);

test('drive sem a lixeira, lixeira, outros serviços e livre', () => {
  assert.deepEqual(
    parts({ quota_used: 60, quota_total: 100, drive_used: 50, trash_used: 10 }),
    [
      ['drive', 40, 40],
      ['trash', 10, 10],
      ['other', 10, 10],
      ['free', 40, 40],
    ],
  );
});

test('as porcentagens somam 100 mesmo com arredondamento', () => {
  const sum = (overview) => percents(overview).reduce((a, b) => a + b, 0);
  assert.equal(sum({ quota_used: 1, quota_total: 3, drive_used: 1, trash_used: 0 }), 100);
  assert.equal(sum({ quota_used: 7, quota_total: 100, drive_used: 5, trash_used: 2 }), 100);
  assert.equal(sum({ quota_used: 0, quota_total: 10, drive_used: 0, trash_used: 0 }), 100);
});

test('cota estourada não deixa o livre negativo', () => {
  assert.deepEqual(
    parts({ quota_used: 150, quota_total: 100, drive_used: 140, trash_used: 20 }),
    [
      ['drive', 120, 80],
      ['trash', 20, 13],
      ['other', 10, 7],
      ['free', 0, 0],
    ],
  );
});

test('armazenamento ilimitado usa só o ocupado e zera o livre', () => {
  assert.deepEqual(
    parts({ quota_used: 30, quota_total: -1, drive_used: 20, trash_used: 5 }),
    [
      ['drive', 15, 50],
      ['trash', 5, 17],
      ['other', 10, 33],
      ['free', 0, 0],
    ],
  );
  assert.deepEqual(percents({ quota_used: 0, quota_total: -1, drive_used: 0, trash_used: 0 }), [0, 0, 0, 0]);
});

test('lixeira maior que o Drive não fica negativa', () => {
  assert.deepEqual(
    parts({ quota_used: 10, quota_total: 100, drive_used: 4, trash_used: 9 }),
    [
      ['drive', 0, 0],
      ['trash', 4, 4],
      ['other', 6, 6],
      ['free', 90, 90],
    ],
  );
});

test('código aleatório de quatro dígitos casa com o que o usuário digita', () => {
  assert.equal(newConfirmCode(() => 0), '0000');
  assert.equal(newConfirmCode(() => 0.1234), '1234');
  assert.equal(newConfirmCode(() => 0.9999), '9999');
  const code = newConfirmCode();
  assert.match(code, /^\d{4}$/);
  assert.equal(codeMatches(` ${code} `, code), true);
  assert.equal(codeMatches(code === '0000' ? '0001' : '0000', code), false);
  assert.equal(codeMatches('', code), false);
});

test('bytes das miniaturas viram data URL e os tamanhos somam', () => {
  assert.equal(bytesToDataUrl([1, 2, 3]), 'data:image/png;base64,AQID');
  assert.equal(bytesToDataUrl(new Uint8Array([1, 2, 3]), 'image/jpeg'), 'data:image/jpeg;base64,AQID');
  assert.equal(totalBytes([{ size: 10 }, { size: 0 }, { size: 5 }]), 15);
  assert.equal(totalBytes([]), 0);
});
