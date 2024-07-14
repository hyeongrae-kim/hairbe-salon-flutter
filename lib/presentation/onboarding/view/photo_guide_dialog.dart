import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/camera_screen.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class PhotoGuideDialog extends ConsumerStatefulWidget {
  static String get routeName => '/photo_guide_dialog';

  const PhotoGuideDialog({super.key});

  @override
  ConsumerState<PhotoGuideDialog> createState() => _PhotoGuideDialogState();
}

class _PhotoGuideDialogState extends ConsumerState<PhotoGuideDialog> {
  final PageController pageController = PageController(initialPage: 0);
  int currentPage = 0;

  void _setLandscapeMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void initState() {
    super.initState();
    _setLandscapeMode();
    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customer = ref.watch(customerViewModelProvider);
    final Gender? gender = customer.gender;
    final File? customerPhoto = customer.customerPhoto;

    if(customerPhoto!=null){
      return const Scaffold(backgroundColor: Colors.black);
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: HbSize.btnS.size),
            child: Text(
              ' ',
              style: HbTypos.btnSmallText,
            ),
          ),
          if (gender == Gender.man) _maleGuidePage(),
          if (gender != Gender.man) _femaleGuidePage(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: HbResponsiveButton(
              onTap: () {
                final last = gender == Gender.man ? 1 : 2;
                if (currentPage != last) {
                  pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                } else {
                  context.push(CameraScreen.routeName);
                }
              },
              color: HbColor.primaryColor,
              btnText: gender == Gender.man
                  ? currentPage != 1
                      ? '다음'
                      : '확인'
                  : currentPage != 2
                      ? '다음'
                      : '확인',
              btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
              borderRadius: HbRound.borderRadiusL,
              btnSize: HbSize.btnS.size,
            ),
          ),
        ],
      ),
    );
  }

  Widget _femaleGuidePage() {
    final screenW = MediaQuery.sizeOf(context).width;
    final screenH = MediaQuery.sizeOf(context).height;

    return Container(
      decoration: BoxDecoration(color: HbColor.skeletonGrey, borderRadius: HbRound.borderRadiusL),
      width: screenW / 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Column(
          children: [
            SizedBox(
              height: screenH / 2,
              child: PageView(
                controller: pageController,
                children: [
                  _guideView(_firstDialogMessage(), 'asset/images/editor/photo_guide_female1.webp'),
                  _guideView(_secondDialogMessage(), 'asset/images/editor/photo_guide_female2.webp'),
                  _guideView(_thirdDialogMessage(), 'asset/images/editor/photo_guide_female3.webp'),
                ],
              ),
            ),
            const SizedBox(height: 15.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _progressCircle(0),
                const SizedBox(width: 30.0),
                _progressCircle(1),
                const SizedBox(width: 30.0),
                _progressCircle(2),
              ],
            ),
            const SizedBox(height: 25.0),
          ],
        ),
      ),
    );
  }

  Widget _maleGuidePage() {
    final screenW = MediaQuery.sizeOf(context).width;
    final screenH = MediaQuery.sizeOf(context).height;

    return Container(
      decoration: BoxDecoration(color: HbColor.skeletonGrey, borderRadius: HbRound.borderRadiusL),
      width: screenW / 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Column(
          children: [
            SizedBox(
              height: screenH / 2,
              child: PageView(
                controller: pageController,
                children: [
                  _guideView(_firstDialogMessage(), 'asset/images/editor/photo_guide_male1.webp'),
                  _guideView(_secondMaleDialogMessage(), 'asset/images/editor/photo_guide_male2.webp'),
                ],
              ),
            ),
            const SizedBox(height: 15.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _progressCircle(0),
                const SizedBox(width: 30.0),
                _progressCircle(1),
              ],
            ),
            const SizedBox(height: 25.0),
          ],
        ),
      ),
    );
  }

  Widget _guideView(Widget dialogMessage, String assetImgPath) {
    return Column(children: [
      const SizedBox(height: 24.0),
      dialogMessage,
      const SizedBox(height: 15.0),
      Expanded(
          child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Image.asset(
                assetImgPath,
                fit: BoxFit.fitWidth,
              )))
    ]);
  }

  Widget _progressCircle(int page) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: currentPage == page ? Colors.black : HbColor.deepDarkGrey,
      ),
      width: 13.0,
      height: 13.0,
    );
  }

  Widget _firstDialogMessage() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black),
        children: [
          TextSpan(text: '마스크', style: TextStyle(color: Colors.red)),
          TextSpan(text: '와 '),
          TextSpan(text: '안경', style: TextStyle(color: Colors.red)),
          TextSpan(text: '을 벗고\n정면을 바라봐주세요.'),
        ],
      ),
    );
  }

  Widget _secondDialogMessage() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black),
        children: [
          TextSpan(text: '뒷머리', style: TextStyle(color: Colors.red)),
          TextSpan(text: '는 '),
          TextSpan(text: '어깨뒤로\n', style: TextStyle(color: Colors.red)),
          TextSpan(text: '넘겨주세요.'),
        ],
      ),
    );
  }

  Widget _secondMaleDialogMessage() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black),
        children: [
          TextSpan(text: '앞머리', style: TextStyle(color: Colors.red)),
          TextSpan(text: '는 '),
          TextSpan(text: '눈썹뒤로\n', style: TextStyle(color: Colors.red)),
          TextSpan(text: '넘겨주세요.'),
        ],
      ),
    );
  }

  Widget _thirdDialogMessage() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black),
        children: [
          TextSpan(text: '앞머리', style: TextStyle(color: Colors.red)),
          TextSpan(text: '는 '),
          TextSpan(text: '흰 선 뒤로\n', style: TextStyle(color: Colors.red)),
          TextSpan(text: '넘겨주세요.'),
        ],
      ),
    );
  }
}
