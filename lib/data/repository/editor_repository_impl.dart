import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/editor_remote_datasource.dart';
import 'package:hbsalon/domain/model/hair_editor_request_model.dart';
import 'package:hbsalon/domain/model/hair_editor_style_thumbnail_model.dart';

import 'package:hbsalon/presentation/home/gender.dart';

import '../../domain/repository/editor_repository.dart';

final editorRepositoryProvider = Provider<EditorRepository>((ref) {
  EditorRemoteDataSource editorRemoteDataSource = ref.watch(editorRemoteDataSourceProvider);
  return EditorRepositoryImpl._(editorRemoteDataSource);
});

class EditorRepositoryImpl implements EditorRepository {
  final EditorRemoteDataSource editorRemoteDataSource;

  @override
  Future<List<HairEditorStyleThumbnailModel>> getHairEditorThumbnails({
    required String language,
    required Gender gender,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<String> getImgUploadUrl() {
    throw UnimplementedError();
  }

  @override
  Future<int> requestHairGeneration(HairEditorRequestModel hairEditorRequestModel) {
    throw UnimplementedError();
  }

  EditorRepositoryImpl._(
    this.editorRemoteDataSource,
  );
}
