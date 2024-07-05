import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

class ImageUtils {
  static Future<void> flipImage(File file) async {
    final Uint8List originData = file.readAsBytesSync();

    img.Image? image = img.decodeImage(originData);
    if (image == null) throw Exception('image library error');

    image = img.bakeOrientation(image);
    image = img.flipHorizontal(image);
    file.writeAsBytesSync(img.encodeJpg(image), mode: FileMode.write);
  }

  static Future<void> fixRotatedImage(File file) async {
    final Uint8List originData = file.readAsBytesSync();

    img.Image? image = img.decodeImage(originData);
    if (image == null) throw Exception('image library error');

    image = img.bakeOrientation(image);
    file.writeAsBytesSync(img.encodeJpg(image), mode: FileMode.write);
  }
}
