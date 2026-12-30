
const CACHE_NAME = 'wotk-v2';
const urlsToCache = [
  '/',
  '/index.html',
  '/home.html',
  '/impressum.html',
  '/atheists.html',
  '/manifest.json',
  '/favicon.ico',
  '/assets/images/favicon.svg',
  '/assets/images/logo-on-dark.svg',
  '/assets/images/home_jumbotron.svg',
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css',
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js'
];

self.addEventListener('install', event => {
  self.skipWaiting();
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(urlsToCache))
  );
});

// Remove caches left behind by earlier versions of the site.
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys()
      .then(names => Promise.all(
        names.filter(name => name !== CACHE_NAME).map(name => caches.delete(name))
      ))
      .then(() => self.clients.claim())
  );
});

// Network first, so visitors always see the current site; the cache is for offline use.
self.addEventListener('fetch', event => {
  if (event.request.method !== 'GET') return;
  event.respondWith(
    fetch(event.request).catch(async error => {
      const cached = await caches.match(event.request);
      if (cached) return cached;
      throw error;
    })
  );
});
