// Preferências: as abas "Meu computador", "Google Drive" e "Configurações", e o rodapé com
// "Alterações pendentes", Cancelar e Salvar (todas as mudanças num `set_preferences` só). Uma
// chave da política aparece bloqueada. A lógica fica em `preferences/model.js`.

import { attempt, choice, confirmDialog, crumbs, el, icon, saveFooter, stylesheet, toast, toastError } from '../components.js';
import { folderItems, refusalToast } from './folder-actions.js';
import { formatSize } from '../format.js';
import { screenArg } from '../router.js';
import { currentAccount } from '../state.js';
import { disconnect } from './home/disconnect.js';
import { deviceRows } from './preferences/devices.js';
import { configurator, folderArg, folderName, suggestions } from './preferences/folders.js';
import { mirrorConfirm, suggestedMirror } from './preferences/mirror.js';
import * as errorsSection from './errors.js';
import * as notificationSettingsSection from './notification-settings.js';
import * as offlineSection from './offline.js';
import * as storageSection from './storage.js';
import * as sharedSection from './home/shared.js';
import * as drivesSection from './home/drives.js';
import * as aboutSection from './about.js';
import * as sharedDrivesSection from './shared-drives.js';
import {
  diff, fromPrefs, gbToKb, hotkeyFrom, kbToGb, numberOrNull, proxyMode, proxyPatch, validate,
  withIgnorePreset,
} from './preferences/model.js';

// O atalho quando `SearchHotKey` não foi definido (o mesmo `DEFAULT_TRIGGER` da bandeja).
const DEFAULT_HOTKEY = 'Ctrl+Alt+G';
// Os idiomas oferecidos: os três embutidos e os baixados do repositório ao serem escolhidos.
// O nome de cada um fica no próprio idioma; "Automático" vem do `ui.ftl` do idioma atual.
const LANGUAGES = [
  { value: 'es-MX', label: 'Español (México)' },
  { value: 'pt-BR', label: 'Português (Brasil)' },
  { value: 'en', label: 'English' },
  { value: 'zh-CN', label: '中文（简体）' },
  { value: 'hi', label: 'हिन्दी' },
  { value: 'ar', label: 'العربية' },
  { value: 'fr', label: 'Français' },
  { value: 'ru', label: 'Русский' },
  { value: 'nah', label: 'Náhuat' },
  { value: 'yua', label: 'Maya' },
  { value: 'mix', label: 'Mixteco' },
  { value: 'tzo', label: 'Tsotsil' },
];
// O estado entre as chamadas de `render` (ela é chamada de novo quando o serviço volta).
const screen = {
  root: null, ctx: null, section: 'drive', folderArg: null, sharedDrivesArg: '',
  drivesTab: 'list',
  pendingArg: null, asked: 0, listening: null, listeningArg: null, listeningFolders: null,
};
// O que veio do serviço e o que o usuário mudou.
const form = { original: {}, edited: {}, managed: new Set(), limits: {}, mount: '', restartDue: false };
// As pastas do computador (`LocalFolders`), os dispositivos (`Devices`) e as contas, para o
// configurador.
const computer = { folders: [], devices: [], accounts: [], suggested: [] };
// A pasta do Espelho da conta atual (vazia no Stream).
const drive = { mirror: '' };
// Os pedaços que mudam sem redesenhar e a conferência de cada campo com linha de erro.
const ui = { errors: {} };

// As seções do menu lateral, como no Início: as três que editam preferências (com Salvar/Cancelar
// no rodapé) e as demais telas, agora dentro desta janela.
const TABS = ['computer', 'drive', 'settings'];
const SECTIONS = [
  { id: 'computer', icon: 'folder', label: 'pref-tab-computer' },
  { id: 'drive', icon: 'cloud', label: 'pref-tab-drive' },
  { id: 'settings', icon: 'settings', label: 'pref-tab-settings' },
  '-',
  { id: 'storage', icon: 'cloud', label: 'storage-title' },
  { id: 'offline', icon: 'cloud_off', label: 'view-offline' },
  { id: 'shared', icon: 'public', label: 'view-shared' },
  { id: 'drives', icon: 'domain', label: 'view-drives' },
  { id: 'errors', icon: 'error_outline', label: 'pref-nav-errors' },
  { id: 'notification-settings', icon: 'error_outline', label: 'notification-settings-title' },
  '-',
  { id: 'about', icon: 'description', label: 'more-about' },
];
const SECTION_IDS = new Set(SECTIONS.filter((s) => s !== '-').map((s) => s.id));
const FORM_SECTIONS = new Set(TABS);

export async function render(root, ctx) {
  const css = stylesheet('screens/preferences.css');
  Object.assign(screen, { root, ctx });
  // Mudanças de fora (a bandeja, a CLI) entram quando não há edição pendente; o eco do próprio
  // Salvar não muda nada e não redesenha.
  screen.listening ??= ctx.api.on('preferences-changed', () => {
    if (pending().length) return;
    loadPrefs()
      .then((changed) => changed && draw())
      .catch(() => {});
  });
  screen.listeningArg ??= listenArg(ctx);
  // Os pares mudaram (uma pasta, um dispositivo, ou o Espelho ligado ou desligado, até por fora
  // desta janela).
  screen.listeningFolders ??= ctx.api.on('local-folders-changed', () =>
    Promise.all([loadComputer(), loadMirror()])
      .then(() => {
        if (screen.section === 'computer') drawFolders();
        else if (screen.section === 'drive') showSection('drive');
      })
      .catch(() => {}));
  applyInitialArg();
  await Promise.all([loadPrefs(), loadContext(), loadComputer(), loadMirror(), css]);
  draw();
  if (screen.folderArg) {
    const path = screen.folderArg;
    screen.folderArg = null;
    addFolder(path);
  }
}

// O argumento pedido por quem abriu a janela: `?arg=` ao abrir, `screen-arg` com ela já aberta.
// `folder:<caminho>` abre "Meu computador" com o configurador dessa pasta; `shared-drives:<conta>`
// abre "Administrar unidades compartilhadas" nessa conta.
function applyInitialArg() {
  const wanted = screenArg(location.search);
  if (!wanted) return;
  const folder = folderArg(wanted);
  if (folder) {
    screen.section = 'computer';
    screen.folderArg = folder;
  } else if (wanted === 'shared-drives' || wanted.startsWith('shared-drives:')) {
    screen.section = 'drives';
    screen.drivesTab = 'manage';
    screen.sharedDrivesArg = wanted.startsWith('shared-drives:') ? wanted.slice('shared-drives:'.length) : '';
  } else if (SECTION_IDS.has(wanted)) {
    screen.section = wanted;
    if (wanted === 'drives') screen.drivesTab = 'list';
  } else if (wanted === 'links') {
    screen.section = 'about';
  }
}

function listenArg({ api }) {
  return api.on('screen-arg', (wanted) => {
    if (!ui.content) {
      screen.pendingArg = wanted;
      return;
    }
    applyArg(wanted);
  });
}

function applyArg(wanted) {
  const folder = folderArg(wanted);
  if (folder) {
    showSection('computer').then(() => addFolder(folder));
    return;
  }
  if (wanted === 'shared-drives' || wanted.startsWith('shared-drives:')) {
    screen.drivesTab = 'manage';
    screen.sharedDrivesArg = wanted.startsWith('shared-drives:') ? wanted.slice('shared-drives:'.length) : '';
    showSection('drives');
    return;
  }
  if (SECTION_IDS.has(wanted)) {
    if (wanted === 'drives') screen.drivesTab = 'list';
    showSection(wanted);
  } else if (wanted === 'links') showSection('about');
}

// As preferências do serviço; `true` se algo mudou. Se uma edição começou enquanto a chamada
// voltava (por exemplo, um sinal chegou depois de o usuário mudar um campo), não a sobrescreve.
async function loadPrefs() {
  const { values, managed } = fromPrefs(await screen.ctx.api.call('preferences'));
  if (pending().length) return false;
  const changed = diff(form.original, values).length > 0 || [...managed].join() !== [...form.managed].join();
  Object.assign(form, { original: values, edited: { ...values }, managed });
  return changed;
}

// O que não depende das preferências: a pasta do Drive e o maior cache que cabe no disco (o que
// ele já ocupa mais o espaço livre).
async function loadContext() {
  const { api } = screen.ctx;
  const [status, summary] = await Promise.all([api.call('status'), api.call('offline_summary').catch(() => null)]);
  form.mount = status.mount_point;
  computer.accounts = status.accounts.map((a) => a.email);
  form.limits = { maxCacheGb: summary ? Math.floor((summary.cache_bytes + summary.free_bytes) / 1024 ** 3) : null };
}

async function loadMirror() {
  drive.mirror = await screen.ctx.api.call('mirror', { account: currentAccount() }).catch(() => drive.mirror);
}

// Uma pasta escolhida no seletor do sistema, passada a `then` (nada se o usuário cancelou).
function pickDir(then) {
  return async () => {
    const dir = await screen.ctx.api.pickFolder(screen.ctx.t('pref-pick-folder')).catch(() => null);
    if (dir) then(dir);
  };
}

// A chave está travada ligada pelo administrador.
const policyOn = (key) => form.managed.has(key) && form.original[key] === true;

async function loadComputer() {
  const { api } = screen.ctx;
  [computer.folders, computer.devices, computer.suggested] = await Promise.all([
    api.call('local_folders'), api.call('devices'), api.suggestedFolders().catch(() => []),
  ]);
}

const pending = () => diff(form.original, form.edited);

function draw() {
  const { api, t } = screen.ctx;
  ui.tabs = {};
  const items = SECTIONS.map((item) => {
    if (item === '-') return el('hr');
    const button = el('button', {
      role: 'tab',
      'data-section': item.id,
      'aria-selected': String(item.id === screen.section),
      onclick: () => {
        if (item.id === 'drives') {
          screen.drivesTab = 'list';
          screen.sharedDrivesArg = '';
        }
        showSection(item.id);
      },
    }, icon(item.icon), el('span', { class: 'nav-label' }, t(item.label)));
    ui.tabs[item.id] = button;
    return button;
  });
  ui.nav = el('nav', { class: 'pref-nav', role: 'tablist' }, items);
  ui.content = el('main', { class: 'tab-content', role: 'tabpanel' });
  ui.footer = saveFooter(t, { onSave: save, onCancel: cancel });
  ui.banner = el('div', { class: 'banner info restart-banner', role: 'status', hidden: !form.restartDue },
    el('span', {}, t('pref-restart-needed')),
    el('button', { onclick: () => attempt(api.call('restart')) }, t('pref-restart-now')));
  const body = el('div', { class: 'pref-body' }, ui.content, ui.banner, ui.footer.footer);
  screen.root.replaceChildren(el('div', { class: 'preferences' }, ui.nav, body));
  showSection(screen.section);
  if (screen.pendingArg) {
    const wanted = screen.pendingArg;
    screen.pendingArg = null;
    applyArg(wanted);
  }
}

// Troca o conteúdo da seção (o resto da página e o foco ficam).
async function showSection(section) {
  if (!SECTION_IDS.has(section)) section = 'drive';
  screen.section = section;
  for (const [id, button] of Object.entries(ui.tabs)) {
    button.setAttribute('aria-selected', String(id === section));
  }
  ui.errors = {};
  ui.content.dataset.section = section;
  const formSection = FORM_SECTIONS.has(section);
  ui.footer.footer.hidden = !formSection;
  ui.banner.hidden = !formSection || !form.restartDue;
  const asked = ++screen.asked;
  let page;
  if (section === 'computer') page = computerTab();
  else if (section === 'drive') page = driveTab();
  else if (section === 'settings') page = settingsPage();
  else {
    ui.content.replaceChildren();
    if (section === 'storage') page = await storageSection.renderSection(screen.ctx);
    else if (section === 'offline') page = await offlineSection.renderSection(screen.ctx);
    else if (section === 'shared') page = await sharedSection.render(screen.ctx);
    else if (section === 'drives') page = await drivesPage();
    else if (section === 'errors') page = await errorsSection.renderSection(screen.ctx);
    else if (section === 'notification-settings') page = await notificationSettingsSection.renderSection(screen.ctx);
    else if (section === 'about') page = await aboutSection.renderSection(screen.ctx);
    if (asked !== screen.asked) return;
    if (page) ui.content.replaceChildren(page);
    updateFooter();
    return;
  }
  if (asked !== screen.asked) return;
  ui.content.replaceChildren(...page);
  updateFooter();
}

// Unidades compartilhadas: a lista de unidades e "Administrar unidades compartilhadas" são duas
// abas da mesma seção, com o mesmo desenho no alto; os acessos antigos que pedem administrar
// abrem a segunda aba.
async function drivesPage() {
  const { t } = screen.ctx;
  const tabs = [
    { id: 'list', icon: 'domain', label: 'view-drives' },
    { id: 'manage', icon: 'folder_sync', label: 'pref-shared-drives' },
  ];
  const body = el('div', { class: 'drives-body', role: 'tabpanel' });
  const buttons = {};
  let asked = 0;
  const load = async (id) => {
    screen.drivesTab = id;
    for (const [key, button] of Object.entries(buttons)) {
      button.setAttribute('aria-selected', String(key === id));
    }
    const current = ++asked;
    body.replaceChildren();
    let node;
    if (id === 'manage') {
      const arg = screen.sharedDrivesArg;
      screen.sharedDrivesArg = '';
      node = await sharedDrivesSection.renderSection(screen.ctx, arg);
    } else {
      node = await drivesSection.render(screen.ctx);
    }
    if (current === asked) body.replaceChildren(node);
  };
  const bar = el('div', { class: 'drives-tabs', role: 'tablist' },
    tabs.map(({ id, icon: iconName, label }) => {
      const button = el('button', {
        role: 'tab',
        'data-drives-tab': id,
        'aria-selected': String(id === screen.drivesTab),
        onclick: () => { load(id); },
      }, icon(iconName), el('span', {}, t(label)));
      buttons[id] = button;
      return button;
    }));
  const root = el('div', { class: 'drives-section' }, bar, body);
  await load(tabs.some((tab) => tab.id === screen.drivesTab) ? screen.drivesTab : 'list');
  return root;
}

function updateFooter() {
  const changes = pending();
  // Só o que mudou se valida: um valor antigo fora dos limites não impede salvar o resto.
  const invalid = changes.some(([key]) => validate(key, form.edited[key], form.limits));
  ui.footer.update(changes.length > 0, !invalid);
}

// Grava `patch` (`{ chave: valor }`) no que o usuário mudou e confere os campos.
function set(patch) {
  Object.assign(form.edited, patch);
  for (const key of Object.keys(patch)) ui.errors[key]?.();
  updateFooter();
}

// "Alterar" na aba Google Drive: a pasta da conta mostrada, ao reiniciar (como DefaultMountPoint).
function changeMount(path) {
  const { api, t } = screen.ctx;
  attempt(api.call('set_mount_point', { account: currentAccount(), path }), () => {
    form.restartDue = true;
    ui.banner.hidden = false;
    document.querySelector('.drive-folder').textContent = path;
    toast(t('pref-saved'));
  });
}

function save() {
  const { api, t } = screen.ctx;
  const values = pending();
  const languageChanged = values.some(([key]) => key === 'Language');
  attempt(api.call('set_preferences', { values }), (restart) => {
    form.original = { ...form.edited };
    form.restartDue ||= restart;
    ui.banner.hidden = !form.restartDue;
    updateFooter();
    if (languageChanged) screen.ctx.reloadLanguage()
      .then(() => toast(screen.ctx.t('pref-saved')))
      .catch(toastError);
    else toast(t('pref-saved'));
  });
}

function cancel() {
  form.edited = { ...form.original };
  showSection(screen.section);
}

// Abas.

function computerTab() {
  const { t } = screen.ctx;
  // A política desliga a sincronização de pastas: o botão fica bloqueado com o aviso de sempre.
  const disabled = policyOn('DisableMirroredFolders');
  // A política desliga os dispositivos: a lista e a pergunta ficam bloqueadas.
  const noDevices = policyOn('DisableExternalMediaSync');
  ui.folders = el('ul', { class: 'local-folders' });
  ui.suggestions = el('ul', { class: 'list suggested-folders' });
  ui.excluded = el('ul', { class: 'local-folders excluded-folders' });
  ui.devices = el('ul', { class: 'devices' });
  drawFolders();
  return [
    el('p', { class: 'meta' }, t('pref-computer-text')),
    ui.folders,
    ui.suggestions,
    el('fieldset', { class: 'pref', 'data-key': 'DisableMirroredFolders', disabled },
      el('button', { class: 'tonal add-folder', onclick: pickDir(addFolder) }, t('pref-add-folder')),
      disabled ? el('span', { class: 'meta managed-note' }, t('folder-refused-folders-disabled')) : []),
    el('h2', {}, t('pref-excluded-folders')),
    el('p', { class: 'meta' }, t('pref-excluded-folders-text')),
    ui.excluded,
    el('fieldset', {
      class: 'pref',
      'data-key': 'ExcludedFolders',
      disabled: form.managed.has('ExcludedFolders'),
    },
      el('button', { class: 'tonal add-excluded-folder', onclick: pickDir(addExcludedFolder) },
        t('pref-add-excluded-folder')),
      form.managed.has('ExcludedFolders')
        ? el('span', { class: 'meta managed-note' }, t('pref-managed')) : []),
    el('h2', {}, t('pref-ignore-rules')),
    el('p', { class: 'meta' }, t('pref-ignore-rules-text')),
    ignoreRules(),
    el('h2', {}, t('pref-devices')),
    el('fieldset', { class: 'pref', 'data-key': 'DisableExternalMediaSync', disabled: noDevices },
      checkbox('PromptToBackupDevices', 'pref-ask-devices'),
      ui.devices,
      noDevices ? el('span', { class: 'meta managed-note' }, t('folder-refused-devices-disabled')) : []),
  ];
}

// As listas de pastas e de dispositivos (redesenhadas quando o serviço avisa que mudaram).
function drawFolders() {
  ui.folders?.replaceChildren(...folderItems(screen.ctx, computer.folders, computer.accounts.length > 1));
  drawSuggestions();
  drawExcluded();
  drawDevices();
}

// As subpastas excluídas (`ExcludedFolders`) fazem parte do formulário: entram no Salvar/Cancelar
// como as outras preferências.
function drawExcluded() {
  const { t } = screen.ctx;
  const list = excludedList(form.edited.ExcludedFolders);
  const managed = form.managed.has('ExcludedFolders');
  ui.excluded?.replaceChildren(...(list.length
    ? list.map((path) => el('li', { class: 'local-folder', 'data-path': path },
      el('div', { class: 'field' },
        el('strong', {}, folderName(path)),
        el('span', { class: 'path' }, path)),
      el('button', { class: 'text', disabled: managed, onclick: () => removeExcludedFolder(path) },
        t('pref-excluded-remove'))))
    : [el('li', { class: 'empty' }, t('pref-excluded-empty'))]));
}

function excludedList(value) {
  return Array.isArray(value) ? value : [];
}

// As regras de exclusão (`IgnoreRules`) são editadas como linhas de texto; cada linha vira um
// padrão e o serviço ignora comentários e linhas vazias.
function ignoreRules() {
  const { t } = screen.ctx;
  const managed = form.managed.has('IgnoreRules');
  const area = el('textarea', {
    class: 'ignore-rules', rows: 5, spellcheck: false, placeholder: '*.tmp\nnode_modules/\n!guardar.log',
    'aria-label': t('pref-ignore-rules'),
  });
  area.value = excludedList(form.edited.IgnoreRules).join('\n');
  area.addEventListener('input', () => set({
    IgnoreRules: area.value.split('\n').map((line) => line.trim()).filter(Boolean),
  }));
  const preset = el('button', {
    class: 'text ignore-preset',
    type: 'button',
    onclick: () => {
      const rules = withIgnorePreset(area.value.split('\n').map((line) => line.trim()).filter(Boolean));
      area.value = rules.join('\n');
      set({ IgnoreRules: rules });
    },
  }, t('pref-ignore-preset'));
  return el('fieldset', { class: 'pref', 'data-key': 'IgnoreRules', disabled: managed },
    area,
    preset,
    el('p', { class: 'meta' }, t('pref-ignore-rules-hint')),
    managed ? el('span', { class: 'meta managed-note' }, t('pref-managed')) : []);
}

function addExcludedFolder(path) {
  const list = excludedList(form.edited.ExcludedFolders);
  if (list.includes(path)) return;
  set({ ExcludedFolders: [...list, path] });
  drawExcluded();
}

function removeExcludedFolder(path) {
  const list = excludedList(form.edited.ExcludedFolders);
  set({ ExcludedFolders: list.filter((p) => p !== path) });
  drawExcluded();
}

// As pastas do usuário que ainda não sincronizam, cada uma com "Adicionar" (o configurador de
// sempre); some quando todas já estão na lista.
function drawSuggestions() {
  const { t } = screen.ctx;
  const paths = suggestions(computer.suggested, computer.folders);
  ui.suggestions?.replaceChildren(...(paths.length ? [el('li', { class: 'meta' }, t('pref-suggested-folders'))] : []),
    ...paths.map((path) => el('li', { 'data-path': path },
      el('span', { class: 'name' }, folderName(path)),
      el('button', { class: 'text add-suggested', disabled: policyOn('DisableMirroredFolders'), onclick: () => addFolder(path) },
        t('pref-suggested-add')))));
}

function drawDevices() {
  const rows = deviceRows(computer.devices);
  ui.devices?.replaceChildren(...(rows.length
    ? rows.map(deviceRow)
    : [el('li', { class: 'empty' }, screen.ctx.t('pref-devices-empty'))]));
}

// Um dispositivo: nome, onde está montado, o estado e os botões de `deviceRows`.
function deviceRow(row) {
  const { api, t } = screen.ctx;
  const call = (method) => () => attempt(api.call(method, { id: row.id }));
  const buttons = { backup: () => backupDevice(row), ignore: call('ignore_device'), forget: call('forget_device') };
  return el('li', { class: 'device', 'data-id': row.id, 'data-choice': row.choice },
    el('div', { class: 'field' },
      el('strong', {}, row.label),
      row.path ? el('span', { class: 'path' }, row.path) : [],
      row.status ? el('span', { class: 'meta' }, t(row.status)) : []),
    el('div', { class: 'row-buttons' }, row.actions.map((action) =>
      el('button', { class: `text device-${action}`, onclick: buttons[action] }, t(`pref-device-${action}`)))));
}

// "Fazer backup", com a opção de lembrar: o dispositivo passa a fazer backup sozinho.
async function backupDevice(row) {
  const { api, t } = screen.ctx;
  const remember = el('input', { type: 'checkbox', class: 'device-remember' });
  const ok = await confirmDialog({
    title: t('device-backup-title', { name: row.label }),
    body: el('div', {}, el('p', {}, t('device-backup-text')), choice(remember, t('device-backup-remember'))),
    confirm: t('pref-device-backup'),
    cancel: t('action-cancel'),
  });
  if (!ok) return;
  api.call('backup_device', { id: row.id, remember: remember.checked })
    .then(() => toast(t('device-backup-started', { name: row.label })))
    .catch(refusalToast(t));
}

// O painel da rede local: equipamentos autenticados, bytes baixados/compartilhados, atualizar
// sob demanda e regenerar a chave (os outros equipamentos a buscam no Drive em até um minuto).
function lanStatus() {
  const { api, t, locale } = screen.ctx;
  const peers = el('p', { class: 'lan-peers' });
  const list = el('ul', { class: 'lan-peer-list' });
  const downloaded = el('p', {});
  const served = el('p', {});
  const panel = el('div', { class: 'lan-status' });
  const show = (status) => {
    peers.textContent = status.peers.length
      ? t('lan-peers', { count: status.peers.length })
      : t('lan-peers-none');
    list.replaceChildren(...status.peers.map((name) => el('li', {}, name)));
    list.hidden = !status.peers.length;
    downloaded.textContent = t('lan-downloaded', { size: formatSize(status.downloaded_bytes, locale) });
    served.textContent = t('lan-served', { size: formatSize(status.served_bytes, locale) });
  };
  const load = () => api.call('lan_status').then(show).catch(toastError);
  const refresh = el('button', { type: 'button', class: 'text lan-refresh', onclick: load }, t('lan-refresh'));
  const rotate = el('button', { type: 'button', class: 'text lan-regenerate', onclick: async () => {
    const ok = await confirmDialog({
      title: t('lan-regenerate-title'),
      body: t('lan-regenerate-text'),
      confirm: t('lan-regenerate'),
      cancel: t('action-cancel'),
      danger: true,
    });
    if (!ok) return;
    api.call('regenerate_lan_key')
      .then(() => { toast(t('lan-regenerated')); return load(); })
      .catch(toastError);
  } }, t('lan-regenerate'));
  panel.append(peers, list, downloaded, served, el('div', { class: 'row-buttons' }, refresh, rotate));
  load();
  return panel;
}

// O configurador da pasta `path`: a conta, o tamanho e a contagem (ou o motivo da recusa), o
// destino no Drive ("Computadores" ou uma pasta escolhida), o sentido da sincronização e, se a
// pasta já está em "Computadores", se junta com ela.
async function addFolder(path) {
  const { api, t, locale } = screen.ctx;
  const name = folderName(path);
  const account = el('select', { 'aria-label': t('folder-config-account') },
    computer.accounts.map((email) => el('option', { value: email, selected: email === currentAccount() }, email)));
  const summary = el('p', { class: 'folder-summary' });
  const sync = el('input', { type: 'checkbox', class: 'folder-sync', checked: true });
  const merge = el('input', { type: 'checkbox', class: 'folder-merge', checked: true });
  const mergeRow = choice(merge, t('folder-config-merge'));
  const destComputers = el('input', { type: 'radio', name: 'sync-destination', value: 'computers', checked: true });
  const destChosen = el('input', { type: 'radio', name: 'sync-destination', value: 'chosen' });
  const pickRow = el('div', { class: 'destination-pick' },
    el('button', { type: 'button', class: 'tonal pick-destination' }, t('folder-config-pick-destination')),
    el('span', { class: 'meta chosen-destination' }, t('folder-config-destination-none')));
  const chosenText = pickRow.querySelector('.chosen-destination');
  const remoteBrowser = el('div', { class: 'remote-browser', hidden: true });
  const directions = [
    ['two-way', 'direction-two-way'],
    ['upload-only', 'direction-upload-only'],
    ['download-only', 'direction-download-only'],
  ];
  let directionTouched = false;
  const directionInputs = directions.map(([value, label], i) => {
    const input = el('input', { type: 'radio', name: 'sync-direction', value, checked: i === 0 });
    input.addEventListener('change', () => { directionTouched = true; });
    return choice(input, t(label));
  });
  const directionRadio = (value) => directionInputs
    .find((option) => option.querySelector('input').value === value)
    .querySelector('input');
  const networkNote = el('p', { class: 'meta folder-network-note', hidden: true }, t('folder-config-network'));
  let state = null;
  let remote = null;
  let trail = [];
  const updateReady = () => {
    mergeRow.hidden = !(state?.askMerge && destComputers.checked);
    pickRow.hidden = !destChosen.checked;
    body.dispatchEvent(new Event('input', { bubbles: true }));
  };
  const check = async () => {
    state = null;
    summary.textContent = '';
    mergeRow.hidden = true;
    const reply = await api.call('check_local_folder', { account: account.value, path }).catch(toastError);
    if (!reply) return;
    state = configurator(reply);
    summary.textContent = state.refusal
      ? t(state.refusal)
      : t('folder-config-summary', { files: state.files, size: formatSize(state.size, locale) });
    summary.classList.toggle('field-error', Boolean(state.refusal));
    networkNote.hidden = !state.network;
    // Numa pasta de rede (NAS), o padrão é o backup só de subida; o usuário ainda pode trocar.
    if (state.network && !directionTouched) directionRadio('upload-only').checked = true;
    if (!state.network && !directionTouched) directionRadio('two-way').checked = true;
    updateReady();
  };
  const folderOf = () => trail.at(-1)?.id ?? '';
  const drawRemote = (folders) => {
    const steps = [{ name: t('folder-config-pick-destination') }, ...trail];
    const list = el('ul', { class: 'list remote-folders' }, ...(folders.length
      ? folders.map((folder) => el('li', { 'data-folder': folder.id },
        el('button', {
          type: 'button', class: 'text remote-folder',
          onclick: () => { trail = [...trail, { id: folder.id, name: folder.name }]; loadRemote(); },
        }, icon('folder'), el('span', { class: 'name' }, folder.name),
        folder.has_children ? icon('chevron_right') : [])))
      : [el('li', { class: 'empty' }, t('shortcut-no-subfolders'))]));
    const use = el('button', {
      type: 'button', class: 'tonal remote-use', disabled: !trail.length,
      onclick: () => {
        remote = { id: folderOf(), path: trail.map((step) => step.name).join(' / ') };
        chosenText.textContent = t('folder-config-selected', { path: remote.path });
        remoteBrowser.hidden = true;
        body.dispatchEvent(new Event('input', { bubbles: true }));
      },
    }, t('folder-config-use-destination'));
    remoteBrowser.replaceChildren(
      el('nav', { class: 'crumbs' }, crumbs(steps, (i) => { trail = trail.slice(0, i); loadRemote(); })),
      list,
      el('div', { class: 'row-buttons' }, use));
  };
  const loadRemote = async () => {
    const folders = await api.call('folders', { account: account.value, parent_id: folderOf() }).catch(toastError);
    if (folders) drawRemote(folders);
  };
  pickRow.querySelector('button').addEventListener('click', () => {
    remoteBrowser.hidden = false;
    loadRemote();
  });
  for (const radio of [destComputers, destChosen]) radio.addEventListener('change', updateReady);
  account.addEventListener('change', () => {
    remote = null;
    trail = [];
    remoteBrowser.hidden = true;
    chosenText.textContent = t('folder-config-destination-none');
    check();
  });
  const body = el('div', { class: 'folder-config' },
    el('p', { class: 'path' }, path),
    computer.accounts.length > 1 ? el('label', { class: 'field' }, el('span', {}, t('folder-config-account')), account) : [],
    summary,
    networkNote,
    choice(sync, t('folder-config-sync')),
    el('div', { class: 'field' },
      el('span', {}, t('folder-config-destination')),
      el('div', { class: 'choices' }, choice(destComputers, t('folder-config-computers')), choice(destChosen, t('folder-config-pick-destination'))),
      pickRow,
      remoteBrowser),
    el('div', { class: 'field' },
      el('span', {}, t('folder-config-direction')),
      el('div', { class: 'choices' }, directionInputs)),
    mergeRow);
  const answer = confirmDialog({
    title: t('folder-config-title'),
    body,
    confirm: t('folder-config-done'),
    cancel: t('action-cancel'),
    ready: () => Boolean(state && !state.refusal && sync.checked && (destComputers.checked || remote)),
  });
  await check();
  if (!(await answer)) return;
  const args = {
    account: account.value,
    path,
    remote_id: destComputers.checked ? '' : remote.id,
    direction: (directionInputs.find((option) => option.querySelector('input').checked).querySelector('input')).value,
    merge: destComputers.checked && state.askMerge && merge.checked,
  };
  api.call('add_sync_folder', args)
    .then(() => toast(t('folder-added', { name })))
    .catch(refusalToast(t));
}

// Stream ou Espelho: a troca vale na hora, depois da confirmação (não entra no Salvar). A
// política bloqueia o Espelho para quem ainda não está nele.
function driveTab() {
  const { api, t } = screen.ctx;
  const mirrored = Boolean(drive.mirror);
  const locked = !mirrored && policyOn('DisableMirroredMyDrive');
  const mode = (value, label, text, { disabled = false, note = null, onchange }) =>
    choice(el('input', { type: 'radio', name: 'drive-mode', value, checked: (value === 'mirror') === mirrored, disabled, onchange }),
      el('strong', {}, label), el('br'), text,
      note ? [el('br'), el('span', { class: 'meta managed-note' }, note)] : []);
  return [
    el('h2', {}, t('pref-drive-mode')),
    el('div', { class: 'choices' },
      mode('stream', t('pref-stream'), t('pref-stream-text'), { onchange: toStream }),
      mode('mirror', t('pref-mirror'), t('pref-mirror-text'), {
        disabled: locked,
        note: locked ? t('folder-refused-mirror-disabled') : null,
        onchange: toMirror,
      })),
    el('h2', {}, t('pref-drive-folder')),
    el('p', { class: 'path drive-folder' }, drive.mirror || form.mount),
    el('div', { class: 'row-buttons' },
      el('button', { class: 'tonal', onclick: () => attempt(api.openMount()) }, t('pref-open-folder')),
      mirrored || form.managed.has('DefaultMountPoint') ? []
        : el('button', { class: 'text change-mount', onclick: pickDir(changeMount) }, t('pref-change'))),
    el('button', { class: 'tonal manage-shared-drives', onclick: () => {
      screen.drivesTab = 'manage';
      screen.sharedDrivesArg = currentAccount();
      showSection('drives');
    } }, t('pref-shared-drives')),
  ];
}

// Para o Espelho: a pasta (sugerida ao lado da montagem, editável ou escolhida no seletor), o
// tamanho a baixar e o espaço livre (ou o motivo da recusa) e o que ainda não foi enviado.
async function toMirror() {
  const { api, t, locale } = screen.ctx;
  const account = currentAccount();
  const field = el('input', { type: 'text', class: 'mirror-path', value: suggestedMirror(form.mount, t('pref-mirror-name')) });
  const summary = el('p', { class: 'folder-summary' });
  let state = null;
  const check = async () => {
    state = null;
    summary.textContent = '';
    const reply = await api.call('mirror_check', { account, path: field.value }).catch(toastError);
    if (reply) {
      state = mirrorConfirm(reply);
      summary.textContent = mirrorText(state, t, locale);
      summary.classList.toggle('field-error', !state.ok);
    }
    body.dispatchEvent(new Event('input', { bubbles: true }));
  };
  const pick = pickDir((dir) => {
    field.value = dir;
    check();
  });
  field.addEventListener('change', check);
  const body = el('div', { class: 'mirror-config' },
    el('p', { class: 'meta' }, t('mirror-config-text')),
    el('label', { class: 'field' }, el('span', {}, t('mirror-config-folder')), field),
    el('button', { class: 'tonal', onclick: pick }, t('mirror-config-pick')),
    summary);
  const answer = confirmDialog({
    title: t('mirror-config-title'),
    body,
    confirm: t('mirror-config-done'),
    cancel: t('action-cancel'),
    ready: () => Boolean(state?.ok),
  });
  await check();
  if (await answer) {
    await api.call('set_mirror', { account, path: field.value })
      .then(() => {
        drive.mirror = field.value;
        toast(t('mirror-on'));
      })
      .catch(refusalToast(t));
  }
  showSection('drive');
}

function mirrorText(state, t, locale) {
  if (state.refusal) return t(state.refusal);
  const size = (bytes) => formatSize(bytes, locale);
  return [
    t('mirror-config-summary', { size: size(state.size), free: size(state.free) }),
    state.fits ? '' : t('mirror-no-space'),
    state.pending ? t('mirror-config-pending', { count: state.pending }) : '',
  ].filter(Boolean).join(' ');
}

// De volta ao Stream: a pasta do Espelho fica, ou vai para a lixeira se o usuário marcar.
async function toStream() {
  const { api, t } = screen.ctx;
  const remove = el('input', { type: 'checkbox', class: 'mirror-remove' });
  const answer = await confirmDialog({
    title: t('stream-config-title'),
    body: el('div', {},
      el('p', {}, t('stream-config-text', { path: drive.mirror })),
      choice(remove, t('stream-config-remove'))),
    confirm: t('stream-config-done'),
    cancel: t('action-cancel'),
  });
  if (answer) {
    await api.call('set_stream', { account: currentAccount(), remove_old: remove.checked })
      .then(() => {
        drive.mirror = '';
        toast(t('stream-on'));
      })
      .catch(refusalToast(t));
  }
  // Redesenhar também devolve o rádio ao modo atual quando o usuário cancela.
  showSection('drive');
}

// As configurações (seção própria no menu lateral).
function settingsPage() {
  const { api, t } = screen.ctx;
  const section = (title, ...rows) => el('section', { class: 'pref-section' }, el('h2', {}, t(title)), ...rows);
  return [
    el('h1', {}, t('pref-tab-settings')),
    section('pref-section-location',
      folder('DefaultMountPoint', 'pref-mount', form.mount),
      checkbox('ShowMountPointInSidebar', 'pref-sidebar')),
    section('pref-section-cache',
      folder('ContentCachePath', 'pref-cache-path', t('pref-default')),
      cacheLimit(),
      el('button', { class: 'text', onclick: () => showSection('offline') }, t('pref-cache-storage'))),
    section('pref-section-docs', docsConversion()),
    section('pref-section-system',
      checkbox('AutoStartOnLogin', 'pref-autostart'),
      checkbox('PauseSyncingOnMeteredConnection', 'pref-metered'),
      theme(),
      language()),
    section('pref-section-network', proxy(), limit('BandwidthRxKBPS', 'pref-bandwidth-rx'), limit('BandwidthTxKBPS', 'pref-bandwidth-tx')),
    section('pref-section-lan',
      checkbox('LanDownload', 'pref-lan-download'),
      checkbox('LanSharing', 'pref-lan-sharing'),
      el('p', { class: 'meta' }, t('pref-lan-text')),
      lanStatus()),
    section('pref-section-other',
      hotkey(),
      checkbox('AutomaticErrorReporting', 'pref-error-reports', 'pref-error-reports-hint'),
      el('button', { class: 'text take-tour', onclick: () => api.openScreen('home', 'tour') }, t('pref-take-tour'))),
    section('pref-account',
      el('button', { class: 'tonal danger', onclick: () => disconnect(screen.ctx) }, t('account-disconnect'))),
  ];
}

// Controles. Cada um vem numa linha `.pref[data-key]`; com uma das chaves na política, a linha é
// um `fieldset` desabilitado (o navegador bloqueia todos os campos) e diz "Gerenciado pelo
// administrador".

function row(keys, ...children) {
  const { t } = screen.ctx;
  const list = [keys].flat();
  const managed = list.some((k) => form.managed.has(k));
  return el('fieldset', { class: 'pref', 'data-key': list[0], disabled: managed }, ...children,
    managed ? el('span', { class: 'meta managed-note' }, t('pref-managed')) : []);
}

// A linha de erro de `key`, embaixo do campo; `set` a confere a cada mudança.
function errorLine(key) {
  const line = el('p', { class: 'field-error', role: 'alert' });
  ui.errors[key] = () => {
    const error = validate(key, form.edited[key], form.limits);
    line.textContent = error ? screen.ctx.t(...error) : '';
  };
  ui.errors[key]();
  return line;
}

function checkbox(key, label, hint) {
  const { t } = screen.ctx;
  const input = el('input', { type: 'checkbox', checked: form.edited[key] === true });
  input.addEventListener('change', () => set({ [key]: input.checked }));
  return row(key, choice(input, t(label), hint ? [el('br'), el('span', { class: 'meta' }, t(hint))] : []));
}

// Uma pasta com Alterar (o seletor do sistema) e Redefinir (o padrão, `fallback` na tela).
function folder(key, label, fallback) {
  const { t } = screen.ctx;
  const path = el('span', { class: 'path' }, form.edited[key] ?? fallback);
  const choose = (dir) => {
    path.textContent = dir ?? fallback;
    set({ [key]: dir });
  };
  const change = pickDir(choose);
  return row(key, el('div', { class: 'field' }, el('span', {}, t(label)), path),
    el('div', { class: 'row-buttons' },
      el('button', { class: 'text', onclick: change }, t('pref-change')),
      el('button', { class: 'text', onclick: () => choose(null) }, t('pref-reset'))));
}

function cacheLimit() {
  const { t } = screen.ctx;
  const key = 'ContentCacheMaxKbytes';
  const max = form.limits.maxCacheGb;
  const input = el('input', { type: 'number', min: 1, max: max ?? false, step: 1, value: kbToGb(form.edited[key]) ?? '' });
  input.addEventListener('input', () => set({ [key]: gbToKb(numberOrNull(input.value)) }));
  return row(key, el('label', { class: 'field' }, el('span', {}, t('pref-cache-limit')), input),
    max === null ? [] : el('p', { class: 'meta' }, t('pref-cache-limit-hint', { max })),
    errorLine(key));
}

// Banda: a caixa liga o limite; vazia ou desligada, sem limite (`null`).
function limit(key, label) {
  const { t } = screen.ctx;
  const value = form.edited[key];
  const on = el('input', { type: 'checkbox', checked: value !== null });
  const input = el('input', { type: 'number', min: 1, step: 1, value: value ?? '', disabled: value === null, 'aria-label': t(label) });
  const update = () => {
    input.disabled = !on.checked;
    set({ [key]: on.checked ? numberOrNull(input.value) : null });
  };
  on.addEventListener('change', update);
  input.addEventListener('input', update);
  return row(key, choice(on, t(label)), input, errorLine(key));
}

// Proxy: automático, direto ou manual, nas duas chaves (`proxyPatch`).
function proxy() {
  const { t } = screen.ctx;
  const current = proxyMode(form.edited);
  const address = el('input', {
    type: 'text', value: form.edited.ProxyServer ?? '', placeholder: 'http://servidor:3128',
    'aria-label': t('pref-proxy-server'), hidden: current !== 'manual',
  });
  const options = ['auto', 'direct', 'manual'].map((value) =>
    el('input', { type: 'radio', name: 'proxy', value, checked: value === current }));
  const update = () => {
    const mode = options.find((o) => o.checked).value;
    address.hidden = mode !== 'manual';
    set(proxyPatch(mode, address.value));
  };
  for (const option of options) option.addEventListener('change', update);
  address.addEventListener('input', update);
  return row(['ProxyServer', 'DirectConnection'], el('span', {}, t('pref-proxy')),
    el('div', { class: 'choices' }, options.map((o) => choice(o, t(`pref-proxy-${o.value}`)))),
    address, errorLine('ProxyServer'));
}

// O atalho: o campo captura a combinação (Tab e Esc passam; Backspace volta ao padrão).
function hotkey() {
  const { t } = screen.ctx;
  const key = 'SearchHotKey';
  const input = el('input', { type: 'text', readonly: true, value: form.edited[key] ?? DEFAULT_HOTKEY, 'aria-label': t('pref-hotkey') });
  const choose = (combo) => {
    input.value = combo ?? DEFAULT_HOTKEY;
    set({ [key]: combo });
  };
  input.addEventListener('keydown', (e) => {
    if (e.key === 'Tab' || e.key === 'Escape') return;
    e.preventDefault();
    const combo = hotkeyFrom(e);
    if (e.key === 'Backspace' && !e.ctrlKey && !e.altKey) choose(null);
    else if (combo) choose(combo);
  });
  return row(key, el('label', { class: 'field' }, el('span', {}, t('pref-hotkey')), input), el('p', { class: 'meta' }, t('pref-hotkey-hint')));
}

// Conversão dos Documentos Google: desligada (ponteiros), Microsoft Office ou OpenDocument.
function docsConversion() {
  const { t } = screen.ctx;
  const current = form.edited.DocsConversion ?? '';
  const select = el('select', { 'aria-label': t('pref-docs-conversion') },
    el('option', { value: '', selected: current === '' }, t('pref-docs-off')),
    el('option', { value: 'office', selected: current === 'office' }, t('pref-docs-office')),
    el('option', { value: 'opendocument', selected: current === 'opendocument' }, t('pref-docs-opendocument')));
  select.addEventListener('change', () => set({ DocsConversion: select.value || null }));
  return row('DocsConversion',
    el('label', { class: 'field' }, el('span', {}, t('pref-docs-conversion')), select),
    el('p', { class: 'meta' }, t('pref-docs-hint')));
}

function theme() {
  const { t } = screen.ctx;
  const select = el('select', { 'aria-label': t('pref-theme') },
    el('option', { value: '', selected: form.edited.UITheme !== 'light' }, t('pref-theme-system')),
    el('option', { value: 'light', selected: form.edited.UITheme === 'light' }, t('pref-theme-light')));
  select.addEventListener('change', () => set({ UITheme: select.value || null }));
  return row('UITheme', el('label', { class: 'field' }, el('span', {}, t('pref-theme')), select));
}

function language() {
  const { t } = screen.ctx;
  const current = form.edited.Language ?? '';
  const select = el('select', { 'aria-label': t('pref-language') },
    el('option', { value: '', selected: current === '' }, t('pref-language-auto')),
    ...LANGUAGES.map(({ value, label }) =>
      el('option', { value, selected: current === value }, label)));
  select.addEventListener('change', () => set({ Language: select.value || null }));
  return row('Language', el('label', { class: 'field' }, el('span', {}, t('pref-language')), select));
}
