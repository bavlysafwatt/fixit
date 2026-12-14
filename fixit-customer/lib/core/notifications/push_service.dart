import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';

import '../api/api_consumer.dart';
import '../api/end_points.dart';
import '../error/exceptions.dart';
import 'push_event.dart';

/// Registers the FCM token and exposes foreground/opened push events.
/// Does nothing (with a log) when Firebase is not configured.
class PushService {
  PushService(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  final StreamController<PushEvent> _foregroundController =
      StreamController<PushEvent>.broadcast();
  final StreamController<PushEvent> _openedController =
      StreamController<PushEvent>.broadcast();

  bool _initialized = false;

  Stream<PushEvent> get foregroundStream => _foregroundController.stream;

  /// Emitted when the user taps a notification (background or terminated).
  Stream<PushEvent> get openedStream => _openedController.stream;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    try {
      final messaging = FirebaseMessaging.instance;

      final settings = await messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        debugPrint('Push notifications denied by the user');
        return;
      }

      // Registers the device and emits the token (and later refreshes).
      await messaging.register();
      messaging.onRegistered.listen(_registerToken);

      FirebaseMessaging.onMessage.listen((message) {
        final event = PushEvent.fromData(message.data);
        if (event != null) {
          _foregroundController.add(event);
        }
      });

      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        final event = PushEvent.fromData(message.data);
        if (event != null) {
          _openedController.add(event);
        }
      });

      // App was terminated and opened by a notification tap.
      final initialMessage = await messaging.getInitialMessage();
      if (initialMessage != null) {
        final event = PushEvent.fromData(initialMessage.data);
        if (event != null) {
          _openedController.add(event);
        }
      }

      _initialized = true;
    } catch (error) {
      debugPrint('Push notifications unavailable: $error');
    }
  }

  Future<void> _registerToken(String token) async {
    try {
      await _apiConsumer.post(EndPoints.fcmToken, body: {'fcmToken': token});
    } on GenericException catch (exception) {
      debugPrint('FCM token registration failed: ${exception.message}');
    }
  }
}
