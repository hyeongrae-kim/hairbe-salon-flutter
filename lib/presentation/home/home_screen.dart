import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/onboarding/select_style_screen.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String replaceFirstSpaceWithNewline(String input) {
    int index = input.indexOf(' ');
    if (index == -1) {
      // 공백이 없으면 원래 문자열 반환
      return input;
    }
    return '${input.substring(0, index)}\n${input.substring(index + 1)}';
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImg = '';
    String designerButtonImg = '';
    String enTitle = ' ';
    String koTitle = ' ';
    String subTitle = ' ';
    final homeState = ref.watch(homeStateProvider);

    switch (homeState) {
      case AsyncData(:final value):
        backgroundImg = value.backgroundImageUrl;
        designerButtonImg = value.designerButtonImageUrl;
        enTitle = value.enTitle;
        koTitle = value.koTitle;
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
          Expanded(child: _salonTitle(subTitle, enTitle)),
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
          // Positioned.fill(child: Container(color: Colors.black.withOpacity(0.5))),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.white,
                    Colors.white.withOpacity(0.3),
                    Colors.black.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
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
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenW / 4),
          child: HbResponsiveButton(
            onTap: () {
              context.push(SelectStyleScreen.routeName);
            },
            btnText: '헤어상담 하러가기',
            color: Colors.black,
            borderRadius: HbRounds.borderRadiusL,
            btnTextStyle: const TextStyle(
              fontSize: 17.0,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            btnSize: 15.0,
          ),
        ),
      ],
    );
  }
}
