import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/core/router/route_provider.dart';

final notificationProvider = Provider<NotificationService>((ref) {
  final goRouter = ref.watch(routeProvider);
  return NotificationService._(
    FirebaseMessaging.instance,
    goRouter,
    ref,
  );
});

class NotificationService {
  final FirebaseMessaging _firebaseMessagingInstance;
  final GoRouter _goRouter;
  final Ref _ref;

  NotificationService._(this._firebaseMessagingInstance, this._goRouter, this._ref);

  void initialize() {
    _subscribeForegroundMessage();
  }

  void _subscribeForegroundMessage() {
    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
  }

  Future<void> _onForegroundMessage(RemoteMessage message) async {

  }
}