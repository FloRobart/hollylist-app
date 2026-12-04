/*
 * Shows the reminders of the events, sent by the API with Web Push, even when HollyList is closed.
 * Registered by web_push_reminder_notifier.dart when the user enables the reminders on this browser.
 * It never intercepts a request: no page of the application is in its scope.
 */

self.addEventListener('install', () => self.skipWaiting());

self.addEventListener('push', (event) => {
    const reminder = event.data.json();

    event.waitUntil(
        self.registration.showNotification(reminder.title, {
            body: reminder.body,
            icon: 'icons/Icon-192.png',
            lang: 'fr',
            data: { path: reminder.path },
        }),
    );
});

/* The pages of the application are after the "#" of its address */
self.addEventListener('notificationclick', (event) => {
    event.notification.close();

    const pageUrl = new URL(`./#${event.notification.data.path}`, self.location.href);
    event.waitUntil(self.clients.openWindow(pageUrl.href));
});
