import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/home/home_screen.dart';
import 'package:hbsalon/presentation/magazine/hippie_screen.dart';
import 'package:hbsalon/presentation/magazine/magazine_screen.dart';
import 'package:hbsalon/presentation/magazine/recommended_style_screen.dart';
import 'package:hbsalon/presentation/magazine/style_detail_screen.dart';
import 'package:hbsalon/presentation/onboarding/guide_screen.dart';
import 'package:hbsalon/presentation/onboarding/loading_screen.dart';
import 'package:hbsalon/presentation/onboarding/photo_guide_dialog.dart';
import 'package:hbsalon/presentation/onboarding/select_style_screen.dart';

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
          return HomeScreen.routeName;
        } else{
          return ErrorScreen.routeName;
        }
      } else {
        return null;
      }
    },
    routes: [
      GoRoute(
        path: HomeScreen.routeName,
        builder: (context, state) => const HomeScreen(),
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
        path: MagazineScreen.routeName,
        builder: (context, state) => const MagazineScreen(),
      ),
      GoRoute(
        path: RecommendedStyleScreen.routeName,
        builder: (context, state) => const RecommendedStyleScreen(),
      ),
      GoRoute(
        path: StyleDetailScreen.routeName,
        builder: (context, state) => const StyleDetailScreen(),
      ),
      GoRoute(
        path: LoadingScreen.routeName,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: PhotoGuideDialog.routeName,
        builder: (context, state) => const PhotoGuideDialog(),
      ),
      GoRoute(
        path: FakeCameraScreen.routeName,
        builder: (context, state) => const FakeCameraScreen(),
      ),
      GoRoute(
        path: HippieScreen.routeName,
        builder: (context, state) => HippieScreen(),
      ),
    ],
  );
});
