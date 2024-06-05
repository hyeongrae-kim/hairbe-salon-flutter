import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_provider.dart';
import 'package:hbsalon/presentation/hair_editor/editor_screen.dart';
import 'package:hbsalon/presentation/ui/component/default_dialog.dart';
import 'package:hbsalon/presentation/ui/component/default_header.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';
import 'package:permission_handler/permission_handler.dart';

import 'editor_camera_dialog_screen.dart';

class EditorModelSelectScreen extends ConsumerWidget {
  static String get routeName => '/editor_model_select';

  const EditorModelSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          children: [
            const DefaultHeader(),
            const SizedBox(height: 20.0),
            _screenGuide(),
            const SizedBox(height: 20.0),
            _body(context, ref),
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

  Widget _body(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                _cameraCard(context, ref),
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

  Widget _cameraCard(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: GestureDetector(
        onTap: () async {
          PermissionStatus cameraStatus = await Permission.camera.request();
          if (context.mounted && cameraStatus == PermissionStatus.granted) {
            context.push(EditorCameraDialogScreen.routeName);
          } else {
            if (context.mounted) showPermissionDialog(context);
          }
        },
        child: Container(color: Colors.grey),
      ),
    );
  }

  Widget _modelImgCard(String assetImgPath) {
    return Consumer(builder: (context, ref, child) {
      return Expanded(
        child: GestureDetector(
          onTap: () async {
            final byteData = await rootBundle.load(assetImgPath);
            final Uint8List rawData = byteData.buffer.asUint8List();
            ref.read(editorModelProvider.notifier).update((state) => rawData);
            if(context.mounted) context.push(EditorScreen.routeName);
          },
          child: Image.asset(
            fit: BoxFit.cover,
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
