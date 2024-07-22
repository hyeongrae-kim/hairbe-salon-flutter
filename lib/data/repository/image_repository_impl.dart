import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/image/image_local_datasource.dart';
import 'package:hbsalon/data/datasource/image/image_remote_datasource.dart';
import 'package:hbsalon/data/datasource/register_remote_datasource.dart';
import 'package:hbsalon/domain/repository/image_repository.dart';

final imageRepositoryProvider = Provider((ref) {
  final ImageRemoteDataSource imageRemoteDataSource = ref.read(imageRemoteDataSourceProvider);
  final ImageLocalDataSource imageLocalDataSource = ref.read(imageLocalDataSourceProvider);
  final RegisterRemoteDataSource registerRemoteDataSource = ref.read(registerRemoteDataSourceProvider);
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource = ref.read(deviceInfoLocalDataSourceProvider);

  return ImageRepositoryImpl(
    imageRemoteDataSource,
    imageLocalDataSource,
    registerRemoteDataSource,
    deviceInfoLocalDataSource,
  );
});

class ImageRepositoryImpl implements ImageRepository {
  final ImageRemoteDataSource imageRemoteDataSource;
  final ImageLocalDataSource imageLocalDataSource;
  final RegisterRemoteDataSource registerRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;

  ImageRepositoryImpl(
    this.imageRemoteDataSource,
    this.imageLocalDataSource,
    this.registerRemoteDataSource,
    this.deviceInfoLocalDataSource,
  );

  @override
  Future<Uint8List> downloadImageFromUrl(String url) async {
    return await imageRemoteDataSource.downloadImageFromS3(url);
  }

  @override
  Future<bool> uploadImageToUrl(String url, File image) async {
    return await imageRemoteDataSource.uploadImageToS3(url, image);
  }

  @override
  Future<String> getImageUploadUrl() async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if(deviceId == null) throw Exception('device id null error');
    final resp = await registerRemoteDataSource.getPhotoUploadUrl(deviceId);
    return resp.presignedUrl;
  }

  @override
  Future<String> saveImage(Uint8List data) async {
    return await imageLocalDataSource.saveImage(data);
  }
}
