// Búsqueda en la barra superior: al escribir muestra los archivos del Drive en una lista
// desplegable, sin abrir otra ventana. Vacío muestra los recientes; Enter o clic abre el
// archivo; las flechas recorren la lista y Esc o un clic fuera la cierran. Reutiliza la lógica
// sin DOM de `screens/search/model.js`.

import { el, errorText, icon, toastError } from '../../components.js';
import { debounce, folderOf, iconFor, moveSelection, shownFor } from '../search/model.js';

const TYPING_MS = 250;

// `getCtx()` devuelve el contexto actual de la ventana principal (la cuenta y la montura pueden
// cambiar). Devuelve la barra ya armada; `focus()` enfoca el campo.
export function inlineSearch(getCtx, t) {
  const state = { shown: null, results: [], rows: [], selected: -1, asked: 0 };
  const input = el('input', {
    class: 'search',
    type: 'search',
    role: 'combobox',
    placeholder: t('search-placeholder'),
    'aria-label': t('search-placeholder'),
    'aria-controls': 'home-search-results',
    'aria-expanded': 'false',
    autocomplete: 'off',
    spellcheck: 'false',
  });
  const list = el('div', {
    id: 'home-search-results',
    class: 'search-results',
    role: 'listbox',
    hidden: true,
  });
  const wrap = el('div', { class: 'search-wrap' }, icon('search'), input, list);
  const typed = debounce(() => find(input.value), TYPING_MS);

  const openList = () => {
    list.hidden = false;
    input.setAttribute('aria-expanded', 'true');
  };
  const close = () => {
    list.hidden = true;
    input.setAttribute('aria-expanded', 'false');
    input.setAttribute('aria-activedescendant', '');
    state.selected = -1;
    state.rows.forEach((row) => row.setAttribute('aria-selected', 'false'));
  };

  async function ask(query) {
    const { api } = getCtx();
    const text = query.trim();
    try {
      return {
        text,
        results: text ? await api.call('search', { query: text }) : await api.call('recent_items'),
      };
    } catch (error) {
      return { text, results: [], error };
    }
  }

  function draw({ text, results, error }) {
    const ctx = getCtx();
    const { t } = ctx;
    const mount = ctx.home?.status?.mount_point ?? '';
    let notice = null;
    if (error) notice = el('p', { class: 'empty' }, t('search-failed', { error: errorText(error) }));
    else if (!text) notice = el('h2', { class: 'search-heading' }, t('search-recent'));
    else if (!results.length) notice = el('p', { class: 'empty' }, t('search-none', { query: text }));
    const rows = results.map((result, i) =>
      el(
        'div',
        {
          class: 'result',
          role: 'option',
          id: `home-result-${i}`,
          'aria-selected': 'false',
          onclick: () => open(result),
        },
        icon(iconFor(result.mime, result.name)),
        el('div', { class: 'result-text' },
          el('span', { class: 'name' }, result.name),
          el('span', { class: 'meta name' }, folderOf(result.path, mount))),
      ));
    Object.assign(state, { shown: text, results, rows, selected: -1 });
    list.replaceChildren(...(notice ? [notice] : []), ...rows);
    input.setAttribute('aria-activedescendant', '');
    openList();
  }

  async function find(query) {
    const asked = ++state.asked;
    openList();
    const answer = await ask(query);
    if (asked === state.asked) draw(answer);
  }

  function select(index) {
    state.selected = index;
    state.rows.forEach((row, i) => row.setAttribute('aria-selected', String(i === index)));
    const row = state.rows[index];
    input.setAttribute('aria-activedescendant', row?.id ?? '');
    row?.scrollIntoView({ block: 'nearest' });
  }

  function open(result) {
    if (!result) return;
    const { api } = getCtx();
    api.call('open_item', { item_id: result.id, target: 'file' })
      .then(() => {
        typed.cancel();
        close();
      }, toastError);
  }

  async function enter() {
    typed.cancel();
    const wanted = input.value.trim();
    if (!shownFor(input.value, state.shown)) await find(input.value);
    if (shownFor(input.value, state.shown) && wanted) {
      open(state.results[Math.max(0, state.selected)]);
    }
  }

  input.addEventListener('input', () => {
    openList();
    typed();
  });
  input.addEventListener('focus', () => {
    if (!input.value.trim()) find('');
  });
  input.addEventListener('keydown', (e) => {
    const moves = { ArrowDown: 1, ArrowUp: -1 };
    if (moves[e.key]) {
      e.preventDefault();
      select(moveSelection(state.selected, moves[e.key], state.results.length));
    } else if (e.key === 'Enter') {
      e.preventDefault();
      enter().catch(() => {});
    } else if (e.key === 'Escape') {
      e.preventDefault();
      typed.cancel();
      close();
      input.blur();
    }
  });
  document.addEventListener('pointerdown', (e) => {
    if (!wrap.contains(e.target)) close();
  });

  return { node: wrap, input, focus: () => { input.focus(); input.select(); } };
}
