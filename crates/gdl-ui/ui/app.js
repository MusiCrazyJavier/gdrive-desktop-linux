// Entrada de todas as janelas: carrega os textos, aplica o tema, mostra a tela da query e o aviso
// de serviço fora do ar (que some sozinho quando ele volta, recarregando a tela).

import { api, prefValue } from './api.js';
import { el, icon } from './components.js';
import { I18n, parseFtl } from './i18n.js';
import { currentScreen } from './router.js';

// As telas que já existem; as outras mostram o aviso de "em construção".
const READY = new Set([
  'feedback', 'home', 'onboarding', 'preferences', 'search', 'share',
  'shortcut', 'uninstall', 'versions',
]);

const screen = currentScreen(location.search);
// Os textos e o código da tela chegam juntos.
const [{ locale, source, official }, module] = await Promise.all([
  api.strings(),
  import(READY.has(screen) ? `./screens/${screen}.js` : './screens/pending.js'),
]);
const i18n = new I18n(parseFtl(source), locale);
document.documentElement.lang = locale;

const root = el('div', { id: 'screen' });
const bannerText = el('span', {}, i18n.t('service-unavailable'));
const bannerButton = el('button', { onclick: () => show() }, i18n.t('action-retry'));
const banner = el(
  'div',
  { class: 'banner', role: 'status', hidden: true },
  icon('cloud_off'),
  bannerText,
  bannerButton,
);
document.body.append(banner, root);

// `official`: GeraSync, com o Client ID embutido. `reloadLanguage` é para quem acabou de salvar
// o idioma: relê os textos, redesenha a própria janela e avisa as outras.
const context = {
  api, locale, official, t: i18n.t,
  reloadLanguage: async () => {
    await api.languageChanged();
    await applyLanguage();
  },
};

async function render() {
  try {
    await module.render(root, context);
  } catch (error) {
    // Sem serviço o aviso já aparece; outros erros vão para o console.
    if (error?.name !== 'Unavailable') console.error(error);
  }
}

// `UITheme`: `light` força o claro; senão vale o do sistema.
async function applyTheme() {
  try {
    const prefs = await api.call('preferences');
    const theme = prefValue(prefs, 'UITheme');
    if (theme === 'light' || theme === 'dark') document.documentElement.dataset.theme = theme;
    else delete document.documentElement.dataset.theme;
  } catch {
    // Sem serviço, fica o tema do sistema.
  }
}

// Relê o idioma efetivo no processo da janela e redesenha a tela aberta (inclusive o aviso de
// serviço fora do ar) no idioma novo.
async function applyLanguage() {
  const strings = await api.strings();
  i18n.set(parseFtl(strings.source), strings.locale);
  context.locale = strings.locale;
  document.documentElement.lang = strings.locale;
  bannerText.textContent = i18n.t('service-unavailable');
  bannerButton.textContent = i18n.t('action-retry');
  await show();
}

// Tema e tela juntos, para não piscar do tema do sistema para o escolhido.
const show = () => Promise.all([applyTheme(), render()]);
await Promise.all([
  api.onService((up) => {
    banner.hidden = up;
    if (up) show();
  }),
  api.on('preferences-changed', applyTheme),
  api.on('language-changed', () => applyLanguage().catch((error) => console.error(error))),
]);
show();
