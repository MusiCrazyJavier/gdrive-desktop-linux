// Historial: los últimos 50 archivos sincronizados y los últimos 50 eliminados de la cuenta.
// Cada fila muestra el icono del tipo de archivo al inicio, el nombre, la ruta, la acción y la hora.

import { el, icon } from '../../components.js';
import { formatAgo, formatDate, formatSize } from '../../format.js';
import { iconFor } from '../search/model.js';

const TABS = ['synced', 'deleted'];
const state = { tab: 'synced' };

export async function render(ctx) {
  const data = await ctx.api.call('history');
  const root = el('div', { class: 'history' });
  const draw = () => root.replaceChildren(...content(ctx, data, draw));
  draw();
  return root;
}

function content(ctx, data, draw) {
  const { t } = ctx;
  const active = TABS.includes(state.tab) ? state.tab : 'synced';
  const rows = Array.isArray(data[active]) ? data[active] : [];
  const tabs = el('div', { class: 'history-tabs', role: 'tablist' },
    TABS.map((id) => {
      const count = Array.isArray(data[id]) ? data[id].length : 0;
      return el('button', {
        role: 'tab',
        'data-tab': id,
        'aria-selected': String(id === active),
        onclick: () => { state.tab = id; draw(); },
      }, `${t(`history-tab-${id}`)} (${count})`);
    }));
  const now = Date.now();
  const list = el('ul', { class: 'history-list', role: 'tabpanel' },
    ...(rows.length
      ? rows.map((row) => historyRow(ctx, row, now))
      : [el('li', { class: 'empty' }, t(active === 'synced' ? 'history-empty-synced' : 'history-empty-deleted'))]));
  return [
    el('p', { class: 'meta' }, t('history-text')),
    tabs,
    list,
  ];
}

function historyRow(ctx, row, now) {
  const { t, locale } = ctx;
  const mime = row.is_dir ? 'application/vnd.google-apps.folder' : row.mime;
  const parts = [t(`history-action-${row.action}`)];
  if (!row.is_dir && row.size > 0) parts.push(formatSize(row.size, locale));
  return el('li', { class: 'history-row', 'data-action': row.action },
    el('span', { class: 'history-icon' }, icon(iconFor(mime, row.name))),
    el('div', { class: 'history-text' },
      el('strong', { class: 'name' }, row.name),
      row.path ? el('span', { class: 'meta path', title: row.path }, row.path) : [],
      el('span', { class: 'meta' }, parts.join(' · '))),
    el('time', {
      class: 'meta history-time',
      datetime: new Date(row.time_ms).toISOString(),
      title: formatDate(row.time_ms, locale),
    }, formatAgo(row.time_ms, now, locale)));
}
