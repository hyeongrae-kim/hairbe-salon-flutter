import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/onboarding/loading_screen.dart';

class FakeCameraScreen extends StatefulWidget {
  static String get routeName => '/fake_camera';
  const FakeCameraScreen({super.key});

  @override
  State<FakeCameraScreen> createState() => _FakeCameraScreenState();
}

class _FakeCameraScreenState extends State<FakeCameraScreen> {
  final List<String> assetImgPath = [
    'asset/images/editor/fake_camera_first.webp',
    'asset/images/editor/fake_camera_second.webp',
    'asset/images/editor/fake_camera_third.webp',
  ];
  int imgIndex = 0;

  @override
  void initState() {
    super.initState();
    recordScreen();
  }

  Future<void> recordScreen() async{
    await Future.delayed(const Duration(seconds: 1));
    setState(() => imgIndex += 1);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => imgIndex += 1);
    await Future.delayed(const Duration(seconds: 1));
    _setPortraitMode();
    if(mounted) context.push(LoadingScreen.routeName);
  }

  void _setPortraitMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      // DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Image.asset(
          width: double.infinity,
          height: double.infinity,
          assetImgPath[imgIndex],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
