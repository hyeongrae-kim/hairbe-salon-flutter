import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/presentation/hair_editor/hair_generation_type.dart';

part 'hair_editor_style_thumbnail_model.freezed.dart';

part 'hair_editor_style_thumbnail_model.g.dart';

@freezed
class HairEditorStyleThumbnailModel with _$HairEditorStyleThumbnailModel {
  factory HairEditorStyleThumbnailModel({
    required String thumbnailPath,
    required String imgName,
    required HairGenerationType type,
  }) = _HairEditorStyleThumbnailModel;

  factory HairEditorStyleThumbnailModel.fromJson(Map<String, dynamic> json) => _$HairEditorStyleThumbnailModelFromJson(json);
}
