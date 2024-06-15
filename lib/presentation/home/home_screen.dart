import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_view_model.dart';
import 'package:hbsalon/presentation/home/component/custom_switch.dart';
import 'package:hbsalon/presentation/home/component/grid_btn_painter.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

final firstSlateProvider = StateProvider<bool>((ref) => false);

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Timer? _timer;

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
    _startTimer();
  }

  void _startTimer() {
    // // 현재 시간의 초를 기준으로 다음 정각(분)이 되기까지의 시간을 계산
    // final now = DateTime.now();
    // final nextMinute = DateTime(now.year, now.month, now.day, now.hour, now.minute + 1);
    // final initialDelay = nextMinute.difference(now).inSeconds;
    //
    // // 초기 딜레이 후에 1분 간격으로 타이머를 설정
    // Future.delayed(Duration(seconds: initialDelay), () {
    //   _performAction();
    //   // _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
    //   //   _performAction();
    //   // });
    // });

    /// 이것만 주석해제
    _performAction();
  }

  void _performAction() async {
    print('perform action');
    await Future.delayed(const Duration(seconds: 6));
    if (mounted) {
      final a = await context.push(StyleSelectScreen.routeName);
      ref.read(firstSlateProvider.notifier).update((state) => true);
      await Future.delayed(const Duration(seconds: 1));
      ref.read(firstSlateProvider.notifier).update((state) => false);
      await Future.delayed(const Duration(milliseconds: 3500));
      if(mounted) {
        await context.push(StyleSelectScreen.routeName);
        _performAction();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImg = '';
    String designerButtonImg = '';
    String enTitle = ' ';
    String koTitle = ' ';
    String subTitle = ' ';
    final homeState = ref.watch(homeStateProvider);
    final slate = ref.watch(firstSlateProvider);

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
      body: Stack(
        children: [
          _backgroundImage(backgroundImg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              children: [
                _header(),
                const Divider(thickness: 1, color: Colors.white),
                _title(enTitle, subTitle),
                _body(designerButtonImg, koTitle),
              ],
            ),
          ),
          if(slate) Positioned.fill(child: Container(color: Colors.black)),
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
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.5))),
        ],
      );
    }
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon(Icons.settings),
          Image.asset('asset/images/editor/home_header_hairbe_1x.webp', height: 39.0, fit: BoxFit.fitHeight),
          const CustomSwitch(),
        ],
      ),
    );
  }

  Widget _title(String title, String subTitle) {
    final double screenW = MediaQuery.sizeOf(context).width;
    const double horizonPad = 24;
    final double textWidth = CalculateWidgetSizeUtil.calOneLineTextWidth(text: title, style: HbTypos.homeOneLineTitle);

    if (textWidth > screenW - horizonPad * 2 && title.contains(' ')) {
      title = replaceFirstSpaceWithNewline(title);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subTitle,
              style: HbTypos.homeSubTitle,
              textAlign: TextAlign.left,
            ),
            SizedBox(height: title.contains('\n') ? 10.0 : 30.0),
            Text(
              title,
              style: title.contains('\n') ? HbTypos.homeTwoLineTitle : HbTypos.homeOneLineTitle,
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(String designerButtonImg, String koTitle) {
    final screenW = MediaQuery.sizeOf(context).width;
    final buttonW = (screenW - 48 - 20) / 2;
    double rightBtnTitleSize = 25.0;
    final double rightBtnW = CalculateWidgetSizeUtil.calOneLineTextWidth(text: koTitle, style: HbTypos.homeSmallBtnTitle);
    if (rightBtnW > 340) {
      rightBtnTitleSize = 20.0;
    }
    return Expanded(
      child: Column(
        children: [
          Expanded(
              flex: 6,
              child: GestureDetector(
                  onTap: () {
                    final state = ref.read(styleSelectViewModelProvider);
                    if (state.hasValue) {
                      ref.read(styleSelectViewModelProvider.notifier).reload();
                    }
                    context.push(StyleSelectScreen.routeName);
                  },
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: HbRounds.borderRadiusXl,
                            boxShadow: [
                              BoxShadow(
                                color: HbColor.deepDarkGrey.withOpacity(0.5),
                                blurRadius: 6.0,
                                spreadRadius: 0.0,
                                offset: const Offset(1.5, 5),
                              ),
                            ],
                          ),
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: HbRounds.borderRadiusXl,
                            child: Image.asset(
                              'asset/images/editor/editor_button1.webp',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: HbRounds.borderRadiusXl,
                                  gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [
                                    Colors.black.withOpacity(0.3),
                                    Colors.transparent,
                                  ])))),
                      Positioned(
                          bottom: 0,
                          left: 0,
                          child: Padding(
                              padding: const EdgeInsets.all(28.0),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('AI 헤어 에디터', style: HbTypos.homeButtonTitle.copyWith(color: Colors.white)),
                                const SizedBox(height: 10.0),
                                Text('AI 헤어 스타일 체험을 통해,\n나에게 어울리는 스타일을 찾아보세요', style: HbTypos.homeButtonSubTitle.copyWith(color: Colors.white)),
                              ]))),
                    ],
                  ))),
          const SizedBox(height: 20.0),
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: HbRounds.borderRadiusXl,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFBE8E8D), Color(0xFFC79997)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: HbColor.deepDarkGrey.withOpacity(0.5),
                          blurRadius: 6.0,
                          spreadRadius: 0.0,
                          offset: const Offset(1.5, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(child: CustomPaint(painter: GridBtnPainter(borderRadius: 24))),
                        Positioned.fill(
                            bottom: 0,
                            child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                  Expanded(
                                      child: Image.asset(
                                    'asset/images/editor/home_btn_resource1.webp',
                                    fit: BoxFit.cover,
                                  )),
                                  Expanded(
                                      child: Image.asset(
                                    'asset/images/editor/home_btn_resource2.webp',
                                    fit: BoxFit.cover,
                                  ))
                                ]))),
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Container(
                                width: 250.0,
                                height: 120.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(topLeft: HbRounds.radiusXl),
                                  color: HbColor.deepDarkGrey.withOpacity(0.3),
                                ))),
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('AI 헤어 컨설팅', style: HbTypos.homeSmallBtnTitle.copyWith(color: Colors.white)),
                                  const SizedBox(height: 5.0),
                                  Text(
                                    '전문가 수준의 AI 헤어 컨설턴트에게\n인생 스타일을 추천받아보세요.',
                                    style: HbTypos.homeSmallBtnSubTitle.copyWith(color: Colors.white),
                                  ),
                                ]))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20.0),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: HbRounds.borderRadiusXl,
                            boxShadow: [
                              BoxShadow(
                                color: HbColor.deepDarkGrey.withOpacity(0.5),
                                blurRadius: 6.0,
                                spreadRadius: 0.0,
                                offset: const Offset(1.5, 5),
                              ),
                            ],
                          ),
                          width: double.infinity,
                          child: designerButtonImg.isEmpty
                              ? null
                              : ClipRRect(
                                  borderRadius: HbRounds.borderRadiusXl,
                                  child: CachedNetworkImage(
                                    imageUrl: designerButtonImg,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                      ),
                      Positioned.fill(
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: HbRounds.borderRadiusXl,
                                  gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [
                                    Colors.black.withOpacity(0.3),
                                    Colors.transparent,
                                  ])))),
                      Positioned(
                          bottom: 0,
                          right: 0,
                          child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                SizedBox(
                                  width: buttonW - 40,
                                  child: Text(
                                    koTitle,
                                    style: HbTypos.homeSmallBtnTitle.copyWith(color: Colors.white, fontSize: rightBtnTitleSize),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    maxLines: 2,
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                                const SizedBox(height: 5.0),
                                Text(
                                  '$koTitle의\n디자이너들을 소개합니다.',
                                  textAlign: TextAlign.right,
                                  style: HbTypos.homeSmallBtnSubTitle.copyWith(color: Colors.white),
                                ),
                              ]))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
