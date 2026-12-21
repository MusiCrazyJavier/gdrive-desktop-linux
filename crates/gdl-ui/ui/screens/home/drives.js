// Drives compartilhados da conta (aba "Unidades compartidas" das Preferências): os ligados abrem
// na pasta (montagem) ou na web; os desligados aparecem como apagados e se ligam na aba
// "Administrar unidades compartidas".

import { attempt, el } from '../../components.js';

export async function render({ api, t }) {
  const drives = await api.call('shared_drives');
  if (!drives.length) {
    return el('div', { class: 'drives-empty-wrap' },
      el('p', { class: 'empty' }, t('drives-empty')));
  }
  const action = (drive, cls, target, label) =>
    el('button', {
      class: `text ${cls}`,
      disabled: !drive.enabled,
      onclick: () => attempt(api.call('open_item', { item_id: drive.id, target })),
    }, t(label));
  return el(
    'ul',
    { class: 'list drives' },
    drives.map((drive) =>
      el(
        'li',
        {},
        el('div', {},
          el('span', { class: 'name' }, drive.name),
          drive.enabled ? [] : el('span', { class: 'meta' }, t('drives-off'))),
        el('div', { class: 'row-actions' },
          action(drive, 'open-folder', 'file', 'drives-open-folder'),
          action(drive, 'open-web', 'web', 'row-open-web')),
      ),
    ),
  );
}
