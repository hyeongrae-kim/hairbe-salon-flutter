import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/common/fake_result_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_camera_dialog_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_result_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_screen.dart';
import 'package:hbsalon/presentation/home/home_screen.dart';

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
        path: StyleSelectScreen.routeName,
        builder: (context, state) => const StyleSelectScreen(),
      ),
      GoRoute(
        path: EditorModelSelectScreen.routeName,
        builder: (context, state) => const EditorModelSelectScreen(),
      ),
      GoRoute(
        path: CameraScreen.routeName,
        builder: (context, state) => const CameraScreen(),
      ),
      GoRoute(
        path: EditorCameraDialogScreen.routeName,
        builder: (context, state) => const EditorCameraDialogScreen(),
      ),
      GoRoute(
        path: EditorScreen.routeName,
        builder: (context, state) => const EditorScreen(),
      ),
      GoRoute(
        path: FakeCameraScreen.routeName,
        builder: (context, state) => const FakeCameraScreen(),
      ),
      GoRoute(
        path: FakeResultScreen.routeName,
        builder: (context, state) => const FakeResultScreen(),
      ),
      GoRoute(
        path: FakeResultScreenTwo.routeName,
        builder: (context, state) => const FakeResultScreenTwo(),
      ),
      GoRoute(
        path: FakeResultScreenThree.routeName,
        builder: (context, state) => const FakeResultScreenThree(),
      ),
      GoRoute(
        path: EditorResultScreen.routeName,
        builder: (context, state) => const EditorResultScreen(),
      ),
    ],
  );
});
