import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_view_model.dart';
import 'package:hbsalon/presentation/home/component/custom_switch.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void> autoRecord() async {
    print('autoRecord');
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImg = '';
    String designerButtonImg = '';
    String title = ' ';
    String subTitle = ' ';
    final homeState = ref.watch(homeStateProvider);

    switch (homeState) {
      case AsyncData(:final value):
        backgroundImg = value.backgroundImageUrl;
        designerButtonImg = value.designerButtonImageUrl;
        title = value.enTitle;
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

    autoRecord();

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
                const Divider(thickness: 1, color: Colors.black),
                _title(title, subTitle),
                _body(designerButtonImg),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _backgroundImage(String backgroundImageUrl) {
    final screenH = MediaQuery.sizeOf(context).height;

    if (backgroundImageUrl.isEmpty) {
      return Container(height: screenH / 2, color: const Color(0xFFC2BEB6));
    } else {
      return Image.network(backgroundImageUrl, width: double.infinity, height: screenH / 2, fit: BoxFit.cover);
    }
  }

  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Icon(Icons.settings),
        Image.asset('asset/images/editor/home_header_hairbe_1x.webp', height: 41.0, fit: BoxFit.fitHeight),
        const CustomSwitch(),
      ],
    );
  }

  Widget _title(String title, String subTitle) {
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
            const SizedBox(height: 10.0),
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

  Widget _body(String designerButtonImg) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
              child: GestureDetector(
                  onTap: () {
                    final state = ref.read(styleSelectViewModelProvider);
                    if(state.hasValue) {
                      ref.read(styleSelectViewModelProvider.notifier).fetchData();
                    }
                    context.push(StyleSelectScreen.routeName);
                  },
                  child: Stack(
                    children: [
                      Container(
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
            child: GestureDetector(
              onTap: () {
                context.push(EditorModelSelectScreen.routeName);
              },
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
                        child: Image.network(
                          designerButtonImg,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
