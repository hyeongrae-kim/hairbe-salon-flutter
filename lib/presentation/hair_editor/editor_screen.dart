import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_provider.dart';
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
    final hairEditorState = ref.watch(editorViewModelProvider);
    final Uint8List? originImgData = ref.watch(editorModelProvider);

    if(originImgData==null){
      return const ErrorScreen();
    }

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
          // Expanded(child: _image(hairEditorState.originalImgData)),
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

  Widget _image(Uint8List data) {
    return Image.memory(data);
  }

  Widget _styleList() {
    return Container(
      height: 190.0,
    );
  }
}
