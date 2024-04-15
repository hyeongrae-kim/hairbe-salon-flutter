import 'package:flutter_riverpod/flutter_riverpod.dart';

final editorRemoteDataSourceProvider = Provider((ref) {
  return EditorRemoteDataSource._();
});

class EditorRemoteDataSource {
  EditorRemoteDataSource._();
}