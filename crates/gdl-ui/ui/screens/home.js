// Ventana principal: barra superior (búsqueda en línea, pausa, más opciones y cuenta), barra
// lateral reducible con las vistas y el contenido de la vista elegida. Actualiza con los eventos
// de la puente.

import { attempt, el, icon, stylesheet } from '../components.js';
import { accountButton, accountMenu } from './home/account.js';
import { inlineSearch } from './home/inline-search.js';
import { headerFor, shownStatus, statusRedrawsView, withoutAccount } from './home/model.js';
import { moreMenu, runArg } from './home/more.js';
import { screenArg } from '../router.js';
import * as activity from './home/activity.js';
import * as cloud from './home/cloud.js';
import * as folders from './home/folders.js';
import * as notifications from './home/notifications.js';
import * as start from './home/start.js';
import { currentAccount, onAccountChange, setCurrentAccount } from '../state.js';

// Las vistas de la barra lateral (Historial quedó fusionado en Actividad; lo demás vive en
// Preferencias).
const VIEWS = { start, cloud, activity, folders, notifications };
const NAV_ICONS = { start: 'home', cloud: 'cloud', activity: 'sync', folders: 'folder_sync', notifications: 'error_outline' };
const NAV_ORDER = ['start', 'cloud', 'activity', 'folders', 'notifications'];
// Todo de una vez: el login que terminó y la cuenta mostrada que cambió.
const EVERYTHING = { status: true, badge: true, views: Object.keys(VIEWS) };
// Lo que cada evento de la puente actualiza: el encabezado (`status`), el selo de las
// notificaciones (`badge`) y las vistas que muestran lo que cambió.
const EVENTS = {
  'status-changed': { status: true, views: ['start', 'activity'] },
  'activity-changed': { views: ['activity'] },
  'notifications-changed': { badge: true, views: ['notifications'] },
  'local-folders-changed': { views: ['start', 'folders'] },
  'preferences-changed': { views: ['folders'] },
  'login-finished': EVERYTHING,
};
// Durante la sincronización los eventos llegan varias veces por segundo: como máximo una
// actualización cada medio segundo, con lo que se juntó en el intervalo.
const SETTLE_MS = 500;
const SIDEBAR_KEY = 'sidebar-collapsed';

// El estado de la ventana entre las llamadas a `render` (se llama de nuevo cuando el servicio
// vuelve).
const home = { view: 'start', status: null, ctx: null, wired: false, collapsed: readCollapsed() };
// Los pedazos de la página que las actualizaciones reescriben.
const ui = {};
// Lo que falta actualizar y el agendamiento de la próxima actualización.
const due = { status: false, badge: false, view: false };
const pace = { timer: null, running: false, last: 0 };

function readCollapsed() {
  try {
    return globalThis.localStorage?.getItem(SIDEBAR_KEY) === '1';
  } catch {
    return false;
  }
}

export async function render(root, ctx) {
  home.ctx = ctx;
  if (!home.wired) wire(ctx);
  const css = stylesheet('screens/home.css');
  const page = layout(ctx);
  await css;
  root.replaceChildren(page);
  await update({ status: true, badge: true, view: true });
  // El argumento de cuando la ventana abrió vale una vez (`render` corre de nuevo cuando el
  // servicio vuelve).
  if (!home.argDone) {
    home.argDone = true;
    runArg(screenArg(location.search), context());
  }
}

function layout({ api, t }) {
  ui.title = el('h1', { class: 'header-title' });
  ui.subtitle = el('p', { class: 'header-subtitle' });
  ui.pause = el('button', { class: 'header-pause tonal icon-button', hidden: true, onclick: togglePause });
  ui.signIn = el('button', {
    class: 'header-sign-in filled',
    hidden: true,
    onclick: () => api.openScreen('onboarding', `resume:${home.status.account}`),
  }, t('account-sign-in-again'));
  ui.search = inlineSearch(context, t);
  ui.header = el(
    'section',
    { class: 'header', tabindex: '-1', 'aria-live': 'polite' },
    el('div', { class: 'header-text' }, ui.title, ui.subtitle),
  );
  ui.account = el('button', { class: 'account-button icon-button', 'aria-label': t('account-menu') });
  ui.account.addEventListener('click', () => accountMenu(ui.account, context()));
  const more = el('button', { class: 'more-button icon-button', 'aria-label': t('more-options') }, icon('settings'));
  more.addEventListener('click', () => moreMenu(more, context()));
  ui.sidebarToggle = el('button', {
    class: 'icon-button sidebar-toggle',
    onclick: toggleSidebar,
  }, icon('side_panel'));
  ui.navButtons = {};
  const navItems = NAV_ORDER.map((name) => {
    const button = el(
      'button',
      {
        'data-view': name,
        title: t(`view-${name}`),
        'aria-label': t(`view-${name}`),
        onclick: () => show(name),
      },
      icon(NAV_ICONS[name]),
      el('span', { class: 'nav-label' }, t(`view-${name}`)),
      name === 'notifications' ? el('span', { class: 'badge', hidden: true }) : [],
    );
    ui.navButtons[name] = button;
    return button;
  });
  ui.nav = el('nav', { class: 'nav', 'aria-label': t('nav-label') }, ...navItems);
  ui.main = el('main', { class: 'view' });
  ui.body = el('div', { class: 'body' }, ui.nav, ui.main);
  applySidebar();
  return el(
    'div',
    { class: 'home' },
    el('div', { class: 'topbar' }, ui.sidebarToggle, ui.search.node, ui.pause, ui.signIn, more, ui.account),
    ui.body,
  );
}

function applySidebar() {
  if (!ui.body) return;
  ui.body.dataset.collapsed = String(home.collapsed);
  const key = home.collapsed ? 'sidebar-expand' : 'sidebar-collapse';
  const label = home.ctx.t(key);
  ui.sidebarToggle.setAttribute('aria-label', label);
  ui.sidebarToggle.setAttribute('title', label);
  ui.sidebarToggle.setAttribute('aria-expanded', String(!home.collapsed));
}

function toggleSidebar() {
  home.collapsed = !home.collapsed;
  try {
    globalThis.localStorage?.setItem(SIDEBAR_KEY, home.collapsed ? '1' : '0');
  } catch {
    // Sin almacenamiento, el estado vale solo para esta ventana.
  }
  applySidebar();
}

// Lo que las vistas y los menús reciben.
function context() {
  return {
    ...home.ctx,
    home: { status: home.status, show, setUnread, header: ui.header, focusSearch: () => ui.search.focus() },
  };
}

function wire({ api }) {
  home.wired = true;
  api.on('screen-arg', (arg) => {
    if (arg === 'search') ui.search.focus();
    else runArg(arg, context());
  });
  for (const [event, work] of Object.entries(EVENTS)) api.on(event, () => schedule(work));
  // Otra cuenta elegida (aquí o en otra ventana): todo se lee de nuevo.
  onAccountChange(() => schedule(EVERYTHING));
  // Escondida, la ventana no se actualiza; al volver, hace lo que quedó para atrás.
  document.addEventListener('visibilitychange', () => schedule({}));
  // "Há N minutos" anda sozinho.
  setInterval(() => home.status && !document.hidden && updateHeader(), 30_000);
  // Ctrl+Shift+Alt+G lleva el foco al panel de estado.
  document.addEventListener('keydown', (e) => {
    if (e.ctrlKey && e.shiftKey && e.altKey && e.key.toLowerCase() === 'g') {
      e.preventDefault();
      ui.header?.focus();
    }
  });
}

// Junta `work` a lo que falta y agenda la actualización (una por vez, con `SETTLE_MS` entre
// ellas).
function schedule({ status = false, badge = false, views = [] }) {
  due.status ||= status;
  due.badge ||= badge;
  due.view ||= views.includes(home.view);
  if (pace.timer || pace.running || !(due.status || due.badge || due.view)) return;
  pace.timer = setTimeout(flush, Math.max(0, pace.last + SETTLE_MS - Date.now()));
}

async function flush() {
  pace.timer = null;
  if (document.hidden) return;
  const work = { ...due };
  Object.assign(due, { status: false, badge: false, view: false });
  pace.running = true;
  try {
    await update(work);
  } catch {
    // Sin servicio el aviso aparece; el próximo evento intenta de nuevo.
  } finally {
    pace.running = false;
    pace.last = Date.now();
    schedule({});
  }
}

// El encabezado primero: el selo y la vista dependen del `Status` nuevo.
async function update({ status, badge, view }) {
  if (status) {
    const before = home.status?.state;
    await updateStatus();
    view ||= statusRedrawsView(before, home.status.state);
  }
  await Promise.all([badge && updateBadge(), view && showView()]);
}

async function updateStatus() {
  const { api } = home.ctx;
  // Pedir la primera cuenta trae la lista de todas: con ella se confirma la cuenta guardada.
  let status = await api.call('status', { account: '' });
  const shown = currentAccount();
  if (shown && !status.accounts.some((a) => a.email === shown)) {
    // La cuenta mostrada fue desconectada: queda la primera.
    setCurrentAccount('');
  } else if (shown && shown !== status.account) {
    status = await api.call('status');
  }
  const suspicious = await api.call('suspicious_activity').catch(() => false);
  home.status = { ...shownStatus(status), suspicious };
  updateHeader();
}

function updateHeader() {
  const { t, locale } = home.ctx;
  const status = home.status;
  if (!status) return;
  const header = headerFor(status, Date.now(), locale);
  ui.title.textContent = t(...header.title);
  ui.subtitle.textContent = header.subtitle ? t(...header.subtitle) : '';
  ui.pause.hidden = !header.pause;
  ui.pause.classList.toggle('syncing', status.state === 'syncing' && !status.paused);
  if (header.pause) {
    const label = t(header.pause);
    ui.pause.replaceChildren(icon(status.paused ? 'play_arrow' : 'pause'));
    ui.pause.setAttribute('aria-label', label);
    ui.pause.title = label;
  }
  ui.signIn.hidden = !header.signIn;
  ui.nav.hidden = withoutAccount(status.state);
  ui.sidebarToggle.hidden = withoutAccount(status.state);
  accountButton(ui.account, home.ctx.api, status.account);
  ui.header.dataset.state = status.state;
}

function setUnread(count) {
  const badge = ui.nav.querySelector('.badge');
  if (!badge) return;
  badge.hidden = count === 0;
  badge.textContent = String(count);
}

// Con la vista de notificaciones abierta, es ella la que marca todo como leído.
async function updateBadge() {
  if (withoutAccount(home.status?.state) || home.view === 'notifications') return;
  try {
    setUnread((await home.ctx.api.call('notifications')).filter((n) => !n.read).length);
  } catch {
    setUnread(0);
  }
}

function togglePause() {
  attempt(home.ctx.api.call(home.status.paused ? 'resume' : 'pause').then(updateStatus));
}

function show(name) {
  if (!VIEWS[name]) return;
  home.view = name;
  showView();
}

async function showView() {
  const { t, api } = home.ctx;
  for (const button of Object.values(ui.navButtons)) {
    const active = button.dataset.view === home.view;
    button.classList.toggle('active', active);
    button.setAttribute('aria-current', active ? 'page' : 'false');
  }
  ui.main.dataset.view = home.view;
  // Sin cuenta en pie: reconectando las guardadas o leyendo el Drive por primera vez solo avisa;
  // sin ninguna, ofrece el login.
  const state = home.status?.state;
  if (withoutAccount(state)) {
    const message = state === 'indexing'
      ? t('home-indexing', { indexed: home.status.indexed ?? 0 })
      : t(`home-${state}`);
    ui.main.replaceChildren(
      el(
        'div',
        { class: 'card signed-out' },
        el('p', {}, message),
        state === 'signed-out'
          ? el('button', { class: 'filled', onclick: () => api.openScreen('onboarding') }, t('sign-in'))
          : [],
      ),
    );
    return;
  }
  const view = home.view;
  try {
    const content = await VIEWS[view].render(context());
    // Otra vista puede haber sido elegida mientras esta cargaba.
    if (view === home.view) ui.main.replaceChildren(content);
  } catch (error) {
    if (error?.name === 'Unavailable') return;
    ui.main.replaceChildren(el('p', { class: 'view-error' }, error?.message ?? String(error)));
  }
}
