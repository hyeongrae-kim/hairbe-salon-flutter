import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/core/router/route_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state_provider.dart';
import 'package:hbsalon/presentation/consultation/view/home_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/loading_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/view/loading_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/select_style_screen.dart';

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
    final currentRoutePath = _goRouter.routerDelegate.currentConfiguration.matches.last.matchedLocation;

    if(message.notification != null){
      /// 홈 진입 전
      if(currentRoutePath == SelectStyleScreen.routeName){
        _ref.read(loadingStateProvider.notifier).update((state) => true);
        return;
      } else if(currentRoutePath == LoadingScreen.routeName){
        _ref.read(loadingStateProvider.notifier).update((state) => true);
        bool hasPreviousCustomer = _ref.read(homeStateProvider('consulting')).hasValue;
        if(hasPreviousCustomer){
          _ref.read(homeStateProvider('consulting').notifier).updateWhenRefresh('consulting');
          _goRouter.push('/home_screen/consulting');
        } else{
          _goRouter.push('/home_screen/consulting');
        }
        return;
      }

      /// 홈 진입 후
      if(currentRoutePath.contains('/home_screen') && _ref.read(homeStateProvider('consulting')).hasValue){
        _ref.read(homeStateProvider('consulting').notifier).updateWhenFcmArrive();
      }
      if(_ref.read(recommendationStyleStateProvider).hasValue){
        _ref.read(recommendationStyleStateProvider.notifier).updateWhenFcmArrive();
      }
      if(currentRoutePath.contains('/style_detail')){
        final regex = RegExp(r'/style_detail/(\d+)/');
        final match = regex.firstMatch(currentRoutePath);
        final int? styleId = match != null ? int.tryParse(match.group(1)!) : null;
        if(styleId!=null && _ref.read(styleDetailStateProvider(styleId)).hasValue){
          _ref.read(styleDetailStateProvider(styleId).notifier).updatePateWhenFcmArrive(styleId);
        }
      }
    }
  }
}