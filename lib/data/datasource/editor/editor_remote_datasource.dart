import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/common/api_response.dart';
import 'package:hbsalon/data/dto/editor/editor_multiple_image_request_dto.dart';
import 'package:hbsalon/data/dto/editor/editor_single_image_request_dto.dart';
import 'package:hbsalon/data/dto/editor/editor_thumbnail_response_dto.dart';
import 'package:hbsalon/data/dto/editor/editor_upload_url_response_dto.dart';
import 'package:retrofit/http.dart';

part 'editor_remote_datasource.g.dart';

final editorRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return EditorRemoteDataSource(dio, baseUrl: BuildConfig.apiUrl);
});

@RestApi()
abstract class EditorRemoteDataSource {
  factory EditorRemoteDataSource(Dio dio, {String baseUrl}) = _EditorRemoteDataSource;

  @GET('/api/v3/HairEditTool/getEditorThumbnails')
  Future<ApiResponse<List<EditorThumbnailResponseDto>>> getEditorThumbnailImagePath({
    @Query('gender') required String gender,
    @Query('language') required String language,
  });

  @GET('/api/v3/HairEditTool/presignedOriginImgUploadUrl')
  Future<ApiResponse<EditorUploadUrlResponseDto>> getImageUploadUrl({
    @Query('imgName') required String imgName,
    @Query('gender') required String gender,
  });

  @POST('/api/v3/HairEditTool/singleWoman')
  Future<ApiResponse<int>> requestSingleWomanHairImage({
    @Body() required EditorSingleImageRequestDto editorSingleImageRequestDto,
  });

  @POST('/api/v3/HairEditTool/woman')
  Future<ApiResponse<int>> requestCreateWomanHairImage({
    @Body() required EditorMultipleImageRequestDto editorMultipleImageRequestDto,
  });

  @GET('/api/v1/HairEditTool/presignDownloadUrl')
  Future<ApiResponse<String>> getImgUrl({
    @Query('imgName') required String imgName,
    @Query('part') required String part,
  });
}
