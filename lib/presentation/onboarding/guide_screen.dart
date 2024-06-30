import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/camera_screen.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/onboarding/photo_guide_dialog.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class GuideScreen extends StatefulWidget {
  static String get routeName => '/guide_screen';

  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {

  void _setEnableRotate() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  void _setPortraitMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  Future<void> _recordScreen() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft]);
    await Future.delayed(const Duration(milliseconds: 1500));
    if(mounted) context.push(FakeCameraScreen.routeName);
  }

  @override
  void initState() {
    super.initState();
    // _setEnableRotate();
    _recordScreen();
  }

  @override
  void dispose() {
    _setPortraitMode();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double screenH = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.black,
      body: OrientationBuilder(builder: (context, orientation) {
        if (orientation == Orientation.portrait) {
          return _rotateGuideScreen(false);
        } else {
          return _rotateGuideScreen(true);
        }
      }),
    );
  }

  Widget _rotateGuideScreen(bool landscape) {
    final double screenH = MediaQuery.sizeOf(context).height;
    final double screenW = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Positioned(
            top: 20,
            left: 24,
            child: GestureDetector(
              onTap: () => context.pop(),
              child: const Icon(Icons.close, color: Colors.white, size: 30.0),
            )),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.screen_rotation_rounded,
                size: 69.0,
                color: Colors.white,
              ),
              const SizedBox(height: 40.0),
              const Text(
                '화면을 돌려주세요',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15.0),
              Text(
                '카메라 촬영을 위해\n가로모드로 진행해야 합니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                  color: HbColor.midGrey,
                ),
              ),
              const SizedBox(height: 60.0),
            ],
          ),
        ),
        Positioned(
          bottom: 20.0,
          right: 24.0,
          left: 24.0,
          child: HbResponsiveButton(
            onTap: () {
              if (landscape) context.push(PhotoGuideDialog.routeName);
            },
            borderRadius: HbRound.borderRadiusL,
            color: landscape ? HbColor.primaryColor : HbColor.unableBtnDark,
            btnText: '다음',
            btnTextStyle: TextStyle(
              fontSize: 15.0,
              color: landscape ? Colors.white : Colors.black,
              fontWeight: FontWeight.w400,
            ),
            btnSize: 15.0,
          ),
        ),
      ],
    );
  }
}
