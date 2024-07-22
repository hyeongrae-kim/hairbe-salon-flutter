
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/storages/local_storages_provider.dart';

final imageLocalDataSourceProvider = Provider((ref) {
  final Directory appDirectory = ref.watch(appDirProvider).requireValue;
  return ImageLocalDataSource(appDirectory);
});

class ImageLocalDataSource {
  final Directory appDirectory;

  ImageLocalDataSource(this.appDirectory);

  Future<String> saveImage(Uint8List data) async {
    String path = '${appDirectory.path}/customer';
    if(!Directory(path).existsSync()) await Directory(path).create();

    String imgPath = '$path/customer.jpeg';
    print(imgPath);
    await File(imgPath).writeAsBytes(data, flush: true);

    return imgPath;
  }
}