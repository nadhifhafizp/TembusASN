// Bersihkan Service Worker lama yang mungkin tersisa di localhost:3000.
self.addEventListener("install", () => {
  self.skipWaiting();
});

self.addEventListener("activate", () => {
  self.registration.unregister();
});
