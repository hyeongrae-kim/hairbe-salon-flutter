import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_editor_state.freezed.dart';

@freezed
class HairEditorState with _$HairEditorState {
  factory HairEditorState({
    required List<String> thumbnailPathList,
    String? originalCameraImgPath,
    String? originalAssetImgPath,
  }) = _HairEditorState;
}
