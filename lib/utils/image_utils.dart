import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

class ImageUtils {
  static Future<Uint8List> flipImage({
    File? file,
    Uint8List? data,
  }) async {
    final Uint8List? originData = file != null ? file.readAsBytesSync() : data;
    if (originData == null) throw Exception('put file or data in parameter');

    img.Image? image = img.decodeImage(originData);
    if (image == null) throw Exception('image library error');

    image = img.bakeOrientation(image);
    image = img.flipHorizontal(image);
    return image.getBytes();
  }

  static Future<Uint8List> fixRotatedImage({
    File? file,
    Uint8List? data,
  }) async {
    final Uint8List? originData = file != null ? file.readAsBytesSync() : data;
    if (originData == null) throw Exception('put file or data in parameter');

    img.Image? image = img.decodeImage(originData);
    if (image == null) throw Exception('image library error');

    image = img.bakeOrientation(image);
    return image.getBytes();
  }
}
