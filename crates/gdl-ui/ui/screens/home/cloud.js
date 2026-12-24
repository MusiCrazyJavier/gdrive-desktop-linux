// Navegador de nuvem: lista os arquivos e pastas do Drive (Meu Drive, Compartilhados comigo e
// Drives compartilhados ligados) sem abrir o navegador, navega pelas pastas e cria, abre, copia
// o vínculo, compartilha ou manda para a lixeira. A lógica de estado fica aqui; o serviço expõe
// `cloud_roots`, `cloud_list`, `cloud_create`, `cloud_trash`, `cloud_open` e `cloud_link`.

import {
  attempt, confirmDialog, crumbs, el, errorText, icon, menuButton, stylesheet, toast, toastError,
} from '../../components.js';
import { formatDate, formatSize } from '../../format.js';
import { currentAccount } from '../../state.js';
import { iconFor } from '../search/model.js';

const state = { account: null, roots: [], root: null, folderId: '', listing: null, query: '' };
const ui = {};

export async function render(ctx) {
  const { api, t } = ctx;
  const account = currentAccount();
  if (state.account !== account) {
    Object.assign(state, { account, roots: [], root: null, folderId: '', listing: null, query: '' });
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
  ui.rootSelect.addEventListener('change', () => load(ui.rootSelect.value));
  ui.filter = el('input', {
    type: 'search', class: 'cloud-filter', placeholder: t('cloud-filter'),
    'aria-label': t('cloud-filter'), value: state.query,
  });
  ui.filter.addEventListener('input', () => {
    state.query = ui.filter.value;
    drawList();
  });
  ui.refresh = el('button', { class: 'tonal cloud-refresh', onclick: () => load(state.folderId) }, t('cloud-refresh'));
  ui.actions = el('div', { class: 'cloud-actions' });
  ui.crumbs = el('nav', { class: 'crumbs cloud-crumbs', 'aria-label': t('cloud-title') });
  ui.notice = el('p', { class: 'empty cloud-notice', role: 'status' });
  ui.list = el('ul', { class: 'list cloud-list' });
  const page = el('div', { class: 'cloud' },
    el('header', { class: 'cloud-header' },
      el('h1', {}, t('cloud-title')),
      el('div', { class: 'cloud-toolbar' }, ui.rootSelect, ui.filter, ui.refresh)),
    ui.actions,
    ui.crumbs,
    ui.notice,
    ui.list);
  await css;
  await load(state.folderId);
  return page;
}

async function load(folderId) {
  const { api, t } = ui.ctx;
  try {
    const listing = await api.call('cloud_list', { folder_id: folderId });
    state.listing = listing;
    state.folderId = folderId;
    state.root = listing.root;
    if ([...ui.rootSelect.options].some((option) => option.value === listing.root.id)) {
      ui.rootSelect.value = listing.root.id;
    }
    drawAll();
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
  const { t } = ui.ctx;
  const canCreate = Boolean(state.listing?.can_create);
  ui.actions.hidden = !canCreate;
  ui.actions.replaceChildren(...(canCreate ? [
    createButton('cloud-new-folder', 'folder', 'folder'),
    createButton('cloud-new-document', 'document', 'description'),
    createButton('cloud-new-spreadsheet', 'spreadsheet', 'table_chart'),
    createButton('cloud-new-presentation', 'presentation', 'slideshow'),
  ] : []));
}

function createButton(labelKey, kind, iconName) {
  const { api, t } = ui.ctx;
  const button = el('button', {
    class: `tonal cloud-create cloud-create-${kind}`,
    onclick: async () => {
      button.disabled = true;
      try {
        await api.call('cloud_create', { parent_id: state.folderId, kind });
        toast(t('cloud-created'));
        await load(state.folderId);
      } catch (error) {
        toastError(error);
        button.disabled = false;
      }
    },
  }, icon(iconName), el('span', {}, t(labelKey)));
  return button;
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

function rowMenu(entry) {
  const { api, t } = ui.ctx;
  const items = [];
  if (entry.is_dir && entry.origin !== 'shared') {
    items.push({ id: 'open-folder', label: t('cloud-open-folder'), action: () => load(entry.id) });
  }
  items.push({
    id: 'open-web',
    label: t('row-open-web'),
    action: () => attempt(api.call('cloud_open', { item_id: entry.id })),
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
    toast(t('cloud-deleted'));
    await load(state.folderId);
  });
}
