import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/image/image_remote_datasource.dart';
import 'package:hbsalon/domain/repository/image_repository.dart';

final imageRepositoryProvider = Provider((ref) {
  final ImageRemoteDataSource imageRemoteDataSource = ref.watch(imageRemoteDataSourceProvider);

  return ImageRepositoryImpl(imageRemoteDataSource);
});

class ImageRepositoryImpl implements ImageRepository {
  final ImageRemoteDataSource imageRemoteDataSource;

  ImageRepositoryImpl(this.imageRemoteDataSource);

  @override
  Future<Uint8List> downloadImageFromUrl(String url) async {
    return await imageRemoteDataSource.downloadImageFromS3(url);
  }

  @override
  Future<bool> uploadImageToUrl(String url, File image) async {
    return await imageRemoteDataSource.uploadImageToS3(url, image);
  }

}