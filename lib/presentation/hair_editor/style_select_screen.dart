import 'dart:math';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/model/style_photo_model.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_state.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_view_model.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/home/wait_provider.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

final assetPhotosProvider = StateProvider<List<Point>>((ref) => []);

class StyleSelectScreen extends ConsumerStatefulWidget {
  static String get routeName => '/style_select_screen';

  const StyleSelectScreen({super.key});

  @override
  ConsumerState<StyleSelectScreen> createState() => _StyleSelectScreenState();
}

class _StyleSelectScreenState extends ConsumerState<StyleSelectScreen> {
  bool tapButton = false;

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

  Future<void> recordTimer() async {
    final wait = ref.read(waitProvider);
    if(wait){
      await Future.delayed(const Duration(seconds: 10));
      ref.read(waitProvider.notifier).update((state) => false);
      if(mounted) context.pop(0);
    } else{
      await Future.delayed(const Duration(milliseconds: 3500));
      List<Point> toSelect = ref.read(assetPhotosProvider);
      ref.read(styleSelectViewModelProvider.notifier).selectStyle(toSelect[0].x.toInt(), toSelect[0].y.toInt());
      await Future.delayed(const Duration(seconds: 1));
      _showFakeDialog();
      await Future.delayed(const Duration(seconds: 3));
      if(mounted) context.pop();
      await Future.delayed(const Duration(seconds: 1));
      ref.read(styleSelectViewModelProvider.notifier).selectStyle(toSelect[1].x.toInt(), toSelect[1].y.toInt());
      await Future.delayed(const Duration(seconds: 1));
      ref.read(styleSelectViewModelProvider.notifier).selectStyle(toSelect[2].x.toInt(), toSelect[2].y.toInt());
      await Future.delayed(const Duration(seconds: 2));
      if(mounted) context.push(FakeCameraScreen.routeName);
    }
  }

  @override
  void initState() {
    super.initState();
    recordTimer();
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
                                    onTap: () => ref.read(styleSelectViewModelProvider.notifier).selectStyle(
                                        state.requireValue.selectedList[index].x.toInt(), state.requireValue.selectedList[index].y.toInt()),
                                    child: Stack(children: [
                                      /// record 전용
                                      Image.asset(
                                        selectedPhotoList[index].imgUrl,
                                        width: thumbnailSize,
                                        height: thumbnailSize,
                                        fit: BoxFit.cover,
                                      ),
                                      // Image.network(
                                      //   selectedPhotoList[index].imgUrl,
                                      //   width: thumbnailSize,
                                      //   height: thumbnailSize,
                                      //   fit: BoxFit.cover,
                                      // ),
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
              if (tapButton)
                Positioned.fill(
                    child: ClipRRect(
                        child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 10,
                    sigmaY: 10,
                  ),
                  child: Container(color: Colors.transparent),
                )))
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

    final homeState = ref.watch(homeStateProvider);
    final String koTitle = homeState is AsyncData ? homeState.requireValue.koTitle : ' ';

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
            Text(koTitle, style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.w700)),
            const Text('Step 1/2', style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.w500), textAlign: TextAlign.right),
          ],
        ),
      ),
    );
  }

  Widget _tabBar() {
    List<String> tmpTabs = ['인기 스타일', '컷', '펌', '염색', '앞머리', '기장', '디자이너'];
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
                if(photos[index].imgUrl.contains('asset/images/editor')){
                  final li = ref.read(assetPhotosProvider);
                  if(!li.contains(Point(row, index))){
                    if(photos[index].styleName == '레이어드컷'){
                      li.insert(0, Point(row, index));
                    } else{
                      li.add(Point(row, index));
                    }
                    ref.read(assetPhotosProvider.notifier).update((state) => li);
                  }
                }
                return GestureDetector(
                    onTap: () => ref.read(styleSelectViewModelProvider.notifier).selectStyle(row, index),
                    child: Stack(children: [
                      SizedBox(
                        width: photoW,
                        height: photoW,
                        child: ClipRRect(
                          borderRadius: HbRounds.borderRadiusM,
                          child: photos[index].imgUrl.contains('asset/images/editor')
                              ? Image.asset(photos[index].imgUrl, fit: BoxFit.cover)
                              : CachedNetworkImage(imageUrl: photos[index].imgUrl, fit: BoxFit.cover,),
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
                              onTap: () => _showFakeDialog(),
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

  Future<void> _showFakeDialog() {
    setState(() {
      tapButton = true;
    });
    return showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: HbRounds.borderRadiusL),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 7.0,
                    spreadRadius: 0.5,
                    offset: const Offset(3.0, 6.0),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: HbRounds.borderRadiusL,
                child: Image.asset(
                  'asset/images/editor/fake_dialog.webp',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        }).then((value) {
          setState(() {
            tapButton = false;
          });
    });
  }
}
