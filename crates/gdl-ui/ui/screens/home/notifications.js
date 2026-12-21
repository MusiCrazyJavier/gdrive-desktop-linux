// Notificações: o histórico dos avisos, marcados como lidos ao abrir. Cada aviso fica num cartão
// com o texto em cima e as ações numa linha própria (sem empalmar); ao atender uma ação, o aviso
// some da lista na hora.

import { el, icon, toast, toastError } from '../../components.js';
import { formatAgo } from '../../format.js';
import { notificationActionLabel, notificationActions } from './model.js';

export async function render({ api, t, locale, home }) {
  const [items, settings] = await Promise.all([api.call('notifications'), api.call('notification_settings')]);
  if (items.some((n) => !n.read)) api.call('mark_notifications_read').catch(() => {});
  // Abrir a visão marca tudo como lido: o selo zera sem perguntar de novo ao serviço.
  home.setUnread(0);
  const mutable = new Set(settings.filter((s) => s.enabled).map((s) => s.kind));
  const root = el('div', { class: 'notifications' });
  let rows = [...items];

  const draw = () => {
    if (!rows.length) {
      root.replaceChildren(el('p', { class: 'empty' }, t('notifications-empty')));
      return;
    }
    const now = Date.now();
    root.replaceChildren(el('ul', { class: 'list notifications-list' }, rows.map((n) => row(n, now))));
  };

  // Tira o aviso da lista assim que a ação termina (o serviço também o tira e avisa a janela).
  const finish = (id) => {
    rows = rows.filter((n) => n.id !== id);
    draw();
  };

  const row = (n, now) => {
    let busy = false;
    const act = (work, done) => () => {
      if (busy) return;
      busy = true;
      work()
        .then(() => {
          done?.();
          finish(n.id);
        })
        .catch((error) => {
          busy = false;
          toastError(error);
        });
    };
    const action = (key) => key === 'mute'
      ? el('button', {
        class: 'tonal notification-action mute',
        onclick: act(
          () => api.call('set_notification_enabled', { kind: n.kind, enabled: false })
            .then(() => api.call('dismiss_notification', { id: n.id })),
          () => toast(t('notification-muted')),
        ),
      }, notificationActionLabel(n, key, t))
      : el('button', {
        class: 'tonal notification-action',
        onclick: act(() => api.call('invoke_notification_action', { id: n.id, key })),
      }, notificationActionLabel(n, key, t));
    return el(
      'li',
      { class: `notification-row${n.read ? '' : ' unread'}`, 'data-kind': n.kind },
      el('div', { class: 'notification-text' },
        el('strong', { class: 'name' }, n.title),
        el('p', { class: 'body' }, n.body),
        el('span', { class: 'meta' }, formatAgo(n.time_ms, now, locale))),
      el('div', { class: 'notification-actions' },
        notificationActions(n, mutable).map(action),
        el('button', {
          class: 'icon-button notification-dismiss',
          'aria-label': t('notification-dismiss'),
          onclick: act(() => api.call('dismiss_notification', { id: n.id })),
        }, icon('close'))),
    );
  };

  draw();
  return root;
}
