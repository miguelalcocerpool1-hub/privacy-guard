// PRIVACY GUARD - Service Worker simple para PWABuilder
const CACHE = 'privacy-guard-v1';
self.addEventListener('install', (e) => {
  self.skipWaiting();
});
self.addEventListener('activate', (e) => {
  self.clients.claim();
});
self.addEventListener('fetch', (e) => {
  // No cacheamos Firebase, solo dejamos pasar la red
  // Así tu app siempre muestra datos nuevos
});
