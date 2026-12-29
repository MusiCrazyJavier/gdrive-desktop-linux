// Menu "Mais opções".

import { attempt, confirmDialog, popupMenu, toast } from '../../components.js';
import { disconnectAll } from './disconnect.js';
import { splitArg, withoutAccount } from './model.js';
import { HOME_TOUR } from '../../tour/model.js';
import { startTour } from '../../tour/tour.js';

export async function moreMenu(anchor, ctx) {
  const { api, t, home } = ctx;
  const signedIn = home.status && !withoutAccount(home.status.state);
  const verbose = await api.call('verbose_logging').catch(() => false);
  // O que já vive nas Preferências não se repete aqui; "Acerca de" fica como atalho.
  popupMenu(anchor, [
    { id: 'feedback', label: t('more-feedback'), action: () => api.openScreen('feedback') },
    { id: 'diagnostics', label: t('more-diagnostics'), action: () => attempt(api.call('generate_diagnostics'), () => toast(t('diagnostics-done'))) },
    {
      id: 'verbose',
      label: t(verbose ? 'more-verbose-off' : 'more-verbose-on'),
      action: () => attempt(api.call('set_verbose_logging', { on: !verbose }), () => toast(t(verbose ? 'verbose-off-done' : 'verbose-on-done'))),
    },
    '-',
    { id: 'reset', label: t('more-reset'), action: () => reset(ctx) },
    { id: 'reset-local', label: t('more-reset-local'), action: () => resetLocal(ctx), disabled: !signedIn },
    { id: 'disconnect-all', label: t('account-disconnect-all'), action: () => disconnectAll(ctx), disabled: !signedIn },
    '-',
    { id: 'preferences', label: t('more-preferences'), action: () => api.openScreen('preferences') },
    { id: 'about', label: t('more-about'), action: () => api.openScreen('preferences', 'about') },
    { id: 'quit', label: t('more-quit'), action: () => quit(ctx) },
  ]);
}

// O que pedem ao abrir a janela (`home:<argumento>`): da bandeja, que não tem diálogo, as ações
// com confirmação (Sair só vem para cá com algo pendente); do primeiro uso e das Preferências, o
// tour; do aviso de Lost and Found, a escolha da pasta para onde mover tudo.
// A chave vem do argumento da janela: comparações fixas (sem objeto/Map indexado pela entrada)
// para que `toString`, `__proto__` ou qualquer nome estranho não alcance outra função.
export function runArg(arg, ctx) {
  const [key, rest] = splitArg(arg);
  if (key === 'reset-preferences') reset(ctx);
  else if (key === 'disconnect-all') disconnectAll(ctx);
  else if (key === 'quit') quit(ctx);
  else if (key === 'tour') startTour(HOME_TOUR, ctx.t);
  else if (key === 'move-lost-found') moveLostAndFound(ctx, rest);
}

async function moveLostAndFound({ api, t }, account) {
  const dest = await api.pickFolder(t('lost-found-pick-folder')).catch(() => null);
  if (!dest) return;
  attempt(api.call('move_lost_and_found', { account, dest }), (count) =>
    toast(t('lost-found-moved', { count })));
}

async function reset({ api, t }) {
  const ok = await confirmDialog({
    title: t('reset-title'),
    body: t('reset-body'),
    confirm: t('reset-confirm'),
    cancel: t('action-cancel'),
  });
  if (ok) attempt(api.call('reset_preferences'), () => toast(t('reset-done')));
}

// Apaga banco e cache da conta e a reindexa; com envios pendentes o serviço recusa e o erro diz
// quantos.
async function resetLocal({ api, t }) {
  const { account } = await api.call('status');
  const ok = await confirmDialog({
    title: t('reset-local-title'),
    body: t('reset-local-body', { account }),
    confirm: t('reset-confirm'),
    cancel: t('action-cancel'),
    danger: true,
  });
  if (ok) attempt(api.call('reset_local_data', { account }), () => toast(t('reset-local-done')));
}

// Com itens sincronizando, pergunta antes de encerrar o serviço.
async function quit({ api, t, home }) {
  const pending = Math.max(home.status?.syncing ?? 0, home.status?.pending_uploads ?? 0);
  if (pending > 0) {
    const ok = await confirmDialog({
      title: t('quit-title'),
      body: t('quit-body', { count: pending }),
      confirm: t('more-quit'),
      cancel: t('action-cancel'),
    });
    if (!ok) return;
  }
  await api.call('quit').catch(() => {});
  api.closeWindow();
}
