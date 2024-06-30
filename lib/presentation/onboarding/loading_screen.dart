import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/magazine/magazine_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingScreen extends StatefulWidget {
  static String get routeName => '/loading';

  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  bool _isReady = false;
  final List<String> hotStyle = [
    'asset/images/editor/layered_button1.webp',
    'asset/images/editor/layered_button2.webp',
    'asset/images/editor/hush_button1.webp',
    'asset/images/editor/hush_button2.webp',
    'asset/images/editor/hippie_button1.webp',
    'asset/images/editor/hippie_button2.webp',
    'asset/images/editor/bob_button1.webp',
    'asset/images/editor/bob_button2.webp',
    'asset/images/editor/tessle_button1.webp',
    'asset/images/editor/tessle_button2.webp',
    'asset/images/editor/slick_button1.webp',
    'asset/images/editor/slick_button2.webp',
    'asset/images/editor/hime_button1.webp',
    'asset/images/editor/hime_button2.webp',
    'asset/images/editor/layered_perm_button1.webp',
    'asset/images/editor/layered_perm_button2.webp',
    'asset/images/editor/hush_perm_button1.webp',
    'asset/images/editor/hush_perm_button2.webp',
    'asset/images/editor/build_perm_button1.webp',
    'asset/images/editor/build_perm_button2.webp',
    'asset/images/editor/jelly_perm_button1.jpg',
    'asset/images/editor/jelly_perm_button2.jpg',
    'asset/images/editor/slick_perm_button1.webp',
    'asset/images/editor/slick_perm_button2.webp',
    'asset/images/editor/full_button1.webp',
    'asset/images/editor/full_button2.webp',
    'asset/images/editor/soft_button1.webp',
    'asset/images/editor/soft_button2.webp',
    'asset/images/editor/side_button1.webp',
    'asset/images/editor/side_button2.webp',
    'asset/images/editor/long_button1.webp',
    'asset/images/editor/long_button2.webp',
    'asset/images/editor/medium_button1.webp',
    'asset/images/editor/medium_button2.webp',
    'asset/images/editor/short_button1.webp',
    'asset/images/editor/short_button2.webp',
  ];

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isReady = true;
    });
    await Future.delayed(const Duration(milliseconds: 2000));
    await _preCache();
    if(mounted) context.push(MagazineScreen.routeName);
  }

  Future<void> _preCache() async {
    for(final String asset in hotStyle){
      await precacheImage(AssetImage(asset), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if(!_isReady){
      return PopScope(canPop: false, child: Scaffold(backgroundColor: Colors.black, body: Container()));
    }
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LoadingAnimationWidget.fourRotatingDots(color: Colors.white, size: 80.0),
              const SizedBox(height: 30.0),
              const Text(
                '조금만 기다려 주세요',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 5.0),
              Text(
                '앱을 종료하거나 다른 앱으로 전환하지 마세요',
                style: TextStyle(
                  color: HbColor.deepDarkGrey,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
