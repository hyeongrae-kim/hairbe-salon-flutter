import 'package:freezed_annotation/freezed_annotation.dart';

part 'editor_state.freezed.dart';

@freezed
class EditorState with _$EditorState {
  factory EditorState({
    required List<String> thumbnailPathList,
    required List<String> imgPathList,
    required String imgName,
    required int selectedIdx,
    required bool initState,
  }) = _EditorState;
}
