// GTD 任務管理系統 - Service Worker
const CACHE_NAME = 'gtd-task-manager-v2';
const ASSETS_TO_CACHE = [
  './gtd-task-manager.html',
  './manifest.json'
];

// 安裝 Service Worker
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => {
        console.log('Opened cache');
        return cache.addAll(ASSETS_TO_CACHE);
      })
      .then(() => self.skipWaiting())
  );
});

// 激活 Service Worker
self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((cacheNames) => {
      return Promise.all(
        cacheNames
          .filter((name) => name !== CACHE_NAME)
          .map((name) => caches.delete(name))
      );
    }).then(() => self.clients.claim())
  );
});

// 攔截請求
self.addEventListener('fetch', (event) => {
  if (event.request.destination === 'document') {
    event.respondWith(
      fetch(event.request)
        .then((response) => {
          if (response && response.status === 200) {
            const responseToCache = response.clone();
            caches.open(CACHE_NAME)
              .then((cache) => cache.put(event.request, responseToCache));
          }

          return response;
        })
        .catch(() => caches.match(event.request).then((response) => {
          return response || caches.match('./gtd-task-manager.html');
        }))
    );
    return;
  }

  event.respondWith(
    caches.match(event.request)
      .then((response) => {
        // 有快取就直接返回
        if (response) {
          return response;
        }

        // 否則從網路請求
        return fetch(event.request).then(
          (response) => {
            // 檢查是否是有效的響應
            if (!response || response.status !== 200 || response.type !== 'basic') {
              return response;
            }

            // 克隆響應
            const responseToCache = response.clone();

            caches.open(CACHE_NAME)
              .then((cache) => {
                cache.put(event.request, responseToCache);
              });

            return response;
          }
        );
      })
      .catch(() => {
        // 如果網路和快取都失敗，返回離線頁面
        if (event.request.destination === 'document') {
          return caches.match('./gtd-task-manager.html');
        }
      })
  );
});

// 背景同步
self.addEventListener('sync', (event) => {
  if (event.tag === 'sync-tasks') {
    event.waitUntil(syncTasks());
  }
});

// 推送通知
self.addEventListener('push', (event) => {
  const options = {
    body: event.data.text(),
    icon: 'icon-192.png',
    badge: 'icon-192.png',
    vibrate: [200, 100, 200],
    data: {
      dateOfArrival: Date.now(),
      primaryKey: '1'
    },
    actions: [
      { action: 'view', title: '查看任務' },
      { action: 'close', title: '關閉' }
    ]
  };

  event.waitUntil(
    self.registration.showNotification('GTD 任務提醒', options)
  );
});

// 通知點擊
self.addEventListener('notificationclick', (event) => {
  event.notification.close();

  if (event.action === 'view') {
    event.waitUntil(
      clients.openWindow('./gtd-task-manager.html')
    );
  }
});

// 同步任務函數
function syncTasks() {
  // 這裡可以添加雲端同步邏輯
  return Promise.resolve();
}
