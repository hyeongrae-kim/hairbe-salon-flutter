import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/model/style_photo_model.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_state.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_view_model.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class StyleSelectScreen extends ConsumerStatefulWidget {
  static String get routeName => '/style_select_screen';

  const StyleSelectScreen({super.key});

  @override
  ConsumerState<StyleSelectScreen> createState() => _StyleSelectScreenState();
}

class _StyleSelectScreenState extends ConsumerState<StyleSelectScreen> {
  double getLongestStrSize(List<String> strList) {
    String maxStr = '';
    for (String str in strList) {
      if (str.length > maxStr.length) maxStr = str;
    }
    double width = CalculateWidgetSizeUtil.calOneLineTextWidth(text: maxStr, style: HbTypos.tabBarSelected);
    return width;
  }

  double getBottomSheetHeight(double thumbnailSize) {
    double topPad = 20;
    double guideHeight = CalculateWidgetSizeUtil.calOneLineTextHeight(
      text: '3장의 사진이 선택됨',
      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 17.0),
    );
    double midPad1 = 15;
    double midPad2 = 15;
    double buttonPad = 26;
    double buttonHeight = CalculateWidgetSizeUtil.calOneLineTextHeight(
      text: '촬영하러 가기',
      style: const TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.w600),
    );
    double bottomPad = 20;

    return topPad + guideHeight + midPad1 + midPad2 + buttonPad + buttonHeight + bottomPad + thumbnailSize;
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double bottomPad = MediaQuery.paddingOf(context).bottom;
    final state = ref.watch(styleSelectViewModelProvider);

    switch (state) {
      case AsyncError():
        return const ErrorScreen();
      case AsyncLoading():
        return Scaffold(
            body: Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Column(children: [
                  _header(),
                  const Expanded(child: Center(child: CircularProgressIndicator(color: Colors.black))),
                ])));
      default:
    }

    final int categoryLength = state.requireValue.photoList.length;
    final int selectedLength = state.requireValue.selectedList.length;

    final double thumbnailSize = screenW / 10;
    final double circleSize = screenW / 35;
    final double iconSize = screenW / 60;

    List<StylePhotoModel> selectedPhotoList = [];
    for (var point in state.requireValue.selectedList) {
      selectedPhotoList.add(state.requireValue.photoList[point.x.toInt()][point.y.toInt()]);
    }

    return DefaultTabController(
      initialIndex: 0,
      length: 7,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header(),
                  _tabBar(),
                  const SizedBox(height: 10.0),
                  // _guideText(),
                  Expanded(child: _tabBarView(categoryLength, state.requireValue)),
                ],
              ),
              AnimatedPositioned(
                bottom: selectedLength == 0 ? -getBottomSheetHeight(thumbnailSize) : bottomPad + 10,
                left: screenW / 4,
                right: screenW / 4,
                curve: Curves.easeIn,
                duration: const Duration(milliseconds: 200),
                child: IntrinsicHeight(
                  child: Container(
                    width: screenW / 2,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: HbRounds.borderRadiusM,
                      boxShadow: [
                        BoxShadow(
                          color: HbColor.deepDarkGrey.withOpacity(0.5),
                          blurRadius: 6.0,
                          spreadRadius: 3.0,
                          offset: const Offset(1.5, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$selectedLength장의 사진이 선택됨',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 17.0,
                            ),
                          ),
                          const SizedBox(height: 15.0),
                          SizedBox(
                            height: thumbnailSize,
                            child: ListView.separated(
                              itemCount: 3,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                if (selectedLength - 1 < index) {
                                  return Container(width: thumbnailSize, height: thumbnailSize, color: HbColor.deepDarkGrey);
                                }
                                return GestureDetector(
                                    onTap: () => ref
                                        .read(styleSelectViewModelProvider.notifier)
                                        .selectStyle(state.requireValue.selectedList[index].x.toInt(), state.requireValue.selectedList[index].y.toInt()),
                                    child: Stack(children: [
                                      Image.network(
                                        selectedPhotoList[index].imgUrl,
                                        width: thumbnailSize,
                                        height: thumbnailSize,
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned(
                                          top: 0,
                                          right: 0,
                                          child: Transform.translate(
                                              offset: Offset(circleSize / 4, -circleSize / 4),
                                              child: Container(
                                                width: circleSize,
                                                height: circleSize,
                                                decoration: BoxDecoration(
                                                  color: HbColor.deepDarkGrey,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(Icons.close, color: Colors.white, size: iconSize),
                                              )))
                                    ]));
                              },
                              separatorBuilder: (context, index) => SizedBox(width: 10.0 + circleSize / 4),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 15.0),
                            child: GestureDetector(
                              onTap: () => context.push(FakeCameraScreen.routeName),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 13.0),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: selectedLength == 3 ? HbColor.primaryColor : HbColor.lightGrey,
                                  borderRadius: HbRounds.borderRadiusM,
                                ),
                                child: Center(
                                  child: Text(
                                    '촬영하러 가기',
                                    style: TextStyle(
                                      fontSize: 17.0,
                                      color: selectedLength == 3 ? Colors.white : HbColor.deepDarkGrey,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    double textWidth = CalculateWidgetSizeUtil.calOneLineTextWidth(
      text: 'Step 1/2',
      style: const TextStyle(fontSize: 17.0, fontWeight: FontWeight.w500),
    );

    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 15.0, bottom: 10.0),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: SizedBox(
                width: textWidth,
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(Icons.arrow_back_ios_new_rounded, size: 24.0, color: Colors.black),
                ),
              ),
            ),
            const Text('프루프 헤어룸', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w700)),
            const Text('Step 1/2', style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.w500), textAlign: TextAlign.right),
          ],
        ),
      ),
    );
  }

  Widget _tabBar() {
    List<String> tmpTabs = ['인기', '컷', '펌', '염색', '앞머리', '기장', '디자이너'];
    double strWidth = (getLongestStrSize(tmpTabs) + 40).ceilToDouble();

    return TabBar(
      tabs: tmpTabs.map((e) => SizedBox(width: strWidth, child: Tab(text: e))).toList(),
      isScrollable: true,
      indicatorColor: Colors.black,
      labelColor: Colors.black,
      labelStyle: const TextStyle(
        fontSize: 17.0,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelColor: Colors.black,
      unselectedLabelStyle: const TextStyle(
        fontSize: 17.0,
        fontWeight: FontWeight.w400,
      ),
      tabAlignment: TabAlignment.center,
    );
  }

  Widget _guideText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        '원하시는 헤어 스타일 3장을 선택해주세요',
        style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
        textAlign: TextAlign.left,
      ),
    );
  }

  Widget _tabBarView(int categoryLength, StyleSelectState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TabBarView(
        children: List.generate(
            7,
            (index) => CustomScrollView(
                  slivers: List.generate(categoryLength, (index) => _stylePhotoList(index, state.photoList[index], state.selectedList)),
                )),
      ),
    );
  }

  Widget _stylePhotoList(int row, List<StylePhotoModel> photos, List<Point> selectedList) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double photoW = screenW / 4.5;

    return SliverToBoxAdapter(
      child: Column(
        children: [
          Row(
            children: [
              Text(
                photos.first.styleName,
                style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 30.0,
                color: HbColor.deepDarkGrey,
              ),
            ],
          ),
          const SizedBox(height: 10.0),
          SizedBox(
            height: photoW,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                    onTap: () => ref.read(styleSelectViewModelProvider.notifier).selectStyle(row, index),
                    child: Stack(children: [
                      SizedBox(
                        width: photoW,
                        height: photoW,
                        child: ClipRRect(
                          borderRadius: HbRounds.borderRadiusM,
                          child: Image.network(photos[index].imgUrl, fit: BoxFit.cover),
                        ),
                      ),
                      if (selectedList.contains(Point(row, index)))
                        Container(
                          width: photoW,
                          height: photoW,
                          decoration: BoxDecoration(
                            border: Border.all(color: HbColor.primaryColor, width: 4.0),
                            borderRadius: HbRounds.borderRadiusM,
                          ),
                        ),
                      Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => ref.read(styleSelectViewModelProvider.notifier).selectStyle(row, index),
                            child: Container(
                              margin: const EdgeInsets.all(10.0),
                              width: photoW / 4.5,
                              height: photoW / 4.5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selectedList.contains(Point(row, index)) ? HbColor.primaryColor : Colors.white.withOpacity(0.7),
                                border:
                                    selectedList.contains(Point(row, index)) ? null : Border.all(color: Colors.black.withOpacity(0.3), width: 2.0),
                              ),
                              child: selectedList.contains(Point(row, index)) ? const Icon(Icons.check, color: Colors.white, size: 20.0) : null,
                            ),
                          )),
                      Positioned(
                          bottom: 0.0,
                          right: 0.0,
                          child: GestureDetector(
                              onTap: () {
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      final double dialogW = screenW / 1.5;
                                      final double iconW = dialogW / 15;
                                      return Dialog(
                                        backgroundColor: Colors.white,
                                        surfaceTintColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: HbRounds.borderRadiusL),
                                        child: IntrinsicHeight(
                                          child: Stack(
                                            children: [
                                              SizedBox(
                                                  height: dialogW,
                                                  width: dialogW,
                                                  child: ClipRRect(
                                                    borderRadius: HbRounds.borderRadiusL,
                                                    child: Image.network(photos[index].imgUrl, fit: BoxFit.cover),
                                                  )),
                                              Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: GestureDetector(
                                                      onTap: () => context.pop(),
                                                      child: Container(
                                                        margin: const EdgeInsets.all(15.0),
                                                        width: iconW,
                                                        height: iconW,
                                                        decoration: BoxDecoration(
                                                          color: Colors.black.withOpacity(0.4),
                                                          shape: BoxShape.circle,
                                                        ),
                                                        child: Icon(Icons.close, color: Colors.white, size: iconW / 1.5),
                                                      ))),
                                              Positioned(
                                                bottom: 0,
                                                left: 0,
                                                right: 0,
                                                child: Container(
                                                  height: dialogW * 0.25,
                                                  decoration: BoxDecoration(
                                                    color: Colors.black.withOpacity(0.7),
                                                    borderRadius: BorderRadius.vertical(bottom: HbRounds.radiusL, top: Radius.zero),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    });
                              },
                              child: Container(
                                  width: photoW / 4.5,
                                  height: photoW / 4.5,
                                  margin: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Padding(
                                      padding: EdgeInsets.all(photoW / 4.5 / 4.0),
                                      child: SvgPicture.asset(
                                        'asset/icons/custom_zoom.svg',
                                        fit: BoxFit.fitWidth,
                                      ))))),
                    ]));
              },
              separatorBuilder: (context, index) => const SizedBox(width: 10.0),
              itemCount: photos.length,
            ),
          ),
          const SizedBox(height: 35.0),
        ],
      ),
    );
  }
}
