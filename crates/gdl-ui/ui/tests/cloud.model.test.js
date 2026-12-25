import { test } from 'node:test';
import assert from 'node:assert/strict';
import { updateRecentEntries } from '../screens/home/cloud-model.js';

const recent = () => [
  { id: 'doc', name: 'Documento sem título', mime: 'application/vnd.google-apps.document', is_dir: false, origin: '', owner: '', size: 0, modified_ms: 1 },
  { id: 'folder', name: 'Nova pasta', mime: '', is_dir: true, origin: '', owner: '', size: 0, modified_ms: 2 },
];

test('atualiza o nome e os metadados de um recente renomeado', () => {
  const before = recent();
  const next = updateRecentEntries(before, [
    { id: 'doc', name: 'Prueba 01', mime: 'application/vnd.google-apps.document', is_dir: false, origin: '', owner: '', size: 0, modified_ms: 7 },
  ]);
  assert.notEqual(next, before);
  assert.deepEqual(next.map((item) => [item.id, item.name, item.modified_ms]), [
    ['doc', 'Prueba 01', 7],
    ['folder', 'Nova pasta', 2],
  ]);
});

test('mantém o mesmo vetor quando nada mudou e ignora itens desconhecidos', () => {
  const before = recent();
  const same = updateRecentEntries(before, [
    { id: 'doc', name: 'Documento sem título', mime: 'application/vnd.google-apps.document', is_dir: false, origin: '', owner: '', size: 0, modified_ms: 1 },
  ]);
  assert.equal(same, before);
  const unknown = updateRecentEntries(before, [
    { id: 'outro', name: 'Outro', is_dir: false, size: 0, modified_ms: 3 },
  ]);
  assert.equal(unknown, before);
});

test('atualiza dono e origem de um item compartilhado', () => {
  const before = recent();
  const next = updateRecentEntries(before, [
    { id: 'folder', name: 'Equipe', mime: '', is_dir: true, origin: 'shared', owner: 'Ana Souza', size: 0, modified_ms: 2 },
  ]);
  assert.notEqual(next, before);
  assert.equal(next[1].name, 'Equipe');
  assert.equal(next[1].origin, 'shared');
  assert.equal(next[1].owner, 'Ana Souza');
});
