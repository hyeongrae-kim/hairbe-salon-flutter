import 'dart:io';

import 'package:flutter/services.dart';
import 'package:hbsalon/data/dto/editor/editor_single_image_request_dto.dart';
import 'package:hbsalon/data/dto/editor/editor_thumbnail_response_dto.dart';
import 'package:hbsalon/presentation/home/gender.dart';

abstract interface class EditorRepository {
  // 유저 이미지 저장할 url 가져오기
  Future<String> getImgUploadUrl(String imgName, String gender);

  // 이미지 생성 요청 후 대기순위 받기
  Future<int> requestHairGeneration(EditorSingleImageRequestDto editorSingleImageRequestDto);

  // Thumbnail Image 불러오기
  Future<List<EditorThumbnailResponseDto>> getHairEditorThumbnails({required String language, required Gender gender});

  Future<void> uploadImgToServer(String url, File image);

  Future<Uint8List> downloadImgFromServer(String url);

  Future<String> getImgUrlFromServer(String imgName, String part);
}
