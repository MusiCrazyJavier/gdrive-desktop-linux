// Armazenamento: a cota da conta numa barra segmentada, a lixeira do Meu Drive (restaurar,
// apagar de vez e esvaziar) e os arquivos mais pesados, com vista prévia pela miniatura do
// Google — sem baixar o arquivo inteiro. As ações irreversíveis pedem um código aleatório de
// quatro dígitos. A lógica sem DOM fica em `storage/model.js`.

import {
  attempt, confirmDialog, el, icon, pager, stylesheet, toast, toastError,
} from '../components.js';
import { formatDate, formatSize } from '../format.js';
import { paginate } from './home/model.js';
import { iconFor } from './search/model.js';
import {
  bytesToDataUrl, codeMatches, imageMime, newConfirmCode, totalBytes, usageSegments,
} from './storage/model.js';

const SEGMENT_LABELS = {
  drive: 'storage-drive',
  trash: 'storage-trash',
  other: 'storage-other',
  free: 'storage-free',
};
const TRASH_PAGE_SIZE = 50;

const screen = {
  ctx: null, ui: null, overview: null, trash: null, heavy: null, heavyLoaded: false,
  trashPage: 1, asked: 0,
};
// Itens que acabaram de sair da lixeira: ficam escondidos até a listagem do Drive refletir a
// mudança (evita o item reaparecer no redesenho enquanto o Drive ainda responde a lista antiga).
const hiddenTrash = new Set();
// A operação de esvaziar a lixeira sobrevive à troca de seção nas Preferências: o estado fica
// aqui e a barra de progresso reaparece se o usuário voltar para Armazenamento.
const emptyingState = { active: false, ids: [] };

export async function renderSection(ctx) {
  const css = stylesheet('screens/storage.css');
  screen.ctx = ctx;
  screen.overview = null;
  screen.trash = null;
  screen.heavy = null;
  screen.heavyLoaded = false;
  screen.trashPage = 1;
  const { t } = ctx;

  const quotaBody = el('div', { class: 'storage-quota-body' });
  const trashSummary = el('span', { class: 'meta storage-trash-summary' });
  const trashList = el('ul', { class: 'list storage-list storage-trash-list' });
  const trashPager = el('div', { class: 'storage-pager' });
  const trashEmpty = el('p', { class: 'empty storage-trash-empty', hidden: true }, t('storage-trash-empty'));
  const emptyButton = el('button', {
    class: 'text storage-danger storage-empty-trash', disabled: true, onclick: () => emptyTrash(),
  }, t('storage-empty-trash'));
  const heavyList = el('ul', { class: 'list storage-list storage-heavy-list' });
  const heavyEmpty = el('p', { class: 'empty storage-heavy-empty', hidden: true }, t('storage-heavy-empty'));
  const heavyButton = el('button', {
    class: 'tonal storage-heavy-load', onclick: () => loadHeavy(),
  }, t('storage-heavy-load'));
  const notice = el('p', { class: 'empty storage-notice', role: 'alert', hidden: true });
  const emptying = el('div', {
    class: 'storage-emptying',
    role: 'status',
    'aria-live': 'polite',
    hidden: !emptyingState.active,
  },
  el('span', { class: 'storage-emptying-label' }, t('storage-emptying')),
  el('div', { class: 'storage-emptying-track' },
    el('div', { class: 'storage-emptying-fill' })));
  const refreshButton = el('button', {
    class: 'tonal storage-refresh', disabled: true,
    onclick: () => refresh({ clearHidden: true }),
  }, t('cloud-refresh'));

  const ui = {
    quotaBody, trashSummary, trashList, trashPager, trashEmpty, emptyButton,
    heavyList, heavyEmpty, heavyButton, notice, emptying, refreshButton,
  };
  screen.ui = ui;
  const loadingText = el('p', { class: 'meta storage-loading-text' }, t('storage-loading'));
  quotaBody.replaceChildren(loadingText);
  trashSummary.textContent = t('storage-loading');

  const node = el(
    'div',
    { class: 'storage' },
    el('div', { class: 'storage-head' },
      el('h1', {}, t('storage-title')),
      refreshButton),
    emptying,
    notice,
    el('section', { class: 'storage-card storage-quota' },
      el('h2', {}, t('storage-quota-title')),
      quotaBody),
    el('section', { class: 'storage-card storage-trash-card' },
      el('div', { class: 'storage-card-head' },
        el('div', { class: 'storage-card-title' },
          el('h2', {}, t('storage-trash')),
          trashSummary),
        emptyButton),
      el('p', { class: 'meta storage-hint' }, t('storage-trash-hint')),
      trashEmpty,
      trashList,
      trashPager),
    el('section', { class: 'storage-card storage-heavy-card' },
      el('div', { class: 'storage-card-head' },
        el('h2', {}, t('storage-heavy-title')),
        heavyButton),
      el('p', { class: 'meta storage-hint' }, t('storage-heavy-text')),
      heavyEmpty,
      heavyList),
  );
  screen.node = node;
  await css;
  // A consulta ao Drive pode demorar (lixeira grande ou rede lenta): o painel já aparece com
  // "Carregando…" e, se passar de alguns segundos, avisa que está demorando mais que o normal.
  const slow = setTimeout(() => {
    if (screen.ui === ui && !screen.overview) {
      loadingText.textContent = t('storage-loading-slow');
      if (!screen.trash) trashSummary.textContent = t('storage-loading-slow');
    }
  }, 8000);
  refresh().finally(() => clearTimeout(slow));
  return node;
}

export async function render(root, ctx) {
  root.replaceChildren(await renderSection(ctx));
}

async function refresh({ clearHidden = false } = {}) {
  const { api, t } = screen.ctx;
  const ui = screen.ui;
  if (!ui) return false;
  if (clearHidden) hiddenTrash.clear();
  const asked = ++screen.asked;
  ui.refreshButton.disabled = true;
  try {
    const [overview, trash] = await Promise.all([
      api.call('storage_overview'), api.call('trash_list'),
    ]);
    if (asked !== screen.asked || screen.ui !== ui) return false;
    const present = new Set(trash.map((item) => item.id));
    for (const id of [...hiddenTrash]) {
      if (!present.has(id)) hiddenTrash.delete(id);
    }
    const visibleTrash = trash.filter((item) => !hiddenTrash.has(item.id));
    screen.overview = overview;
    screen.trash = visibleTrash;
    ui.notice.hidden = true;
    drawOverview(overview);
    drawTrash(visibleTrash);
    if (screen.heavyLoaded) {
      try {
        const heavy = await api.call('storage_heavy');
        if (asked !== screen.asked || screen.ui !== ui) return false;
        screen.heavy = heavy;
        drawHeavy(heavy);
      } catch (error) {
        toastError(error);
      }
    }
    return true;
  } catch (error) {
    if (asked !== screen.asked || screen.ui !== ui) return false;
    ui.notice.hidden = false;
    ui.notice.textContent = t('storage-load-failed');
    toastError(error);
    if (!screen.overview) {
      ui.quotaBody.replaceChildren(el('p', { class: 'empty' }, t('storage-load-failed')));
      ui.trashSummary.textContent = '';
      ui.trashEmpty.textContent = t('storage-load-failed');
      ui.trashEmpty.hidden = false;
    }
    return false;
  } finally {
    if (asked === screen.asked && screen.ui === ui) ui.refreshButton.disabled = false;
  }
}

function drawOverview(overview) {
  const { t, locale } = screen.ctx;
  const ui = screen.ui;
  const limited = overview.quota_total > 0;
  const parts = usageSegments(overview).filter((part) => limited || part.key !== 'free');
  const summary = limited
    ? t('storage-quota-summary', {
      used: formatSize(overview.quota_used, locale),
      total: formatSize(overview.quota_total, locale),
    })
    : t('storage-quota-unlimited', { used: formatSize(overview.quota_used, locale) });
  const bar = el('div', {
    class: 'storage-bar', role: 'img', 'aria-label': t('storage-quota-bar'),
  }, parts.map(({ key, bytes, percent }) => {
    const segment = el('span', { class: `storage-segment segment-${key}` });
    segment.style.width = `${percent}%`;
    if (bytes > 0) segment.style.minWidth = '3px';
    return segment;
  }));
  const legend = el('ul', { class: 'legend storage-legend' }, parts.map(({ key, bytes }) =>
    el('li', {},
      el('span', { class: `dot storage-dot segment-${key}` }),
      `${t(SEGMENT_LABELS[key])} · ${formatSize(bytes, locale)}`)));
  ui.quotaBody.replaceChildren(el('p', { class: 'storage-summary' }, summary), bar, legend);
}

function drawTrash(items) {
  const { t, locale } = screen.ctx;
  const ui = screen.ui;
  // O total autoritativo é o da cota (inclui os filhos das pastas na lixeira).
  const bytes = items.length
    ? Math.max(screen.overview?.trash_used ?? 0, totalBytes(items))
    : 0;
  ui.trashSummary.textContent =
    `${t('storage-trash-count', { count: items.length })} · ${formatSize(bytes, locale)}`;
  ui.emptying.hidden = !emptyingState.active;
  ui.trashList.setAttribute('aria-busy', String(emptyingState.active));
  ui.emptyButton.disabled = emptyingState.active || items.length === 0;
  ui.trashEmpty.textContent = t('storage-trash-empty');
  ui.trashEmpty.hidden = items.length > 0;
  const page = paginate(items, screen.trashPage, TRASH_PAGE_SIZE);
  screen.trashPage = page.page;
  ui.trashList.replaceChildren(...page.rows.map((item) => storageRow(item, [
    el('button', {
      class: 'text storage-restore', disabled: emptyingState.active,
      onclick: () => restoreTrash(item),
    }, t('storage-trash-restore')),
    el('button', {
      class: 'text storage-danger storage-delete', disabled: emptyingState.active,
      onclick: () => deleteTrash(item),
    }, t('storage-trash-delete')),
  ])));
  ui.trashPager.replaceChildren(...(page.pages > 1
    ? [pager(t, page, (delta) => {
      screen.trashPage = page.page + delta;
      drawTrash(screen.trash ?? []);
    })]
    : []));
}

function drawHeavy(items) {
  const { t } = screen.ctx;
  const ui = screen.ui;
  ui.heavyEmpty.hidden = items.length > 0;
  ui.heavyList.replaceChildren(...items.map((item) => storageRow(item, [
    el('button', {
      class: 'text storage-heavy-open',
      onclick: () => attempt(screen.ctx.api.call('cloud_open', { item_id: item.id })),
    }, t('storage-heavy-open')),
    el('button', {
      class: 'text storage-danger storage-heavy-trash', onclick: () => trashHeavy(item),
    }, t('cloud-delete')),
  ])));
}

function storageRow(item, actions) {
  const { t, locale } = screen.ctx;
  const meta = [];
  if (item.is_folder) meta.push(t('cloud-folder'));
  else meta.push(formatSize(item.size, locale));
  if (item.modified_ms > 0) meta.push(formatDate(item.modified_ms, locale));
  const buttons = [];
  if (item.has_thumbnail) {
    buttons.push(el('button', {
      class: 'text storage-preview-open', onclick: () => openPreview(item),
    }, t('storage-preview')));
  }
  buttons.push(...actions);
  return el('li', { class: 'storage-row', 'data-id': item.id },
    el('span', { class: 'storage-icon' }, icon(iconFor(item.mime, item.name))),
    el('div', { class: 'storage-info' },
      el('span', { class: 'name', title: item.name }, item.name),
      meta.length ? el('span', { class: 'meta' }, meta.join(' · ')) : []),
    el('div', { class: 'storage-actions' }, buttons));
}

async function loadHeavy() {
  const { api } = screen.ctx;
  const ui = screen.ui;
  if (!ui) return;
  ui.heavyButton.disabled = true;
  try {
    const items = await api.call('storage_heavy');
    if (screen.ui !== ui) return;
    screen.heavy = items;
    screen.heavyLoaded = true;
    ui.heavyButton.hidden = true;
    drawHeavy(items);
  } catch (error) {
    toastError(error);
  } finally {
    ui.heavyButton.disabled = false;
  }
}

const isStorageVisible = () => screen.node?.isConnected === true;

function updateEmptyingUI() {
  const ui = screen.ui;
  if (!ui) return;
  ui.emptying.hidden = !emptyingState.active;
  if (screen.trash) drawTrash(screen.trash);
  else if (emptyingState.active) ui.emptyButton.disabled = true;
}

// Tira o item (ou a lixeira inteira) da lista na hora; a releitura seguinte confirma no Drive.
function removeFromTrashList(ids) {
  for (const id of ids) hiddenTrash.add(id);
  screen.trash = (screen.trash ?? []).filter((item) => !hiddenTrash.has(item.id));
  if (screen.ui) drawTrash(screen.trash);
}

function restoreTrash(item) {
  const { api, t } = screen.ctx;
  attempt(api.call('trash_restore', { item_id: item.id }), async () => {
    removeFromTrashList([item.id]);
    toast(t('storage-trash-restored'));
    await refresh();
  });
}

// Confirmação forte: mostra um código aleatório de quatro dígitos e só deixa confirmar quando o
// usuário o digita.
function codeDialog({ title, body, confirm }) {
  const { t } = screen.ctx;
  const code = newConfirmCode();
  const input = el('input', {
    type: 'text', class: 'storage-code-input', inputmode: 'numeric', maxlength: 4,
    autocomplete: 'off', 'aria-label': t('storage-confirm-label'), autofocus: true,
  });
  const content = el('div', { class: 'storage-confirm' },
    body,
    el('p', { class: 'storage-confirm-hint' }, t('storage-confirm-hint', { code })),
    el('label', { class: 'storage-code-field' },
      el('span', {}, t('storage-confirm-label')),
      input));
  return confirmDialog({
    title, body: content, confirm, cancel: t('action-cancel'), danger: true,
    ready: () => codeMatches(input.value, code),
  });
}

async function deleteTrash(item) {
  const { api, t, locale } = screen.ctx;
  const size = item.is_folder ? t('cloud-folder') : formatSize(item.size, locale);
  const ok = await codeDialog({
    title: t('storage-delete-title'),
    body: el('p', {}, t('storage-delete-body', { name: item.name, size })),
    confirm: t('storage-trash-delete'),
  });
  if (!ok) return;
  attempt(api.call('trash_delete', { item_id: item.id }), async () => {
    removeFromTrashList([item.id]);
    toast(t('storage-trash-deleted'));
    await refresh();
  });
}

async function emptyTrash() {
  const { api, t, locale } = screen.ctx;
  const items = screen.trash ?? [];
  if (!items.length) return;
  const count = items.length;
  const bytes = Math.max(screen.overview?.trash_used ?? 0, totalBytes(items));
  // Mostra a confirmação na hora; nada é apagado antes do código e do botão de confirmar.
  const ok = await codeDialog({
    title: t('storage-empty-title'),
    body: el('div', { class: 'storage-empty-warning' },
      el('p', {},
        `${t('storage-trash-count', { count })} · ${formatSize(bytes, locale)}`),
      el('p', {}, t('storage-empty-body'))),
    confirm: t('storage-empty-trash'),
  });
  if (!ok || emptyingState.active) return;
  const ids = items.map((entry) => entry.id);
  emptyingState.active = true;
  emptyingState.ids = ids;
  updateEmptyingUI();
  api.call('empty_trash').then(async () => {
    emptyingState.active = false;
    emptyingState.ids = [];
    removeFromTrashList(ids);
    updateEmptyingUI();
    toast(t('storage-trash-emptied'));
    if (isStorageVisible()) await refresh();
  }).catch((error) => {
    emptyingState.active = false;
    emptyingState.ids = [];
    updateEmptyingUI();
    toastError(error);
    if (isStorageVisible()) refresh();
  });
}

async function trashHeavy(item) {
  const { api, t } = screen.ctx;
  const ok = await confirmDialog({
    title: t('cloud-delete-title'),
    body: el('p', {}, t('cloud-delete-body', { name: item.name })),
    confirm: t('cloud-delete'),
    cancel: t('action-cancel'),
    danger: true,
  });
  if (!ok) return;
  attempt(api.call('cloud_trash', { item_id: item.id }), async () => {
    hiddenTrash.delete(item.id);
    toast(t('cloud-deleted'));
    await refresh();
  });
}

// A vista prévia pede ao serviço a miniatura que o Google já gerou (PNG) e a mostra como
// `data:`; o arquivo em si não é baixado.
function openPreview(item) {
  const { api, t } = screen.ctx;
  const body = el('div', { class: 'storage-preview-body' },
    el('p', { class: 'meta storage-preview-name' }, item.name),
    el('p', { class: 'empty storage-preview-status' }, t('storage-preview-loading')));
  const close = el('button', { class: 'filled' }, t('action-close'));
  const dialog = el('dialog', { class: 'dialog storage-preview-dialog' },
    el('h2', { class: 'dialog-title' }, t('storage-preview')),
    body,
    el('div', { class: 'actions' }, close));
  const finish = () => {
    dialog.close();
    dialog.remove();
  };
  close.addEventListener('click', finish);
  dialog.addEventListener('cancel', (event) => {
    event.preventDefault();
    finish();
  });
  document.body.append(dialog);
  dialog.showModal();
  const fail = () => {
    body.replaceChildren(
      el('p', { class: 'meta storage-preview-name' }, item.name),
      el('p', { class: 'empty storage-preview-status' }, t('storage-preview-unavailable')));
  };
  api.call('storage_preview', { item_id: item.id })
    .then((bytes) => {
      if (!bytes?.length) {
        fail();
        return;
      }
      const img = el('img', {
        class: 'storage-preview-img',
        src: bytesToDataUrl(bytes, imageMime(bytes)),
        alt: item.name,
      });
      body.replaceChildren(el('p', { class: 'meta storage-preview-name' }, item.name), img);
    })
    .catch(fail);
}
