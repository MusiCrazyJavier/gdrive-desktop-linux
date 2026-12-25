// Navegador de nuvem: lista os arquivos e pastas do Drive (Meu Drive, Compartilhados comigo e
// Drives compartilhados ligados) sem abrir o navegador, navega pelas pastas e cria, abre, copia
// o vínculo, compartilha ou manda para a lixeira. A lógica de estado fica aqui; o serviço expõe
// `cloud_roots`, `cloud_list`, `cloud_refresh`, `cloud_entries`, `cloud_create`, `cloud_trash`,
// `cloud_open` e `cloud_link`.

import {
  attempt, confirmDialog, crumbs, el, errorText, icon, menuButton, popupMenu, stylesheet, toast,
  toastError,
} from '../../components.js';
import { formatDate, formatSize } from '../../format.js';
import { currentAccount } from '../../state.js';
import { iconFor } from '../search/model.js';
import { updateRecentEntries } from './cloud-model.js';

const RECENT_LIMIT = 8;
const state = {
  account: null, roots: [], root: null, folderId: '', listing: null, query: '', recent: [],
  highlight: null,
};
const ui = {};

function recentKey(account) {
  return `cloud-recent:${account || ''}`;
}

function loadRecent(account) {
  try {
    const raw = JSON.parse(globalThis.localStorage?.getItem(recentKey(account)) ?? '[]');
    if (!Array.isArray(raw)) return [];
    return raw
      .filter((entry) => entry && typeof entry.id === 'string' && typeof entry.name === 'string')
      .slice(0, RECENT_LIMIT);
  } catch {
    return [];
  }
}

function saveRecent() {
  try {
    globalThis.localStorage?.setItem(recentKey(state.account), JSON.stringify(state.recent));
  } catch {
    // Sem armazenamento, os recentes valem só para esta janela.
  }
}

function mergeRecent(entries) {
  const next = updateRecentEntries(state.recent, entries);
  if (next === state.recent) return;
  state.recent = next;
  saveRecent();
}

async function refreshRecentNames() {
  if (!state.recent.length) return;
  try {
    const entries = await ui.ctx.api.call('cloud_entries', {
      ids: state.recent.map((item) => item.id),
    });
    mergeRecent(entries);
  } catch {
    // Sem os metadados atuais do serviço, ficam os nomes guardados.
  }
}

function rememberRecent(entry) {
  if (!entry?.id) return;
  const clean = {
    id: entry.id,
    name: entry.name,
    mime: entry.mime || '',
    is_dir: Boolean(entry.is_dir),
    origin: entry.origin || '',
    owner: entry.owner || '',
    size: entry.size || 0,
    modified_ms: entry.modified_ms || 0,
  };
  state.recent = [clean, ...state.recent.filter((item) => item.id !== clean.id)].slice(0, RECENT_LIMIT);
  saveRecent();
  drawRecent();
}

function forgetRecent(id) {
  const next = state.recent.filter((item) => item.id !== id);
  if (next.length === state.recent.length) return;
  state.recent = next;
  saveRecent();
  drawRecent();
}

export async function render(ctx) {
  const { api, t } = ctx;
  const account = currentAccount();
  if (state.account !== account) {
    Object.assign(state, {
      account, roots: [], root: null, folderId: '', listing: null, query: '',
      recent: loadRecent(account), highlight: null,
    });
  }
  const css = stylesheet('screens/cloud.css');
  const roots = await api.call('cloud_roots');
  state.roots = Array.isArray(roots) ? roots : [];
  if (!state.roots.length) {
    await css;
    return el('p', { class: 'empty' }, t('cloud-empty'));
  }
  if (!state.root || !state.roots.some((r) => r.id === state.root.id)) {
    state.root = state.roots[0];
    state.folderId = state.root.id;
  }
  ui.ctx = ctx;
  ui.rootSelect = el('select', { class: 'cloud-root', 'aria-label': t('cloud-root') },
    state.roots.map((root) => el('option', { value: root.id, selected: root.id === state.root.id }, root.name)));
  ui.rootSelect.addEventListener('change', () => {
    state.query = '';
    if (ui.filter) ui.filter.value = '';
    load(ui.rootSelect.value);
  });
  ui.filter = el('input', {
    type: 'search', class: 'cloud-filter', placeholder: t('cloud-filter'),
    'aria-label': t('cloud-filter'), value: state.query,
  });
  ui.filter.addEventListener('input', () => {
    state.query = ui.filter.value;
    drawList();
  });
  ui.newButton = el('button', {
    type: 'button', class: 'tonal cloud-new', 'aria-haspopup': 'menu', 'aria-label': t('cloud-new'),
  },
    icon('add'),
    el('span', {}, t('cloud-new')),
    el('span', { class: 'cloud-new-chevron' }, icon('chevron_right')));
  ui.newButton.addEventListener('click', () => popupMenu(ui.newButton, newMenu()));
  ui.actions = el('div', { class: 'cloud-actions' });
  ui.refresh = el('button', {
    type: 'button', class: 'tonal cloud-refresh', onclick: () => load(state.folderId, { refresh: true }),
  }, t('cloud-refresh'));
  ui.crumbs = el('nav', { class: 'crumbs cloud-crumbs', 'aria-label': t('cloud-title') });
  ui.recentList = el('ul', { class: 'list cloud-recent-list' });
  ui.recent = el('section', { class: 'cloud-recent', hidden: true },
    el('h2', {}, t('cloud-recent')),
    ui.recentList);
  ui.notice = el('p', { class: 'empty cloud-notice', role: 'status' });
  ui.list = el('ul', { class: 'list cloud-list' });

  const rootControl = el('div', { class: 'cloud-control cloud-root-wrap' },
    icon('folder'),
    ui.rootSelect,
    el('span', { class: 'cloud-chevron' }, icon('chevron_right')));
  const filterControl = el('div', { class: 'cloud-control cloud-filter-wrap' },
    icon('search'),
    ui.filter);
  const page = el('div', { class: 'cloud' },
    el('header', { class: 'cloud-header' },
      el('h1', {}, t('cloud-title')),
      el('div', { class: 'cloud-controls' },
        rootControl,
        filterControl,
        ui.actions,
        ui.refresh)),
    ui.crumbs,
    ui.recent,
    ui.notice,
    ui.list);
  await css;
  await load(state.folderId);
  return page;
}

async function load(folderId, { refresh = false } = {}) {
  const { api, t } = ui.ctx;
  try {
    const listing = await api.call(refresh ? 'cloud_refresh' : 'cloud_list', {
      folder_id: folderId,
    });
    state.listing = listing;
    state.folderId = folderId;
    state.root = listing.root;
    if ([...ui.rootSelect.options].some((option) => option.value === listing.root.id)) {
      ui.rootSelect.value = listing.root.id;
    }
    mergeRecent(listing.entries ?? []);
    await refreshRecentNames();
    drawAll();
    revealHighlight();
  } catch (error) {
    if (error?.name === 'Unavailable') return;
    ui.notice.hidden = false;
    ui.notice.textContent = `${t('cloud-empty')} (${errorText(error)})`;
    ui.list.replaceChildren();
  }
}

function drawAll() {
  drawCrumbs();
  drawActions();
  drawRecent();
  drawList();
}

function drawCrumbs() {
  const chain = state.listing?.crumbs ?? [];
  ui.crumbs.replaceChildren(...crumbs(chain.map((c) => ({ name: c.name })), (i) => {
    const target = chain[i];
    if (target) load(target.id);
  }));
}

function drawActions() {
  const canCreate = Boolean(state.listing?.can_create);
  ui.actions.hidden = !canCreate;
  ui.actions.replaceChildren(...(canCreate ? [ui.newButton] : []));
}

function menuLabel(iconName, key) {
  return el('span', { class: 'cloud-menu-item' },
    icon(iconName),
    el('span', {}, ui.ctx.t(key)));
}

function newMenu() {
  return [
    {
      id: 'new-document',
      label: menuLabel('description', 'cloud-new-document'),
      action: () => create('document'),
    },
    {
      id: 'new-spreadsheet',
      label: menuLabel('table_chart', 'cloud-new-spreadsheet'),
      action: () => create('spreadsheet'),
    },
    {
      id: 'new-presentation',
      label: menuLabel('slideshow', 'cloud-new-presentation'),
      action: () => create('presentation'),
    },
    '-',
    {
      id: 'new-folder',
      label: menuLabel('folder', 'cloud-new-folder'),
      action: () => create('folder'),
    },
  ];
}

async function create(kind) {
  const { api, t } = ui.ctx;
  if (!state.listing?.can_create) return;
  try {
    const created = await api.call('cloud_create', { parent_id: state.folderId, kind });
    rememberRecent(created);
    toast(t('cloud-created'));
    state.query = '';
    if (ui.filter) ui.filter.value = '';
    state.highlight = created.id;
    // Documentos Google abrem no navegador logo depois de criados; a pasta nova fica
    // destacada na lista.
    if (kind !== 'folder') {
      api.call('cloud_open', { item_id: created.id }).catch(toastError);
    }
    await load(state.folderId);
  } catch (error) {
    toastError(error);
  }
}

function revealHighlight() {
  const id = state.highlight;
  if (!id) return;
  state.highlight = null;
  const row = [...ui.list.children].find((item) => item.dataset?.id === id);
  if (!row) return;
  row.classList.add('cloud-row-new');
  row.scrollIntoView({ block: 'nearest' });
  setTimeout(() => row.classList.remove('cloud-row-new'), 2500);
}

function drawRecent() {
  if (!ui.recent) return;
  const entries = state.recent;
  ui.recent.hidden = entries.length === 0;
  ui.recentList.replaceChildren(...entries.map(recentRow));
}

function recentMeta(entry) {
  const { t } = ui.ctx;
  if (entry.is_dir) return t('cloud-folder');
  if (entry.origin === 'shared' && entry.owner) {
    return t('cloud-shared-by', { owner: entry.owner });
  }
  return entry.size > 0 ? formatSize(entry.size, ui.ctx.locale) : '';
}

function recentRow(entry) {
  const meta = recentMeta(entry);
  return el('li', {
    class: 'cloud-recent-row',
    'data-id': entry.id,
    tabindex: '0',
    onclick: () => openEntry(entry),
    onkeydown: (e) => {
      if (e.target !== e.currentTarget) return;
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        openEntry(entry);
      }
    },
  },
    el('span', { class: 'cloud-icon' }, icon(iconFor(entry.mime, entry.name))),
    el('div', { class: 'cloud-text' },
      el('strong', { class: 'name', title: entry.name }, entry.name),
      meta ? el('span', { class: 'meta' }, meta) : []));
}

function drawList() {
  const { t } = ui.ctx;
  const all = state.listing?.entries ?? [];
  const query = state.query.trim().toLocaleLowerCase();
  const entries = query
    ? all.filter((entry) => entry.name.toLocaleLowerCase().includes(query))
    : all;
  ui.notice.hidden = entries.length > 0;
  ui.notice.textContent = entries.length
    ? ''
    : all.length ? t('cloud-no-match', { query: state.query.trim() }) : t('cloud-empty');
  ui.list.replaceChildren(...entries.map(entryRow));
}

function entryMeta(entry) {
  const { t, locale } = ui.ctx;
  const parts = [];
  if (entry.is_dir) parts.push(t('cloud-folder'));
  else if (entry.size > 0) parts.push(formatSize(entry.size, locale));
  if (entry.modified_ms > 0) parts.push(formatDate(entry.modified_ms, locale));
  if (entry.origin === 'shared' && entry.owner) {
    parts.push(t('cloud-shared-by', { owner: entry.owner }));
  }
  return parts.join(' · ');
}

function openEntry(entry) {
  const { api } = ui.ctx;
  rememberRecent(entry);
  if (entry.is_dir && entry.origin !== 'shared') {
    load(entry.id);
    return;
  }
  attempt(api.call('cloud_open', { item_id: entry.id }));
}

function entryRow(entry) {
  const { t } = ui.ctx;
  const meta = entryMeta(entry);
  return el('li', {
    class: 'cloud-row',
    'data-id': entry.id,
    'data-dir': String(entry.is_dir),
    tabindex: '0',
    onclick: (e) => {
      if (e.target.closest('.row-menu')) return;
      openEntry(entry);
    },
    onkeydown: (e) => {
      if (e.target !== e.currentTarget) return;
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        openEntry(entry);
      }
    },
  },
    el('span', { class: 'cloud-icon' }, icon(iconFor(entry.mime, entry.name))),
    el('div', { class: 'cloud-text' },
      el('strong', { class: 'name', title: entry.name }, entry.name),
      meta ? el('span', { class: 'meta' }, meta) : []),
    el('div', { class: 'cloud-action' }, menuButton(t('row-menu'), () => rowMenu(entry))));
}

function openWeb(entry) {
  const { api } = ui.ctx;
  rememberRecent(entry);
  attempt(api.call('cloud_open', { item_id: entry.id }));
}

function rowMenu(entry) {
  const { api, t } = ui.ctx;
  const items = [];
  if (entry.is_dir && entry.origin !== 'shared') {
    items.push({
      id: 'open-folder',
      label: t('cloud-open-folder'),
      action: () => {
        rememberRecent(entry);
        load(entry.id);
      },
    });
  }
  items.push({
    id: 'open-web',
    label: t('row-open-web'),
    action: () => openWeb(entry),
  });
  items.push({
    id: 'copy-link',
    label: t('row-copy-link'),
    action: () => attempt(
      api.call('cloud_link', { item_id: entry.id }).then((url) => api.copy(url)),
      () => toast(t('link-copied'))),
  });
  if (entry.origin !== 'shared') {
    items.push({
      id: 'share',
      label: t('row-share'),
      action: () => api.openScreen('share', `${currentAccount()}/${entry.id}`),
    });
    items.push('-');
    items.push({
      id: 'delete',
      label: t('cloud-delete'),
      action: () => remove(entry),
    });
  }
  return items;
}

async function remove(entry) {
  const { api, t } = ui.ctx;
  const ok = await confirmDialog({
    title: t('cloud-delete-title'),
    body: el('p', {}, t('cloud-delete-body', { name: entry.name })),
    confirm: t('cloud-delete'),
    cancel: t('action-cancel'),
    danger: true,
  });
  if (!ok) return;
  attempt(api.call('cloud_trash', { item_id: entry.id }), async () => {
    forgetRecent(entry.id);
    toast(t('cloud-deleted'));
    await load(state.folderId);
  });
}
