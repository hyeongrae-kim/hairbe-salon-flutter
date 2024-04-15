import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final tempDirProvider = FutureProvider<Directory>((ref) async {
  return getTemporaryDirectory();
});

final appDirProvider = FutureProvider<Directory>((ref) async {
  return getApplicationDocumentsDirectory();
});