import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_screen.dart';
import 'package:hbsalon/presentation/ui/component/default_dialog.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';
import 'package:image_picker/image_picker.dart';

class EditorCameraDialogScreen extends StatefulWidget {
  static String get routeName => '/editor_camera_dialog';

  const EditorCameraDialogScreen({super.key});

  @override
  State<EditorCameraDialogScreen> createState() => _EditorCameraDialogScreenState();
}

class _EditorCameraDialogScreenState extends State<EditorCameraDialogScreen> {
  PageController pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      setState(() {
        _currentPage = pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultDialog(
      child: Column(
        children: [
          Expanded(
            child: PageView(
              controller: pageController,
              children: [
                _guidePage(guideMsg: '1', img: 'asset/images/editor/editor_dialog1.png'),
                _guidePage(guideMsg: '2', img: 'asset/images/editor/editor_dialog2.png'),
                _guidePage(guideMsg: '3', img: 'asset/images/editor/editor_dialog3.png'),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _circlePageIndicator(0),
              _circlePageIndicator(1),
              _circlePageIndicator(2),
            ],
          ),
          _button(),
        ],
      ),
    );
  }

  Widget _guidePage({
    required String guideMsg,
    required String img,
  }) {
    return Column(
      children: [
        Text(
          guideMsg,
          style: HbTypos.guideDialogText,
        ),
        Expanded(
          child: Image.asset(
            img,
          ),
        ),
      ],
    );
  }

  Widget _circlePageIndicator(int idx) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == idx ? Colors.green : Colors.grey,
      ),
      width: 10.0,
      height: 10.0,
    );
  }

  Widget _button() {
    return GestureDetector(
      onTap: () async {
        if (_currentPage != 2) {
          pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.ease,
          );
        } else {
          // context.pop();
          final ImagePicker picker = ImagePicker();
          final XFile? photo = await picker.pickImage(source: ImageSource.camera);
          if(photo != null && context.mounted){
            // context.pushReplacement(EditorScreen.routeName);
            context.pop();
            context.push(EditorScreen.routeName);
          } else if (photo==null && context.mounted){
            context.pop();
          }
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: HbRounds.radiusXl,
            bottomRight: HbRounds.radiusXl,
          ),
          color: Colors.grey,
        ),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            _currentPage != 2 ? '다음' : '확인',
            style: HbTypos.buttonText,
          ),
        ),
      ),
    );
  }
}
