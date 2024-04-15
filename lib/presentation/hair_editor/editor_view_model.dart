import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/hair_editor/hair_editor_state.dart';

final editorViewModelProvider = NotifierProvider<EditorViewModelNotifier, HairEditorState>(EditorViewModelNotifier.new);

class EditorViewModelNotifier extends Notifier<HairEditorState> {

  @override
  HairEditorState build() {
    return HairEditorState(thumbnailPathList: []);
  }

  void setOriginalImgPath(String path){
    state = state.copyWith(originalCameraImgPath: path);
  }

  void setAssetImgPath(String path){
    state = state.copyWith(originalAssetImgPath: path);
  }

  Future<void> setThumbnailPathList() async {
    List<String> thumbnailPathList = [];
    state = state.copyWith(thumbnailPathList: thumbnailPathList);
  }
}
