import 'package:hbsalon/domain/model/hair_editor_request_model.dart';
import 'package:hbsalon/domain/model/hair_editor_style_thumbnail_model.dart';
import 'package:hbsalon/presentation/home/gender.dart';

abstract interface class EditorRepository {
  // 유저 이미지 저장할 url 가져오기
  Future<String> getImgUploadUrl();

  // 이미지 생성 요청 후 대기순위 받기
  Future<int> requestHairGeneration(HairEditorRequestModel hairEditorRequestModel);

  // Thumbnail Image 불러오기
  Future<List<HairEditorStyleThumbnailModel>> getHairEditorThumbnails({
    required String language,
    required Gender gender,
  });
}
