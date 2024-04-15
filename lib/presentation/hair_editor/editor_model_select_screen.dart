import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_view_model.dart';
import 'package:hbsalon/presentation/ui/component/default_dialog.dart';
import 'package:hbsalon/presentation/ui/component/default_header.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';
import 'package:permission_handler/permission_handler.dart';

import 'editor_camera_dialog_screen.dart';

class EditorModelSelectScreen extends StatelessWidget {
  static String get routeName => '/editor_model_select';

  const EditorModelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          children: [
            const DefaultHeader(),
            const SizedBox(height: 20.0),
            _screenGuide(),
            const SizedBox(height: 20.0),
            _body(context),
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }

  Widget _screenGuide() {
    return SizedBox(
      width: double.infinity,
      child: Text(
        '본인의 얼굴이나 주어진 모델을 선택하여,\n다양한 헤어스타일을 직접 체험해보세요.',
        style: HbTypos.screenGuideText,
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      PermissionStatus cameraStatus = await Permission.camera.request();
                      if (context.mounted && cameraStatus == PermissionStatus.granted) {
                        context.push(EditorCameraDialogScreen.routeName);
                      } else {
                        if (context.mounted) showPermissionDialog(context);
                      }
                    },
                    child: Container(
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(width: 20.0),
                _modelImgCard('asset/images/editor/editor_model1.png'),
              ],
            ),
          ),
          const SizedBox(height: 20.0),
          Expanded(
            child: Row(
              children: [
                _modelImgCard('asset/images/editor/editor_model2.png'),
                const SizedBox(width: 20.0),
                _modelImgCard('asset/images/editor/editor_model3.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _modelImgCard(String assetImgPath) {
    return Consumer(builder: (context, ref, child){
      return Expanded(
        child: GestureDetector(
          onTap: (){
            ref.read(editorViewModelProvider.notifier).setAssetImgPath(assetImgPath);
            context.push(EditorScreen.routeName);
          },
          child: Image.asset(
            fit: BoxFit.fill,
            assetImgPath,
          ),
        ),
      );
    });
  }

  void showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (builder) {
        return DefaultDialog(
          child: Column(
            children: [
              Text(
                '사진 촬영을 위해\n접근 권한을 허용해주세요.',
                style: HbTypos.dialogText,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20.0),
              GestureDetector(
                onTap: () async {
                  await openAppSettings();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: HbRounds.getInnerBoxBorderRadius(20.0, 24.0),
                  ),
                  width: double.infinity,
                  padding: const EdgeInsets.all(15.0),
                  child: Text(
                    '설정으로 이동하기',
                    style: HbTypos.buttonText,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
