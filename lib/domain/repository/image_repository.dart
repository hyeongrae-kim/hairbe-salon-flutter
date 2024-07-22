import 'dart:io';
import 'package:flutter/services.dart';

abstract interface class ImageRepository {
  Future<bool> uploadImageToUrl(String url, File image);
  Future<Uint8List> downloadImageFromUrl(String url);
  Future<String> getImageUploadUrl();
  Future<String> saveImage(Uint8List data);
}