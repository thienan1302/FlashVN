/* FlashVN Offline-First Service Worker (v4.5.0 — Unit 1-10 Vocab & Multi-platform GitHub Pages /FlashVN/ compatible) */
const FV_CACHE_PREFIX = 'flashvn-';
const FV_CACHE = 'flashvn-shell-v43';
const FV_CORE_ASSETS = [
  './',
  './index.html',
  './flashcard-app.html',
  './manifest.webmanifest',
  './icon-192.png',
  './icon-512.png',
  './icon-512-maskable.png',
  './apple-touch-icon.png',
  './writing-bank.json'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(FV_CACHE)
      .then((cache) => Promise.all(
        FV_CORE_ASSETS.map((asset) =>
          cache.add(asset).catch(() => null)
        )
      ))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(
        keys
          .filter((k) => k.startsWith(FV_CACHE_PREFIX) && k !== FV_CACHE)
          .map((k) => caches.delete(k))
      ))
      .then(() => self.clients.claim())
  );
});

function fvShouldCacheRequest(url) {
  const h = url.hostname.toLowerCase();
  if (h.includes('generativelanguage.googleapis.com')) return false;
  if (h.includes('accounts.google.com')) return false;
  if (h.includes('supabase.co')) return false;
  if (h.includes('youtube.com') || h.includes('youtube-nocookie.com') || h.includes('youtu.be') || h.includes('ytimg.com') || h.includes('googlevideo.com')) return false;
  if (url.searchParams.has('key') || url.searchParams.has('api_key') || url.searchParams.has('token')) return false;
  return (
    url.origin === self.location.origin ||
    h.includes('cdn.tailwindcss.com') ||
    h.includes('cdn.jsdelivr.net') ||
    h.includes('unpkg.com') ||
    h.includes('fonts.googleapis.com') ||
    h.includes('fonts.gstatic.com')
  );
}

function fvIsNetworkFirst(req, url) {
  if (req.mode === 'navigate') return true;
  if (url.origin !== self.location.origin) return false;
  const p = url.pathname.toLowerCase();
  return (
    p.endsWith('/') ||
    p.endsWith('/index.html') ||
    p.endsWith('/flashcard-app.html') ||
    p.endsWith('/manifest.webmanifest') ||
    p.endsWith('/writing-bank.json')
  );
}

self.addEventListener('fetch', (event) => {
  const req = event.request;
  if (req.method !== 'GET') return;
  let url;
  try { url = new URL(req.url); } catch (e) { return; }
  if (!fvShouldCacheRequest(url)) return;

  // Network-first for HTML, manifest, and writing-bank.json so updates arrive cleanly while online
  if (fvIsNetworkFirst(req, url)) {
    event.respondWith(
      fetch(req).then((resp) => {
        if (resp && resp.status === 200 && resp.type === 'basic') {
          const clone = resp.clone();
          caches.open(FV_CACHE).then((cache) => cache.put(req, clone)).catch(() => {});
        }
        return resp;
      }).catch(async () => {
        const cached = await caches.match(req);
        if (cached) return cached;
        if (req.mode === 'navigate') {
          const appCached = await caches.match('./flashcard-app.html');
          if (appCached) return appCached;
          const idxCached = await caches.match('./index.html');
          if (idxCached) return idxCached;
        }
        return new Response('Offline', { status: 503, statusText: 'Offline' });
      })
    );
    return;
  }

  // Cache-first for icons and allowed static CDN assets
  event.respondWith(
    caches.match(req).then((cached) => {
      if (cached) return cached;
      return fetch(req).then((resp) => {
        if (resp && resp.status === 200 && (resp.type === 'basic' || resp.type === 'cors')) {
          const clone = resp.clone();
          caches.open(FV_CACHE).then((cache) => cache.put(req, clone)).catch(() => {});
        }
        return resp;
      }).catch(() => new Response('Offline', { status: 503, statusText: 'Offline' }));
    })
  );
});
