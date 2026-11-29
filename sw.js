/* RecipeStockPos v22 — no offline data cache: everything comes live from the network */
const CACHE = 'recipestockpos-v22';

self.addEventListener('install', e => { self.skipWaiting(); });

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys()
      .then(keys => Promise.all(keys.map(k => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET') return;
  let url;
  try { url = new URL(req.url); } catch (_) { return; }
  if (!url.protocol.startsWith('http')) return;
  if (url.origin !== location.origin) return;
  e.respondWith(fetch(req, { cache: 'no-store' }));
});
