// The site before Starlight installed a service worker in visitors' browsers.
// This replacement deletes its caches and removes it. Keep this file.
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys()
      .then(names => Promise.all(names.map(name => caches.delete(name))))
      .then(() => self.registration.unregister())
  );
});
