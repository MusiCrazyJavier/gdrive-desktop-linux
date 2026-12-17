// Primeiro uso: os passos numa lista à esquerda e o passo atual à direita, com Pular, Voltar e
// Continuar. A lógica dos passos fica em `onboarding/model.js`; aqui, o DOM e as chamadas.

import { prefValue } from '../api.js';
import { attempt, card, choice, el, errorText, stylesheet, toast, toastError } from '../components.js';
import { formatSize } from '../format.js';
import { screenArg } from '../router.js';
import { GUIDE, SLOW_LOGIN_MS, actions, firstState, needsClient, nextStep, slowLogin, stepsFor, summaryRows, troublesFor } from './onboarding/model.js';
import { refusalToast } from './folder-actions.js';
import { configurator, folderName } from './preferences/folders.js';

// O estado entre as chamadas de `render` (ela é chamada de novo quando o serviço volta).
// `add` (o menu da conta pede outra conta) ou `resume:<e-mail>` (a conta que precisa entrar de
// novo) vêm no argumento da tela; sem eles, o primeiro uso de sempre.
function loginMode(arg) {
  if (arg === 'add') return { mode: 'add' };
  return arg?.startsWith('resume:') ? { mode: 'resume', expected: arg.slice('resume:'.length) } : {};
}

// `picked`: as pastas marcadas no passo de pastas, sincronizadas ao concluir; `suggested`: a
// conferência delas (feita uma vez: ela percorre a pasta inteira).
const screen = { root: null, ctx: null, state: null, listening: null, picked: new Set(), suggested: null, summary: null, loginStarted: null, slowTimer: null, indexing: null, progress: null, excluded: null, excludedDirty: false, saving: false };

function excludedList(value) {
  return Array.isArray(value) ? value : [];
}

export async function render(root, ctx) {
  const css = stylesheet('screens/onboarding.css');
  Object.assign(screen, { root, ctx });
  screen.listening ??= ctx.api.on('login-finished', async ({ ok, error }) => {
    // A pasta do Drive existe a partir do login.
    const mount = ok ? (await ctx.api.call('status').catch(() => null))?.mount_point : undefined;
    screen.indexing = null;
    screen.progress = null;
    dispatch({ type: 'login-finished', ok, error, mount });
  });
  // Depois que o navegador aprova, o serviço lê o Drive pela primeira vez; mostra o andamento no
  // lugar da espera pelo navegador (inclusive ao adicionar outra conta, com outra já conectada).
  screen.listeningStatus ??= ctx.api.on('status-changed', async () => {
    if (screen.state?.step !== 'waiting') return;
    const status = await ctx.api.call('status', { account: '' }).catch(() => null);
    if (!status) return;
    if (status.indexing) {
      const first = screen.indexing == null;
      screen.indexing = status.indexed;
      if (first) draw(false);
      else if (screen.progress) {
        screen.progress.textContent = screen.ctx.t('onboarding-indexing-text', { count: status.indexed });
      }
    }
  });
  const prefs = await ctx.api.call('preferences').catch(() => []);
  if (screen.excluded == null) screen.excluded = excludedList(prefValue(prefs, 'ExcludedFolders', []));
  if (!screen.state) {
    const status = await ctx.api.call('status').catch(() => ({}));
    screen.state = firstState({
      official: ctx.official,
      signedIn: status.state !== 'signed-out',
      loginOnly: prefValue(prefs, 'DisableOnboardingDialog', false) === true,
      foldersOff: prefValue(prefs, 'DisableMirroredFolders', false) === true,
      mount: status.mount_point,
      ...loginMode(screenArg(location.search)),
    });
  }
  await css;
  draw();
}

function dispatch(event) {
  // Concluir no passo de pastas grava as exclusões e sincroniza as marcadas antes de fechar a
  // janela: o primeiro escaneio já deixa as subpastas excluídas de fora.
  if (event.type === 'continue' && screen.state.step === 'folders' && !event.added
      && (screen.picked.size || screen.excludedDirty)) {
    if (screen.saving) return;
    screen.saving = true;
    addPicked().then((ok) => {
      screen.saving = false;
      if (ok) dispatch({ ...event, added: true });
    });
    return;
  }
  const before = screen.state.step;
  screen.state = nextStep(screen.state, event);
  const moved = screen.state.step !== before;
  if (moved && screen.state.step === 'waiting') beginLogin();
  else if (moved) clearTimeout(screen.slowTimer);
  // O Resumo lê o serviço uma vez por visita, não a cada redesenho.
  if (moved) screen.summary = null;
  if (event.type !== 'edit') draw(moved);
}

// Pede o login ao serviço (ele abre o navegador); o fim chega pelo evento `login-finished`. Um
// minuto depois, se ainda espera, o passo redesenha com a ajuda de "O login está demorando?".
function beginLogin() {
  screen.loginStarted = Date.now();
  clearTimeout(screen.slowTimer);
  screen.slowTimer = setTimeout(() => screen.state.step === 'waiting' && draw(false), SLOW_LOGIN_MS);
  const { mode, expected, clientId, secret } = screen.state;
  // Sem Client ID, o serviço usa o que a primeira conta guardou (no GeraSync, sempre o embutido).
  const credentials = mode ? { expected } : { client_id: clientId.trim(), client_secret: secret.trim() };
  screen.ctx.api
    .call('begin_login', credentials)
    .then((url) => dispatch({ type: 'login-url', url }))
    .catch((e) => dispatch({ type: 'login-finished', ok: false, error: errorText(e) }));
}

async function addPicked() {
  const { api, t } = screen.ctx;
  if (screen.excludedDirty) {
    try {
      await api.call('set_preferences', {
        values: [['ExcludedFolders', JSON.stringify(excludedList(screen.excluded))]],
      });
      screen.excludedDirty = false;
    } catch (error) {
      toastError(error);
      return false;
    }
  }
  const adding = [...screen.picked].map((path) =>
    api.call('add_local_folder', { path, merge: true }).catch(refusalToast(t)));
  screen.picked.clear();
  await Promise.all(adding);
  return true;
}

async function pickExcluded() {
  const { api, t } = screen.ctx;
  const dir = await api.pickFolder(t('pref-pick-folder')).catch(() => null);
  if (!dir || excludedList(screen.excluded).includes(dir)) return;
  screen.excluded = [...excludedList(screen.excluded), dir];
  screen.excludedDirty = true;
  draw(false);
}

function removeExcluded(path) {
  screen.excluded = excludedList(screen.excluded).filter((p) => p !== path);
  screen.excludedDirty = true;
  draw(false);
}

// Desenha o passo atual; o foco vai para o primeiro campo (ou para Continuar) só ao trocar de
// passo. No fim, fecha a janela.
function draw(moved = true) {
  const { ctx, state } = screen;
  if (state.step === 'end') {
    ctx.api.closeWindow();
    return;
  }
  const { t } = ctx;
  const steps = stepsFor(state);
  const at = steps.indexOf(state.step);
  const list = el(
    'ol',
    { class: 'steps', 'aria-label': t('onboarding-steps') },
    steps.map((step, i) =>
      el('li', { class: i < at ? 'done' : '', 'aria-current': i === at ? 'step' : false }, t(`onboarding-step-${step}`)),
    ),
  );
  screen.root.replaceChildren(
    el('div', { class: 'onboarding' }, list, el('main', { class: 'step' }, el('div', { class: 'step-body' }, ...STEPS[state.step](ctx, state)), footer())),
  );
  if (moved) screen.root.querySelector('input, .continue')?.focus();
}

const PRIMARY = { continue: 'onboarding-continue', retry: 'action-retry', finish: 'onboarding-finish' };

// Pular, Voltar e o botão principal, conforme o passo (`actions` do modelo).
function footer() {
  const { t } = screen.ctx;
  const { skip, back, primary } = actions(screen.state);
  const button = (type, label, cls) => el('button', { class: cls, onclick: () => dispatch({ type }) }, label);
  return el(
    'div',
    { class: 'actions' },
    skip ? button('skip', t('onboarding-skip'), 'text skip') : [],
    back ? button('back', t('onboarding-back'), 'tonal back') : [],
    primary ? button('continue', t(PRIMARY[primary]), 'filled continue') : [],
  );
}

const title = (text) => el('h1', { class: 'step-title' }, text);

// Um valor para colar no Google Cloud, com o botão que o copia.
function copyRow({ api, t }, { label, text }) {
  const copy = () => attempt(api.copy(text), () => toast(t('onboarding-setup-copied')));
  return el('div', { class: 'copy-row' },
    label ? el('span', { class: 'copy-label' }, t(`onboarding-setup-field-${label}`)) : [],
    el('code', {}, text),
    el('button', { class: 'text', onclick: copy }, t('onboarding-setup-copy')));
}

// Uma parte do guia: o que fazer na página, os valores para copiar e o botão que a abre.
function guideSection(ctx, { id, link, copy = [] }) {
  const { api, t } = ctx;
  return el('li', { class: 'card guide-part' },
    el('h2', {}, t(`onboarding-setup-${id}-title`)),
    el('p', {}, t(`onboarding-setup-${id}-text`)),
    copy.map((text) => copyRow(ctx, text)),
    el('button', { class: 'tonal', onclick: () => attempt(api.openLink(link)) }, t('onboarding-setup-open')));
}

// Um problema comum do login e o que fazer; a lista toda (nenhuma no GeraSync, que não tem guia).
const trouble = (t, id) => [el('dt', {}, t(`onboarding-trouble-${id}`)), el('dd', {}, t(`onboarding-trouble-${id}-fix`))];
const troubles = (t, official) => {
  const ids = troublesFor(official);
  return !ids.length ? [] : el('details', { class: 'troubles' },
    el('summary', {}, t('onboarding-trouble-title')),
    el('dl', {}, ids.flatMap((id) => trouble(t, id))));
};

// O passo de `add` e de `resume`: o que vai acontecer e o erro do último login.
const accountStep = (mode) => ({ t }, state) => [
  title(t(`onboarding-${mode}-title`)),
  el('p', {}, t(`onboarding-${mode}-text`, { account: state.expected })),
  el('p', { class: 'step-error', role: 'alert' }, state.error ? t(...state.error) : []),
];

// O conteúdo de cada passo: `(ctx, state) => [nós]`.
const STEPS = {
  add: accountStep('add'),
  resume: accountStep('resume'),

  setup(ctx) {
    const { api, t } = ctx;
    return [
      title(t('onboarding-setup-title')),
      el('p', {}, t('onboarding-setup-text')),
      el('ol', { class: 'guide' }, GUIDE.map((section) => guideSection(ctx, section))),
      troubles(t, ctx.official),
      el('button', { class: 'text', onclick: () => attempt(api.openLink('client-id-guide')) }, t('onboarding-client-guide')),
    ];
  },

  'sign-in'({ api, t }, state) {
    const error = el('p', { class: 'step-error', role: 'alert' }, state.error ? t(...state.error) : []);
    const field = (id, key, label, type) => {
      const input = el('input', { id, type, value: state[key], autocomplete: 'off', spellcheck: 'false' });
      input.addEventListener('input', () => {
        dispatch({ type: 'edit', field: key, value: input.value });
        error.replaceChildren();
      });
      input.addEventListener('keydown', (e) => {
        if (e.key === 'Enter') dispatch({ type: 'continue' });
      });
      return el('label', { class: 'field' }, el('span', {}, label), input);
    };
    const fields = !needsClient(state) ? [] : [
      field('client-id', 'clientId', t('onboarding-client-id'), 'text'),
      field('client-secret', 'secret', t('onboarding-client-secret'), 'password'),
      el('p', { class: 'meta' }, t('onboarding-client-note')),
    ];
    return [
      title(t('onboarding-sign-in-title')),
      el('p', {}, t('onboarding-sign-in-text')),
      ...fields,
      error,
      el('button', { class: 'text create-account', onclick: () => attempt(api.openLink('create-account')) },
        t('onboarding-create-account')),
    ];
  },

  waiting({ api, t, official }, state) {
    const indexing = screen.indexing != null;
    if (indexing) {
      screen.progress = el('p', { class: 'indexing-progress', role: 'status' },
        t('onboarding-indexing-text', { count: screen.indexing }));
      return [
        title(t('onboarding-indexing-title')),
        screen.progress,
      ];
    }
    screen.progress = null;
    const generate = el('button', {
      class: 'tonal generate-link',
      disabled: !state.url,
      onclick: () => {
        attempt(api.copy(state.url), () => toast(t('onboarding-link-copied')));
        dispatch({ type: 'show-link' });
      },
    }, t('onboarding-generate-link'));
    const slow = slowLogin(screen.loginStarted, Date.now())
      ? el('div', { class: 'slow-login', role: 'status' },
        el('p', {}, el('strong', {}, t('onboarding-slow-title')), ' ', t('onboarding-slow-text')),
        el('button', { class: 'text regenerate-link', onclick: () => {
          beginLogin();
          draw(false);
        } }, t('onboarding-regenerate-link')),
        troubles(t, official))
      : [];
    return [
      title(t('onboarding-waiting-title')),
      el('p', {}, t('onboarding-waiting-text')),
      el('p', {}, t('onboarding-waiting-unverified')),
      el('p', {}, t('onboarding-waiting-other')),
      generate,
      state.linkShown
        ? el('input', { class: 'login-url', readonly: true, value: state.url, 'aria-label': t('onboarding-generate-link') })
        : [],
      slow,
    ];
  },

  intro({ t }) {
    const block = (name) => card(t(`onboarding-intro-${name}-title`), el('p', {}, t(`onboarding-intro-${name}-text`)));
    return [title(t('onboarding-intro-title')), el('div', { class: 'blocks' }, ['stream', 'sync', 'offline'].map(block))];
  },

  files({ api, t }, state) {
    return [
      title(t('onboarding-files-title')),
      el('p', {}, t('onboarding-files-text', { path: state.mount })),
      el('button', { class: 'tonal', onclick: () => attempt(api.openMount()) }, t('onboarding-open-folder')),
    ];
  },

  // O último passo oferece o tour da janela principal.
  offline({ api, t }) {
    return [
      title(t('onboarding-offline-title')),
      el('p', {}, t('onboarding-offline-text')),
      el('pre', { class: 'command' }, t('onboarding-offline-command')),
      el('p', {}, t('onboarding-offline-list')),
      el('button', { class: 'tonal take-tour', onclick: () => {
        api.openScreen('home', 'tour');
        api.closeWindow();
      } }, t('onboarding-take-tour')),
    ];
  },

  // O que foi escolhido: conta, modo, pasta do Drive, pastas do computador e subpastas excluídas
  // (as pastas marcadas já foram adicionadas ao continuar no passo delas).
  summary({ api, t }) {
    const list = el('dl', { class: 'summary' });
    screen.summary ??= Promise.all([
      api.call('status'), api.call('mirror'), api.call('local_folders'), api.call('preferences'),
    ]);
    screen.summary
      .then(([status, mirror, folders, prefs]) => {
        const excluded = excludedList(prefValue(prefs, 'ExcludedFolders', []));
        const rows = summaryRows({
          email: status.account,
          mirror: Boolean(mirror),
          mount: mirror || status.mount_point,
          folders: folders.filter((f) => f.account === status.account).map((f) => f.path),
          excluded,
        });
        list.replaceChildren(...rows.flatMap(([label, value]) =>
          [el('dt', {}, t(label)), el('dd', {}, Array.isArray(value) ? t(...value) : value)]));
      })
      .catch(toastError);
    return [title(t('onboarding-summary-title')), el('p', {}, t('onboarding-summary-text')), list];
  },

  // As pastas sugeridas (Área de trabalho, Documentos, Imagens, Vídeos) com o tamanho; a que o
  // serviço recusa aparece bloqueada, com o motivo.
  folders({ api, t, locale }) {
    const list = el('ul', { class: 'suggested-folders' });
    const row = (path, check) => {
      const box = el('input', { type: 'checkbox', checked: screen.picked.has(path), disabled: Boolean(check.refusal) });
      box.addEventListener('change', () => (box.checked ? screen.picked.add(path) : screen.picked.delete(path)));
      const detail = check.refusal
        ? t(check.refusal)
        : t('folder-config-summary', { files: check.files, size: formatSize(check.size, locale) });
      return el('li', { 'data-path': path }, choice(box, el('strong', {}, folderName(path)), el('br'), el('span', { class: 'meta' }, detail)));
    };
    screen.suggested ??= api.suggestedFolders().then((paths) => Promise.all(paths.map(async (path) =>
      [path, configurator(await api.call('check_local_folder', { path }))])));
    screen.suggested
      .then((checks) => checks.map(([path, check]) => row(path, check)))
      .then((rows) => list.replaceChildren(...(rows.length ? rows : [el('li', { class: 'empty' }, t('onboarding-folders-none'))])))
      .catch((error) => {
        // Uma falha não fica guardada: a próxima visita confere de novo.
        screen.suggested = null;
        toastError(error);
      });
    const excluded = excludedList(screen.excluded);
    const excludedListEl = el('ul', { class: 'local-folders excluded-folders' },
      ...(excluded.length
        ? excluded.map((path) => el('li', { class: 'local-folder', 'data-path': path },
          el('div', { class: 'field' },
            el('strong', {}, folderName(path)),
            el('span', { class: 'path' }, path)),
          el('button', { class: 'text', onclick: () => removeExcluded(path) },
            t('pref-excluded-remove'))))
        : [el('li', { class: 'empty' }, t('onboarding-excluded-empty'))]));
    return [
      title(t('onboarding-folders-title')),
      el('p', {}, t('onboarding-folders-text')),
      list,
      el('p', { class: 'meta' }, t('onboarding-folders-later')),
      el('div', { class: 'excluded-section' },
        el('h2', {}, t('onboarding-excluded-title')),
        el('p', { class: 'meta' }, t('onboarding-excluded-text')),
        excludedListEl,
        el('button', { class: 'tonal add-excluded-folder', onclick: pickExcluded },
          t('onboarding-excluded-add'))),
    ];
  },
};
