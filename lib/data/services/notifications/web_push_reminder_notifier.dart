import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:hollylist_app/data/services/api/push_subscriptions/push_subscription_api_client.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

/// Creates the notifier of a browser.
ReminderNotifier createPlatformReminderNotifier(
  PushSubscriptionApiClient pushSubscriptionApiClient,
) {
  return WebPushReminderNotifier(pushSubscriptionApiClient);
}

/// Subscribes the browser to the reminders sent by the server (Web Push): they appear even when
/// HollyList is closed. push_service_worker.js shows them.
class WebPushReminderNotifier implements ReminderNotifier {
  WebPushReminderNotifier(this._apiClient);

  static const String _workerUrl = 'push_service_worker.js';

  /* A scope of its own: no page of the application is in it, so this worker only shows the reminders */
  static const String _workerScope = 'push/';

  static const String _permissionGranted = 'granted';
  static const String _permissionDenied = 'denied';

  static const Duration _activationTimeout = Duration(seconds: 10);
  static const Duration _activationCheckInterval = Duration(milliseconds: 100);

  final PushSubscriptionApiClient _apiClient;

  /// Safari only supports Web Push once the application is added to the home screen of the iPhone.
  bool get _isSupported {
    return web.window.navigator.has('serviceWorker') &&
        web.window.has('PushManager') &&
        web.window.has('Notification');
  }

  @override
  bool get plansOnDevice => false;

  /// Nothing to prepare: the worker opens the page of a reminder by itself.
  @override
  Future<void> initialize(ReminderOpened onOpen) async {}

  @override
  Future<RemindersStatus> getStatus() async {
    if (!_isSupported) return RemindersStatus.unsupported;
    if (web.Notification.permission == _permissionDenied) {
      return RemindersStatus.blocked;
    }
    if (await _findSubscription() != null) return RemindersStatus.enabled;

    final publicKey = await _apiClient.getPublicKey();
    return publicKey == null
        ? RemindersStatus.unsupported
        : RemindersStatus.disabled;
  }

  @override
  Future<RemindersStatus> enable() async {
    final permission = await web.Notification.requestPermission().toDart;
    if (permission.toDart == _permissionDenied) return RemindersStatus.blocked;
    if (permission.toDart != _permissionGranted) {
      return RemindersStatus.disabled;
    }

    final publicKey = await _apiClient.getPublicKey();
    if (publicKey == null) return RemindersStatus.unsupported;

    final subscription = await _subscribe(publicKey);
    await _apiClient.addSubscription(_toJson(subscription));
    return RemindersStatus.enabled;
  }

  @override
  Future<void> disable() async {
    if (!_isSupported) return;

    final subscription = await _findSubscription();
    if (subscription == null) return;

    /* First in the browser: it then receives nothing more, even if the server cannot be reached */
    final endpoint = subscription.endpoint;
    await subscription.unsubscribe().toDart;
    await _deleteFromServer(endpoint);
  }

  /// Nothing to plan: the server sends the reminders on the right day.
  @override
  Future<void> plan(List<Reminder> reminders) async {}

  /// Not blocking: the server also forgets a browser that refuses its notifications.
  Future<void> _deleteFromServer(String endpoint) async {
    try {
      await _apiClient.deleteSubscription(endpoint);
    } catch (error) {
      debugPrint('Push subscription not deleted from the server: $error');
    }
  }

  /// The subscription of this browser, or null if the reminders are not enabled on it.
  Future<web.PushSubscription?> _findSubscription() async {
    final registration = await web.window.navigator.serviceWorker
        .getRegistration(_workerScope)
        .toDart;
    if (registration == null) return null;

    return registration.pushManager.getSubscription().toDart;
  }

  Future<web.PushSubscription> _subscribe(String publicKey) async {
    final registration = await web.window.navigator.serviceWorker
        .register(_workerUrl.toJS, web.RegistrationOptions(scope: _workerScope))
        .toDart;
    await _waitUntilActive(registration);

    /* A former subscription may use another key, which the browser refuses to replace */
    final formerSubscription = await registration.pushManager
        .getSubscription()
        .toDart;
    if (formerSubscription != null) {
      await formerSubscription.unsubscribe().toDart;
    }

    return registration.pushManager
        .subscribe(
          web.PushSubscriptionOptionsInit(
            userVisibleOnly: true,
            applicationServerKey: base64Url
                .decode(base64Url.normalize(publicKey))
                .toJS,
          ),
        )
        .toDart;
  }

  /// A browser only accepts a subscription once its worker is active.
  Future<void> _waitUntilActive(
    web.ServiceWorkerRegistration registration,
  ) async {
    final stopwatch = Stopwatch()..start();
    while (registration.active == null &&
        stopwatch.elapsed < _activationTimeout) {
      await Future<void>.delayed(_activationCheckInterval);
    }
  }

  /// The subscription in the format of the API, which is the one of the browsers.
  Map<String, dynamic> _toJson(web.PushSubscription subscription) {
    final json = subscription.toJSON();
    final keys = json.keys.dartify() as Map<Object?, Object?>;

    return {
      'endpoint': json.endpoint,
      'keys': {'p256dh': keys['p256dh'], 'auth': keys['auth']},
    };
  }
}
