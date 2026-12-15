// Pastas conectadas: as pastas do computador sincronizadas, de todas as contas, com "Abrir pasta"
// e "Parar de sincronizar"; "Adicionar pasta" leva à aba "Meu computador" das Preferências. Aqui
// também ficam as subpastas excluídas da sincronização (`ExcludedFolders`), salvas na hora.

import { attempt, el, toast } from '../../components.js';
import { folderItems } from '../folder-actions.js';
import { folderName } from '../preferences/folders.js';

function excludedList(pref) {
  try {
    const value = JSON.parse(pref?.value ?? '[]');
    return Array.isArray(value) ? value : [];
  } catch {
    return [];
  }
}

export async function render(ctx) {
  const { api, t, home } = ctx;
  const [folders, prefs] = await Promise.all([
    api.call('local_folders'),
    api.call('preferences').catch(() => []),
  ]);
  const excludedPref = prefs.find((p) => p.key === 'ExcludedFolders');
  const excluded = excludedList(excludedPref);
  const managed = Boolean(excludedPref?.managed);
  const saveExcluded = (next, message) =>
    attempt(api.call('set_preferences', { values: [['ExcludedFolders', JSON.stringify(next)]] }), () => {
      toast(message);
    });
  const pickExcluded = async () => {
    const dir = await api.pickFolder(t('pref-pick-folder')).catch(() => null);
    if (!dir || excluded.includes(dir)) return;
    saveExcluded([...excluded, dir], t('pref-excluded-added', { name: folderName(dir) }));
  };
  return el('div', { class: 'view-stack' },
    el('ul', { class: 'local-folders' }, folderItems(ctx, folders, home.status.accounts.length > 1)),
    el('button', { class: 'filled', onclick: () => api.openScreen('preferences', 'computer') }, t('pref-add-folder')),
    el('h2', {}, t('pref-excluded-folders')),
    el('p', { class: 'meta' }, t('pref-excluded-folders-text')),
    el('ul', { class: 'local-folders excluded-folders' }, ...(excluded.length
      ? excluded.map((path) => el('li', { class: 'local-folder', 'data-path': path },
        el('div', { class: 'field' },
          el('strong', {}, folderName(path)),
          el('span', { class: 'path' }, path)),
        el('button', {
          class: 'text',
          disabled: managed,
          onclick: () => saveExcluded(excluded.filter((p) => p !== path),
            t('pref-excluded-removed', { name: folderName(path) })),
        }, t('pref-excluded-remove'))))
      : [el('li', { class: 'empty' }, t('pref-excluded-empty'))])),
    el('fieldset', { class: 'pref', 'data-key': 'ExcludedFolders', disabled: managed },
      el('button', { class: 'tonal add-excluded-folder', onclick: pickExcluded },
        t('pref-add-excluded-folder')),
      managed ? el('span', { class: 'meta managed-note' }, t('pref-managed')) : []));
}
