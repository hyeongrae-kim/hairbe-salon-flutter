import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/gender_state_provider.dart';
import 'package:hbsalon/presentation/home/home_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/guide_screen.dart';
import 'package:hbsalon/presentation/onboarding/select_style_screen.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  void _setPortraitMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  void initState() {
    super.initState();
    _setPortraitMode();
    WakelockPlus.enable();
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImg = '';
    String title = ' ';
    String subTitle = ' ';
    final homeState = ref.watch(homeStateProvider);

    switch (homeState) {
      case AsyncData(:final value):
        backgroundImg = value.backgroundImageUrl;
        title = value.title;
        subTitle = value.subTitle;
      case AsyncError():
        return const ErrorScreen();
      case _:
        return Scaffold(
          appBar: null,
          backgroundColor: HbColor.primaryColor,
          body: const Center(child: CircularProgressIndicator(color: Colors.white)),
        );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: null,
      body: Column(
        children: [
          _backgroundImage(backgroundImg),
          Expanded(child: _salonTitle(subTitle, title)),
        ],
      ),
    );
  }

  Widget _backgroundImage(String backgroundImageUrl) {
    final screenH = MediaQuery.sizeOf(context).height;

    if (backgroundImageUrl.isEmpty) {
      return Container(height: screenH / 2, color: const Color(0xFFC2BEB6));
    } else {
      return Stack(
        children: [
          CachedNetworkImage(imageUrl: backgroundImageUrl, width: double.infinity, height: screenH / 2, fit: BoxFit.cover),
          Positioned.fill(
              child: Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [
            Colors.white,
            Colors.white.withOpacity(0.3),
            Colors.black.withOpacity(0.2),
            Colors.transparent,
          ])))),
        ],
      );
    }
  }

  Widget _salonTitle(String subTitle, String title) {
    final screenW = MediaQuery.sizeOf(context).width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(subTitle, style: HbTypos.subTitle, textAlign: TextAlign.center),
        Text(title, style: HbTypos.title),
        Column(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                child: HbResponsiveButton(
                  onTap: () {
                    ref.read(genderStateProvider.notifier).update((state) => Gender.woman);
                    context.push(GuideScreen.routeName);
                  },
                  btnText: '여자 헤어상담 하러가기',
                  color: Colors.black,
                  borderRadius: HbRound.borderRadiusL,
                  btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                  btnSize: HbSize.btnS.size,
                )),
            const SizedBox(height: 10.0),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                child: HbResponsiveButton(
                  onTap: () {
                    ref.read(genderStateProvider.notifier).update((state) => Gender.man);
                    context.push(GuideScreen.routeName);
                  },
                  btnText: '남자 헤어상담 하러가기',
                  color: HbColor.midGrey,
                  borderRadius: HbRound.borderRadiusL,
                  btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.black),
                  btnSize: HbSize.btnS.size,
                )),
          ],
        ),
      ],
    );
  }
}
