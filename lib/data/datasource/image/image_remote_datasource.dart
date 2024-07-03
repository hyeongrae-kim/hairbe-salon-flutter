import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/core/http_client/http_client_provider.dart';

final imageRemoteDataSourceProvider = Provider((ref) {
  final Dio dio = ref.watch(dioProvider);
  final HttpClient httpClient = ref.watch(httpClientProvider);

  return ImageRemoteDataSource._(dio, httpClient);
});

class ImageRemoteDataSource {
  final Dio dio;
  final HttpClient httpClient;

  ImageRemoteDataSource._(this.dio, this.httpClient);

  Future<bool> uploadImageToS3(String url, File image) async {
    Response uploadResMask = await dio.put(url,
        data: image.readAsBytesSync(),
        options: Options(
          contentType: "image/jpeg",
          headers: {
            "Content-Length": image.readAsBytesSync().length,
          },
        ));

    int? code = uploadResMask.statusCode;
    if (code == null || code != 200) return false;
    return true;
  }

  Future<Uint8List> downloadImageFromS3(String url) async {
    HttpClientRequest request = await httpClient.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    if (response.statusCode != 200) throw Exception('failed to download image from url');
    return await consolidateHttpClientResponseBytes(response);
  }
}
