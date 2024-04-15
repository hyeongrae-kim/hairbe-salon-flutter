import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_editor_request_model.freezed.dart';
part 'hair_editor_request_model.g.dart';

@freezed
class HairEditorRequestModel with _$HairEditorRequestModel{
  factory HairEditorRequestModel({
    required String imgName,
    required String userName,
    required String token,
    required String gender,
}) = _HairEditorRequestModel;

  factory HairEditorRequestModel.fromJson(Map<String, dynamic> json) => _$HairEditorRequestModelFromJson(json);
}
