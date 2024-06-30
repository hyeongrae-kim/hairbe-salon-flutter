import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/camera_screen.dart';
import 'package:hbsalon/presentation/common/fake_camera_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class PhotoGuideDialog extends StatefulWidget {
  static String get routeName => '/photo_guide_dialog';

  const PhotoGuideDialog({super.key});

  @override
  State<PhotoGuideDialog> createState() => _PhotoGuideDialogState();
}

class _PhotoGuideDialogState extends State<PhotoGuideDialog> {
  final PageController pageController = PageController(initialPage: 0);
  int currentPage = 0;

  @override
  void initState() {
    super.initState();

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
    final double screenW = MediaQuery.sizeOf(context).width;
    final double screenH = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: HbRound.borderRadiusL,
        ),
        backgroundColor: HbColor.lightGrey,
        surfaceTintColor: HbColor.lightGrey,
        insetPadding: EdgeInsets.symmetric(horizontal: screenW / 2.8, vertical: screenH / 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                children: [
                  _guideView(_firstDialogMessage(), 'asset/images/editor/photo_guide1.png'),
                  _guideView(_secondDialogMessage(), 'asset/images/editor/photo_guide2.png'),
                  _guideView(_thirdDialogMessage(), 'asset/images/editor/photo_guide3.png'),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
              child: HbResponsiveButton(
                onTap: () {
                  if (currentPage != 2) {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  } else {
                    context.push(FakeCameraScreen.routeName);
                  }
                },
                color: Colors.black,
                btnText: currentPage!=2 ? '다음' : '확인',
                btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                borderRadius: HbRound.borderRadiusL,
                btnSize: HbSize.btnS.size,
              ),
            ),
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
