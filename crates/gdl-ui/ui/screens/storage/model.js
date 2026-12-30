// A lógica da seção Armazenamento sem DOM: os segmentos da barra de uso, o código aleatório das
// confirmações fortes e a conversão da miniatura em endereço `data:`.

const KEYS = ['drive', 'trash', 'other', 'free'];

// As partes da barra, `[{ key, bytes, percent }]`: arquivos do Drive (sem a lixeira), lixeira,
// outros serviços Google e livre. Com `quota_total` negativo o armazenamento é ilimitado: a
// barra mostra só o que está ocupado e o livre fica zerado. As porcentagens são inteiras e
// somam 100 (os pontos do arredondamento vão para as maiores sobras).
export function usageSegments(overview) {
  const used = Math.max(0, overview.quota_used ?? 0);
  const driveUsed = Math.max(0, overview.drive_used ?? 0);
  const trash = Math.min(Math.max(0, overview.trash_used ?? 0), driveUsed);
  const drive = Math.max(0, driveUsed - trash);
  const other = Math.max(0, used - driveUsed);
  const limited = (overview.quota_total ?? -1) > 0;
  const total = limited ? overview.quota_total : null;
  const free = limited ? Math.max(0, total - used) : 0;
  const bytes = [drive, trash, other, free];
  const denom = limited ? Math.max(total, used) : used;
  const exact = denom > 0 ? bytes.map((b) => (b * 100) / denom) : limited ? [0, 0, 0, 100] : [0, 0, 0, 0];
  const percent = exact.map(Math.floor);
  if (denom > 0) {
    const order = exact.map((value, i) => [value - percent[i], i]).sort((a, b) => b[0] - a[0]);
    const left = 100 - percent.reduce((a, b) => a + b, 0);
    for (let k = 0; k < left; k++) percent[order[k][1]]++;
  }
  return KEYS.map((key, i) => ({ key, bytes: bytes[i], percent: percent[i] }));
}

// Um código de quatro dígitos para as confirmações de ações irreversíveis. `random` existe para
// os testes; na janela vale `crypto.getRandomValues`.
export function newConfirmCode(random) {
  if (random) return String(Math.floor(random() * 10_000)).padStart(4, '0');
  const buffer = new Uint32Array(1);
  globalThis.crypto.getRandomValues(buffer);
  return String(buffer[0] % 10_000).padStart(4, '0');
}

export function codeMatches(input, code) {
  return String(input ?? '').trim() === code;
}

export function totalBytes(items) {
  return items.reduce((sum, item) => sum + (item.size || 0), 0);
}

// Os bytes da miniatura como `data:` (a CSP da janela aceita `data:` em `img-src`).
export function bytesToDataUrl(bytes, mime = 'image/png') {
  const data = bytes instanceof Uint8Array ? bytes : Uint8Array.from(bytes);
  let binary = '';
  for (let i = 0; i < data.length; i += 0x8000) {
    binary += String.fromCharCode(...data.subarray(i, i + 0x8000));
  }
  return `data:${mime};base64,${btoa(binary)}`;
}
