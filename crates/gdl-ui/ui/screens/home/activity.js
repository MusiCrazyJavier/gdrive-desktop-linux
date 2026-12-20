// Actividad de sincronización e Historial en una sola sección: el estado actual de la cola arriba,
// filtros (Todo / Sincronizados / Eliminados), una lista única con icono, nombre, tamaño, fecha,
// estado y menú por fila. Clic en cualquier fila abre su carpeta contenedora; si el archivo fue
// eliminado y la carpeta ya no existe, avisa.

import { attempt, el, icon, menuButton, pager, toast } from '../../components.js';
import { formatAgo, formatSize } from '../../format.js';
import { currentAccount } from '../../state.js';
import { iconFor } from '../search/model.js';
import { activityRows, filterActivity, paginate, rowActions } from './model.js';

const SIZES = [10, 25, 50];
const FILTERS = ['all', 'synced', 'deleted'];
// El aviso de cada resultado del cancelamiento además de `canceled`.
const CANCEL_TOASTS = { 'too-late': 'upload-finished-first', 'in-use': 'upload-in-use' };

// Orden, filtro y página continúan al recargar (los eventos de actividad llegan todo el tiempo).
const table = { filter: 'all', key: 'time', dir: 'desc', page: 1, size: 10 };

export async function render(ctx) {
  const [activity, history] = await Promise.all([
    ctx.api.call('activity').catch(() => []),
    ctx.api.call('history').catch(() => ({ synced: [], deleted: [] })),
  ]);
  const rows = activityRows(activity, history);
  const view = el('div', { class: 'activity' });
  if (ctx.home?.header) view.append(el('div', { class: 'activity-status' }, ctx.home.header));
  const draw = () => view.replaceChildren(...content(ctx, rows, draw, view.firstChild));
  draw();
  return view;
}

function content(ctx, allRows, draw, statusNode) {
  const { t } = ctx;
  const active = FILTERS.includes(table.filter) ? table.filter : 'all';
  const filtered = filterActivity(allRows, active);
  const count = (id) => filterActivity(allRows, id).length;
  const tabs = el('div', { class: 'activity-filters', role: 'tablist' },
    FILTERS.map((id) =>
      el('button', {
        role: 'tab',
        'data-filter': id,
        'aria-selected': String(id === active),
        onclick: () => {
          table.filter = id;
          table.page = 1;
          draw();
        },
      }, `${t(`activity-filter-${id}`)} (${count(id)})`)));

  const head = [tabs];
  if (!filtered.length) {
    const emptyKey = active === 'all' ? 'activity-empty'
      : active === 'synced' ? 'history-empty-synced' : 'history-empty-deleted';
    head.push(el('p', { class: 'empty' }, t(emptyKey)));
    return [...(statusNode ? [statusNode] : []), ...head];
  }

  const page = paginate(filtered, table.page, table.size);
  table.page = page.page;
  const now = Date.now();
  const rows = page.rows.map((row) => rowElement(ctx, row, now));
  const size = el('select', { 'aria-label': t('page-size') },
    SIZES.map((n) => el('option', { value: n, selected: n === table.size }, String(n))));
  size.addEventListener('change', () => {
    table.size = Number(size.value);
    table.page = 1;
    draw();
  });
  const go = (delta) => {
    table.page += delta;
    draw();
  };
  return [
    ...(statusNode ? [statusNode] : []),
    ...head,
    el('ul', { class: 'list activity-list' }, rows),
    pager(t, page, go, el('label', {}, t('page-size'), size)),
  ];
}

function rowElement(ctx, row, now) {
  const { t, locale } = ctx;
  const mime = row.is_dir ? 'application/vnd.google-apps.folder' : row.mime;
  const menu = menuButton(t('row-menu'), () => rowMenu(row, ctx));
  const parts = [stateText(t, row)];
  if (!row.is_dir && row.size > 0) parts.push(formatSize(row.size, locale));
  parts.push(formatAgo(row.time_ms, now, locale));
  return el('li', {
    class: 'activity-row',
    'data-bucket': row.bucket,
    'data-source': row.source,
    'data-path': row.path,
    title: row.path,
    tabindex: '0',
    onclick: () => openRow(row, ctx),
    onkeydown: (e) => {
      if (e.target !== e.currentTarget) return;
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        openRow(row, ctx);
      }
    },
  },
    el('span', { class: 'activity-icon' }, icon(iconFor(mime, row.name))),
    el('div', { class: 'activity-text' },
      el('strong', { class: 'name' }, row.name),
      row.path ? el('span', { class: 'meta path', title: row.path }, row.path) : [],
      el('span', { class: 'meta activity-meta' }, parts.join(' · '))),
    el('div', { class: 'activity-action', onclick: (e) => e.stopPropagation() }, menu));
}

function stateText(t, row) {
  if (row.source === 'history') return t(`history-action-${row.action}`);
  if (row.percent >= 0 && row.state === 'uploading') {
    return t('activity-uploading-percent', { percent: row.percent });
  }
  return t(`activity-${row.state}`);
}

// Los ítems del menú de una fila. Las eliminadas solo dejan abrir la carpeta; las sincronizadas
// y las de la actividad conservan las acciones del Drive.
function rowMenu(row, { api, t }) {
  const id = row.item_id;
  const open = Boolean(id || row.path);
  const can = row.source === 'activity'
    ? rowActions(row)
    : { open: open && row.bucket === 'synced', share: open && row.bucket === 'synced', cancel: false };
  return [
    { id: 'open-folder', label: t('row-open-folder'), disabled: !open,
      action: () => openRow(row, { api, t }) },
    ...(can.open ? [
      { id: 'open-web', label: t('row-open-web'), disabled: !id,
        action: () => attempt(api.call('open_item', { item_id: id, target: 'web' })) },
      { id: 'share', label: t('row-share'), disabled: !can.share,
        action: () => api.openScreen('share', `${currentAccount()}/${id}`) },
      { id: 'copy-link', label: t('row-copy-link'), disabled: !id,
        action: () => attempt(
          api.call('web_link', { item_id: id }).then((url) => api.copy(url)),
          () => toast(t('link-copied'))) },
    ] : []),
    ...(can.cancel ? [
      { id: 'cancel-upload', label: t('row-cancel-upload'), disabled: false,
        action: () => attempt(api.call('cancel_upload', { item_id: id }), (result) =>
          toast(t(CANCEL_TOASTS[result] ?? 'upload-canceled'))) },
    ] : []),
  ];
}

// Abre la carpeta contenedora. Las filas del historial pasan por `open_history_folder`, que
// prefiere la carpeta local del historial y, si ya no existe, intenta la de la montura; las de
// actividad usan `open_item`.
function openRow(row, { api, t }) {
  const unavailable = () => toast(t('row-folder-unavailable'));
  if (row.source === 'history') {
    api.call('open_history_folder', { item_id: row.item_id || '', path: row.path }).catch(unavailable);
    return;
  }
  api.call('open_item', { item_id: row.item_id, target: 'folder' }).catch(() => {
    api.call('open_history_folder', { item_id: row.item_id || '', path: row.path }).catch(unavailable);
  });
}
