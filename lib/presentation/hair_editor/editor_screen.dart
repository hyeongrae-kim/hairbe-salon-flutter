import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_view_model.dart';

class EditorScreen extends ConsumerStatefulWidget {
  static String get routeName => '/editor_screen';

  const EditorScreen({super.key});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 24.0, left: 24.0, right: 24.0),
            child: _header(context),
          ),
          const SizedBox(height: 20.0),
          Expanded(child: _image()),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0, left: 24.0, right: 24.0),
            child: _styleList(),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back,
            size: 24.0,
            color: Colors.white,
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: const Icon(
            Icons.link,
            size: 24.0,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _image() {
    final state = ref.watch(editorViewModelProvider);

    if (state.originalAssetImgPath != null) {
      return Image.asset(state.originalAssetImgPath!);
    } else if (state.originalCameraImgPath != null) {
      return Image.file(File(state.originalCameraImgPath!));
    } else {
      return Center(
        child: Text('이미지 파일에 문제가 발생했습니다.'),
      );
    }
  }

  Widget _styleList() {
    return Container(
      height: 190.0,
    );
  }
}
