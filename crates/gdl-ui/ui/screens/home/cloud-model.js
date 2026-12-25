// Junta os dados novos de `entries` aos itens recentes pelo ID, para um item renomeado na web
// aparecer com o nome novo na lista de recentes. Devolve o mesmo vetor quando nada mudou.

const FIELDS = ['name', 'mime', 'is_dir', 'origin', 'owner', 'size', 'modified_ms'];

export function updateRecentEntries(recent, entries) {
  if (!Array.isArray(recent) || !recent.length) return recent;
  if (!Array.isArray(entries) || !entries.length) return recent;
  const byId = new Map();
  for (const entry of entries) {
    if (entry && typeof entry.id === 'string') byId.set(entry.id, entry);
  }
  let changed = false;
  const next = recent.map((item) => {
    if (!item || typeof item.id !== 'string') return item;
    const fresh = byId.get(item.id);
    if (!fresh) return item;
    const merged = {
      ...item,
      name: fresh.name ?? item.name,
      mime: fresh.mime ?? item.mime,
      is_dir: Boolean(fresh.is_dir),
      origin: fresh.origin ?? item.origin,
      owner: fresh.owner ?? item.owner,
      size: fresh.size ?? item.size,
      modified_ms: fresh.modified_ms ?? item.modified_ms,
    };
    if (FIELDS.every((field) => merged[field] === item[field])) return item;
    changed = true;
    return merged;
  });
  return changed ? next : recent;
}
