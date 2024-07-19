import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/initialize/device_state.dart';
import 'package:hbsalon/initialize/initialize_device.dart';
import 'package:hbsalon/presentation/common/test_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/designer_change_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/landing_screen.dart';
import 'package:hbsalon/presentation/consultation/view/home_screen.dart';
import 'package:hbsalon/presentation/consultation/view/recommended_style_screen.dart';
import 'package:hbsalon/presentation/consultation/view/style_detail_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/guide_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/loading_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/master_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/photo_guide_dialog.dart';
import 'package:hbsalon/presentation/onboarding/view/register_device_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/select_style_screen.dart';

import '../../initialize/app_startup_provider.dart';
import '../../presentation/common/camera_screen.dart';
import '../../presentation/splash_screen.dart';

final routeProvider = Provider<GoRouter>((ref) {
  final appStartupState = ref.watch(appStartupProvider);
  return GoRouter(
    initialLocation: SplashScreen.routeName,
    redirect: (context, state) {
      if(state.fullPath.toString() == SplashScreen.routeName){
        if(appStartupState.isLoading){
          return null;
        } else if(appStartupState.hasValue){
          final deviceState = ref.read(initializeDeviceProvider).requireValue;
          switch(deviceState){
            case InitDevice():
              return RegisterDeviceScreen.routeName;
            case ExistDevice():
              return LandingScreen.routeName;
          }
        } else{
          return ErrorScreen.routeName;
        }
      } else {
        return null;
      }
    },
    routes: [
      GoRoute(
        path: LandingScreen.routeName,
        builder: (context, state) => const LandingScreen(),
      ),
      GoRoute(
        path: ErrorScreen.routeName,
        builder: (context, state) => const ErrorScreen(),
      ),
      GoRoute(
        path: SplashScreen.routeName,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: CameraScreen.routeName,
        builder: (context, state) => const CameraScreen(),
      ),
      GoRoute(
        path: SelectStyleScreen.routeName,
        builder: (context, state) => const SelectStyleScreen(),
      ),
      GoRoute(
        path: GuideScreen.routeName,
        builder: (context, state) => const GuideScreen(),
      ),
      GoRoute(
        path: HomeScreen.routeName,
        builder: (context, state) {
          final type = state.pathParameters['type']!;
          return HomeScreen(type: type);
        },
      ),
      GoRoute(
        path: RecommendedStyleScreen.routeName,
        builder: (context, state) => const RecommendedStyleScreen(),
      ),
      GoRoute(
        path: StyleDetailScreen.routeName,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final styleName = state.pathParameters['styleName']!;
          return StyleDetailScreen(styleId: int.parse(id), styleName: styleName);
        },
      ),
      GoRoute(
        path: LoadingScreen.routeName,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: TestScreen.routeName,
        builder: (context, state) => const TestScreen(),
      ),
      GoRoute(
        path: PhotoGuideDialog.routeName,
        builder: (context, state) => const PhotoGuideDialog(),
      ),
      GoRoute(
        path: MasterScreen.routeName,
        builder: (context, state) => const MasterScreen(),
      ),
      GoRoute(
        path: DesignerChangeScreen.routeName,
        builder: (context, state) => const DesignerChangeScreen(),
      ),
      GoRoute(
        path: RegisterDeviceScreen.routeName,
        builder: (context, state) => const RegisterDeviceScreen(),
      ),
    ],
  );
});
