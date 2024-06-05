import 'dart:io';

import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/editor/editor_file_storage_remote_datasource.dart';
import 'package:hbsalon/data/datasource/editor/editor_remote_datasource.dart';
import 'package:hbsalon/data/dto/editor/editor_single_image_request_dto.dart';
import 'package:hbsalon/data/dto/editor/editor_thumbnail_response_dto.dart';

import 'package:hbsalon/presentation/home/gender.dart';

import '../../domain/repository/editor_repository.dart';

final editorRepositoryProvider = Provider<EditorRepository>((ref) {
  EditorRemoteDataSource editorRemoteDataSource = ref.watch(editorRemoteDataSourceProvider);
  EditorFileStorageRemoteDatasource editorFileStorageRemoteDatasource = ref.watch(editorFileStorageRemoteDatasourceProvider);
  return EditorRepositoryImpl._(editorRemoteDataSource, editorFileStorageRemoteDatasource);
});

class EditorRepositoryImpl implements EditorRepository {
  final EditorRemoteDataSource editorRemoteDataSource;
  final EditorFileStorageRemoteDatasource editorFileStorageRemoteDatasource;

  EditorRepositoryImpl._(this.editorRemoteDataSource, this.editorFileStorageRemoteDatasource);

  @override
  Future<List<EditorThumbnailResponseDto>> getHairEditorThumbnails({
    required String language,
    required Gender gender,
  }) async {
    final resp = await editorRemoteDataSource.getEditorThumbnailImagePath(gender: gender.en, language: language);
    if (!resp.success || resp.data == null || resp.error != null) throw (Exception("error"));

    return resp.data!;
  }

  @override
  Future<String> getImgUploadUrl(String imgName, String gender) async {
    final resp = await editorRemoteDataSource.getImageUploadUrl(imgName: imgName, gender: gender);
    if (!resp.success || resp.data == null || resp.error != null) throw (Exception("error"));
    return resp.data!.presignedUrl;
  }

  @override
  Future<int> requestHairGeneration(EditorSingleImageRequestDto editorSingleImageRequestDto) async {
    final resp = await editorRemoteDataSource.requestSingleWomanHairImage(editorSingleImageRequestDto: editorSingleImageRequestDto);
    if (!resp.success || resp.data == null || resp.error != null) throw (Exception("error"));
    return resp.data!;
  }

  @override
  Future<Uint8List> downloadImgFromServer(String url) async {
    final resp = await editorFileStorageRemoteDatasource.downloadImageFromS3(url);
    if(resp==null) throw Exception("error");
    return resp;
  }

  @override
  Future<String> getImgUrlFromServer(String imgName, String part) async {
    final resp = await editorRemoteDataSource.getImgUrl(imgName: imgName, part: part);
    if (!resp.success || resp.data == null || resp.error != null) throw (Exception("error"));
    return resp.data!;
  }

  @override
  Future<void> uploadImgToServer(String url, File image) async {
    final resp = await editorFileStorageRemoteDatasource.uploadImageToS3(url, image);
    if (!resp) throw Exception('error');
  }
}
